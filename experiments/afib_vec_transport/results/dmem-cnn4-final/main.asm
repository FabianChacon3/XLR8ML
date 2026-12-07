
C:\Users\Fabia\AppData\Local\Temp\afib-vec-dmem-bd440b03c1\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__fini_array_end+0x19c>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	bdc38393          	addi	t2,t2,-1060 # 1c10 <__crt0_copy_data_src_begin>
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
     124:	54440413          	addi	s0,s0,1348 # 1664 <__fini_array_end>
  la    x9, __init_array_end
     128:	00001497          	auipc	s1,0x1
     12c:	53c48493          	addi	s1,s1,1340 # 1664 <__fini_array_end>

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
     184:	4e440413          	addi	s0,s0,1252 # 1664 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00001497          	auipc	s1,0x1
     18c:	4dc48493          	addi	s1,s1,1244 # 1664 <__fini_array_end>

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
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     1ec:	68d000ef          	jal	1078 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     1f0:	000055b7          	lui	a1,0x5
     1f4:	00000613          	li	a2,0
     1f8:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x2ef0>
     1fc:	fff50537          	lui	a0,0xfff50
     200:	729000ef          	jal	1128 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     204:	00100793          	li	a5,1
     208:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     20c:	80004737          	lui	a4,0x80004
     210:	03870613          	addi	a2,a4,56 # 80004038 <buf0>
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
#endif
#if defined(AFIB_CNN4_ONLY) && !defined(AFIB_HOST_CHECK)
    uint32_t cnn4_state = UINT32_C(0x73000004);
     214:	730007b7          	lui	a5,0x73000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     218:	00196537          	lui	a0,0x196
     21c:	3c6ef5b7          	lui	a1,0x3c6ef
     220:	41060e13          	addi	t3,a2,1040
     224:	03870713          	addi	a4,a4,56
    uint32_t cnn4_state = UINT32_C(0x73000004);
     228:	00478793          	addi	a5,a5,4 # 73000004 <__neorv32_ram_size+0x72ff0004>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     22c:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     230:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     234:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     238:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     23c:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     240:	0187d693          	srli	a3,a5,0x18
     244:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     248:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     24c:	feee14e3          	bne	t3,a4,234 <main+0x74>
     250:	80003737          	lui	a4,0x80003
     254:	03470513          	addi	a0,a4,52 # 80003034 <buf1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     258:	00196837          	lui	a6,0x196
     25c:	3c6ef5b7          	lui	a1,0x3c6ef
     260:	41050893          	addi	a7,a0,1040
    for (uint32_t i = 0; i < count; ++i)
     264:	03470713          	addi	a4,a4,52
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     268:	60d80813          	addi	a6,a6,1549 # 19660d <__neorv32_ram_size+0x18660d>
     26c:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     270:	030787b3          	mul	a5,a5,a6
    for (uint32_t i = 0; i < count; ++i)
     274:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     278:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     27c:	0187d693          	srli	a3,a5,0x18
     280:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     284:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     288:	fee894e3          	bne	a7,a4,270 <main+0xb0>
    prof = (profile_t){0};
     28c:	800015b7          	lui	a1,0x80001
     290:	01058593          	addi	a1,a1,16 # 80001010 <prof>
     294:	0005a023          	sw	zero,0(a1)
     298:	0005a223          	sw	zero,4(a1)
     29c:	0005a423          	sw	zero,8(a1)
     2a0:	0005a623          	sw	zero,12(a1)
     2a4:	0005a823          	sw	zero,16(a1)
     2a8:	0005aa23          	sw	zero,20(a1)
     2ac:	0005ac23          	sw	zero,24(a1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     2b0:	b0002a73          	csrr	s4,mcycle
    prof = (profile_t){0};
     2b4:	0005a023          	sw	zero,0(a1)
     2b8:	0005a223          	sw	zero,4(a1)
     2bc:	0005a423          	sw	zero,8(a1)
     2c0:	0005a623          	sw	zero,12(a1)
     2c4:	0005a823          	sw	zero,16(a1)
     2c8:	0005aa23          	sw	zero,20(a1)
     2cc:	0005ac23          	sw	zero,24(a1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     2d0:	b0002873          	csrr	a6,mcycle
    __asm__ volatile ("fence" ::: "memory");
     2d4:	0ff0000f          	fence
    PROF_WRITE(regs[REG_VDMEM_SRC_A], (uint32_t)(uintptr_t)src_a);
     2d8:	80000437          	lui	s0,0x80000
     2dc:	00042683          	lw	a3,0(s0) # 80000000 <total_mmio_w>
     2e0:	0145a783          	lw	a5,20(a1)
     2e4:	f0000737          	lui	a4,0xf0000
     2e8:	12c72023          	sw	a2,288(a4) # f0000120 <__crt0_stack_top+0x6fff0120>
        PROF_WRITE(regs[REG_VDMEM_SRC_B], (uint32_t)(uintptr_t)src_b);
     2ec:	12a72223          	sw	a0,292(a4)
    PROF_WRITE(regs[REG_VDMEM_DST], (uint32_t)(uintptr_t)dst);
     2f0:	00368693          	addi	a3,a3,3
     2f4:	00d42023          	sw	a3,0(s0)
     2f8:	00378793          	addi	a5,a5,3
     2fc:	800026b7          	lui	a3,0x80002
     300:	03068693          	addi	a3,a3,48 # 80002030 <buf_skip>
     304:	00f5aa23          	sw	a5,20(a1)
     308:	12d72423          	sw	a3,296(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     30c:	b00027f3          	csrr	a5,mcycle
    prof.setup += cycle() - setup0;
     310:	0005a883          	lw	a7,0(a1)
     314:	011787b3          	add	a5,a5,a7
     318:	410787b3          	sub	a5,a5,a6
     31c:	00f5a023          	sw	a5,0(a1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     320:	b00022f3          	csrr	t0,mcycle
    PROF_WRITE(regs[REG_VDMEM_CTRL], ctrl);
     324:	00042783          	lw	a5,0(s0)
     328:	00041837          	lui	a6,0x41
     32c:	00180813          	addi	a6,a6,1 # 41001 <__neorv32_ram_size+0x31001>
     330:	00178793          	addi	a5,a5,1
     334:	00f42023          	sw	a5,0(s0)
     338:	800004b7          	lui	s1,0x80000
     33c:	0145a783          	lw	a5,20(a1)
     340:	13072623          	sw	a6,300(a4)
     344:	0044af83          	lw	t6,4(s1) # 80000004 <total_mmio_r>
     348:	000018b7          	lui	a7,0x1
     34c:	00178793          	addi	a5,a5,1
     350:	80088893          	addi	a7,a7,-2048 # 800 <__neorv32_rte_core+0x8c>
     354:	0105ae83          	lw	t4,16(a1)
     358:	0185af03          	lw	t5,24(a1)
     35c:	00f5aa23          	sw	a5,20(a1)
    uint32_t polls = 0, status = 0;
     360:	011f88b3          	add	a7,t6,a7
    PROF_WRITE(regs[REG_VDMEM_CTRL], ctrl);
     364:	000f8813          	mv	a6,t6
        status = PROF_READ(regs[REG_VDMEM_CTRL]);
     368:	f0000337          	lui	t1,0xf0000
     36c:	00c0006f          	j	378 <main+0x1b8>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     370:	01170c63          	beq	a4,a7,388 <main+0x1c8>
     374:	00070813          	mv	a6,a4
        status = PROF_READ(regs[REG_VDMEM_CTRL]);
     378:	12c32783          	lw	a5,300(t1) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     37c:	00180713          	addi	a4,a6,1
     380:	0017f793          	andi	a5,a5,1
     384:	fe0786e3          	beqz	a5,370 <main+0x1b0>
    prof.core += PROF_READ(regs[REG_VDMEM_CYCLES]);
     388:	00280793          	addi	a5,a6,2
     38c:	00f4a223          	sw	a5,4(s1)
     390:	f00007b7          	lui	a5,0xf0000
     394:	1307a303          	lw	t1,304(a5) # f0000130 <__crt0_stack_top+0x6fff0130>
     398:	00c5a883          	lw	a7,12(a1)
        ++prof.polls;
     39c:	001f0713          	addi	a4,t5,1
     3a0:	41fe87b3          	sub	a5,t4,t6
     3a4:	41f70733          	sub	a4,a4,t6
    prof.core += PROF_READ(regs[REG_VDMEM_CYCLES]);
     3a8:	010787b3          	add	a5,a5,a6
        ++prof.polls;
     3ac:	01070733          	add	a4,a4,a6
    prof.core += PROF_READ(regs[REG_VDMEM_CYCLES]);
     3b0:	00278793          	addi	a5,a5,2
     3b4:	00688833          	add	a6,a7,t1
     3b8:	00e5ac23          	sw	a4,24(a1)
     3bc:	00f5a823          	sw	a5,16(a1)
     3c0:	0105a623          	sw	a6,12(a1)
    __asm__ volatile ("fence" ::: "memory");
     3c4:	0ff0000f          	fence
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     3c8:	b0002773          	csrr	a4,mcycle
    prof.move_out_wait += cycle() - wait0;
     3cc:	0085a783          	lw	a5,8(a1)
     3d0:	405787b3          	sub	a5,a5,t0
     3d4:	00e787b3          	add	a5,a5,a4
     3d8:	00f5a423          	sw	a5,8(a1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     3dc:	b00020f3          	csrr	ra,mcycle
    const profile_t chosen = prof;
     3e0:	0005af03          	lw	t5,0(a1)
     3e4:	0045ae83          	lw	t4,4(a1)
     3e8:	0085a303          	lw	t1,8(a1)
     3ec:	00c5a883          	lw	a7,12(a1)
     3f0:	0105a803          	lw	a6,16(a1)
     3f4:	0145a703          	lw	a4,20(a1)
     3f8:	0185a783          	lw	a5,24(a1)
     3fc:	01e12c23          	sw	t5,24(sp)
     400:	01d12e23          	sw	t4,28(sp)
     404:	02612023          	sw	t1,32(sp)
     408:	03112223          	sw	a7,36(sp)
     40c:	03012423          	sw	a6,40(sp)
     410:	02e12623          	sw	a4,44(sp)
     414:	02f12823          	sw	a5,48(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     418:	b00029f3          	csrr	s3,mcycle
    uint32_t hash = UINT32_C(2166136261);
     41c:	811ca8b7          	lui	a7,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     420:	010005b7          	lui	a1,0x1000
     424:	41068313          	addi	t1,a3,1040
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     428:	00068793          	mv	a5,a3
    uint32_t hash = UINT32_C(2166136261);
     42c:	dc588893          	addi	a7,a7,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     430:	19358593          	addi	a1,a1,403 # 1000193 <__neorv32_ram_size+0xff0193>
     434:	0007c703          	lbu	a4,0(a5)
    for (uint32_t i = 0; i < count; ++i)
     438:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     43c:	01174733          	xor	a4,a4,a7
     440:	02b708b3          	mul	a7,a4,a1
    for (uint32_t i = 0; i < count; ++i)
     444:	fe6798e3          	bne	a5,t1,434 <main+0x274>
     448:	800015b7          	lui	a1,0x80001
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     44c:	00008fb7          	lui	t6,0x8
     450:	000102b7          	lui	t0,0x10
     454:	02c58813          	addi	a6,a1,44 # 8000102c <buf_verify>
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     458:	3b000f37          	lui	t5,0x3b000
    for (uint32_t i = 0; i < count; ++i)
     45c:	02c58593          	addi	a1,a1,44
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     460:	45000eb7          	lui	t4,0x45000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     464:	fff28293          	addi	t0,t0,-1 # ffff <__crt0_copy_data_src_begin+0xe3ef>
     468:	001f8f93          	addi	t6,t6,1 # 8001 <__crt0_copy_data_src_begin+0x63f1>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     46c:	08000393          	li	t2,128
     470:	07f00913          	li	s2,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     474:	00050b03          	lb	s6,0(a0)
     478:	00060a83          	lb	s5,0(a2)
     47c:	41fb5793          	srai	a5,s6,0x1f
     480:	41fad713          	srai	a4,s5,0x1f
     484:	010b5c13          	srli	s8,s6,0x10
     488:	010adb93          	srli	s7,s5,0x10
     48c:	01079793          	slli	a5,a5,0x10
     490:	01071713          	slli	a4,a4,0x10
     494:	00fc67b3          	or	a5,s8,a5
     498:	010b1b13          	slli	s6,s6,0x10
     49c:	00ebe733          	or	a4,s7,a4
     4a0:	010a9a93          	slli	s5,s5,0x10
     4a4:	036f3b33          	mulhu	s6,t5,s6
     4a8:	035ebab3          	mulhu	s5,t4,s5
     4ac:	02ff07b3          	mul	a5,t5,a5
     4b0:	02ee8733          	mul	a4,t4,a4
     4b4:	016787b3          	add	a5,a5,s6
     4b8:	01570733          	add	a4,a4,s5
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
     4bc:	00e787b3          	add	a5,a5,a4
     4c0:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     4c4:	00f7d713          	srli	a4,a5,0xf
     4c8:	0057fab3          	and	s5,a5,t0
     4cc:	00177713          	andi	a4,a4,1
     4d0:	01fabab3          	sltu	s5,s5,t6
     4d4:	4107db13          	srai	s6,a5,0x10
     4d8:	001aba93          	seqz	s5,s5
     4dc:	01670733          	add	a4,a4,s6
     4e0:	1c07c063          	bltz	a5,6a0 <main+0x4e0>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     4e4:	1c771063          	bne	a4,t2,6a4 <main+0x4e4>
     4e8:	01258023          	sb	s2,0(a1)
    for (uint32_t i = 0; i < count; ++i) {
     4ec:	00160613          	addi	a2,a2,1
     4f0:	00150513          	addi	a0,a0,1
     4f4:	00158593          	addi	a1,a1,1
     4f8:	f7c61ee3          	bne	a2,t3,474 <main+0x2b4>
    uint32_t errors = 0;
     4fc:	00000713          	li	a4,0
        errors += a[i] != b[i];
     500:	00068783          	lb	a5,0(a3)
     504:	00080603          	lb	a2,0(a6)
    for (uint32_t i = 0; i < count; ++i)
     508:	00168693          	addi	a3,a3,1
     50c:	00180813          	addi	a6,a6,1
        errors += a[i] != b[i];
     510:	40c787b3          	sub	a5,a5,a2
     514:	00f037b3          	snez	a5,a5
     518:	00f70733          	add	a4,a4,a5
    for (uint32_t i = 0; i < count; ++i)
     51c:	fe6692e3          	bne	a3,t1,500 <main+0x340>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     520:	b0002673          	csrr	a2,mcycle
    verify_cycles += cycle() - t0;
     524:	8081a583          	lw	a1,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     528:	80c1a683          	lw	a3,-2036(gp) # 8000000c <metric_count>
    verify_cycles += cycle() - t0;
     52c:	413585b3          	sub	a1,a1,s3
     530:	00c585b3          	add	a1,a1,a2
     534:	80b1a423          	sw	a1,-2040(gp) # 80000008 <verify_cycles>
    metric_add(METRIC_ADD, len, ch, 1U, total, h, errors, chosen);
     538:	80000937          	lui	s2,0x80000
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     53c:	03f00793          	li	a5,63
     540:	01812e83          	lw	t4,24(sp)
     544:	01c12e03          	lw	t3,28(sp)
     548:	02012303          	lw	t1,32(sp)
     54c:	02412383          	lw	t2,36(sp)
     550:	02812283          	lw	t0,40(sp)
     554:	02c12f83          	lw	t6,44(sp)
     558:	03012f03          	lw	t5,48(sp)
     55c:	01090913          	addi	s2,s2,16 # 80000010 <metrics>
     560:	06d7ee63          	bltu	a5,a3,5dc <main+0x41c>
    m->kind = kind;
     564:	00669613          	slli	a2,a3,0x6
     568:	00c907b3          	add	a5,s2,a2
     56c:	00400993          	li	s3,4
     570:	0137ae23          	sw	s3,28(a5)
    m->len = len;
     574:	04100993          	li	s3,65
     578:	0337a223          	sw	s3,36(a5)
    m->ch = ch;
     57c:	01000993          	li	s3,16
     580:	0337a423          	sw	s3,40(a5)
    const uint32_t total = cycle() - t0;
     584:	414080b3          	sub	ra,ra,s4
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     588:	01ce8533          	add	a0,t4,t3
    m->stride = stride;
     58c:	00100993          	li	s3,1
    m->errors = errors;
     590:	02e7ae23          	sw	a4,60(a5)
    m->index = metric_count;
     594:	02d7a023          	sw	a3,32(a5)
    m->stride = stride;
     598:	0337a623          	sw	s3,44(a5)
    m->total = total;
     59c:	0217a823          	sw	ra,48(a5)
    m->hash = hash;
     5a0:	0317ac23          	sw	a7,56(a5)
    m->p = chosen;
     5a4:	01d7a023          	sw	t4,0(a5)
     5a8:	01c7a223          	sw	t3,4(a5)
     5ac:	0067a423          	sw	t1,8(a5)
     5b0:	0077a623          	sw	t2,12(a5)
     5b4:	0057a823          	sw	t0,16(a5)
     5b8:	01f7aa23          	sw	t6,20(a5)
     5bc:	01e7ac23          	sw	t5,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     5c0:	006507b3          	add	a5,a0,t1
    m->other = total > accounted ? total - accounted : 0U;
     5c4:	00000713          	li	a4,0
     5c8:	0e17ea63          	bltu	a5,ra,6bc <main+0x4fc>
     5cc:	00c90633          	add	a2,s2,a2
    ++metric_count;
     5d0:	00168693          	addi	a3,a3,1
    m->other = total > accounted ? total - accounted : 0U;
     5d4:	02e62a23          	sw	a4,52(a2)
    ++metric_count;
     5d8:	80d1a623          	sw	a3,-2036(gp) # 8000000c <metric_count>
    fill_i8(buf0.bytes, 65U * 16U, &cnn4_state);
    fill_i8(buf1.bytes, 65U * 16U, &cnn4_state);
    run_residual(regs, &buf0, &buf1, &buf_skip, 65U, 16U);
    const metric_t *cnn4 = &metrics[0];
    LOG("AFIB_CNN4_ADD4,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     5dc:	03c92e03          	lw	t3,60(s2)
     5e0:	03892303          	lw	t1,56(s2)
     5e4:	01492503          	lw	a0,20(s2)
     5e8:	01092883          	lw	a7,16(s2)
     5ec:	03492803          	lw	a6,52(s2)
     5f0:	00892783          	lw	a5,8(s2)
     5f4:	00492703          	lw	a4,4(s2)
     5f8:	00092683          	lw	a3,0(s2)
     5fc:	03092603          	lw	a2,48(s2)
     600:	00b12623          	sw	a1,12(sp)
     604:	000015b7          	lui	a1,0x1
     608:	01c12423          	sw	t3,8(sp)
     60c:	00612223          	sw	t1,4(sp)
     610:	00a12023          	sw	a0,0(sp)
     614:	66458593          	addi	a1,a1,1636 # 1664 <__fini_array_end>
     618:	fff50537          	lui	a0,0xfff50
     61c:	781000ef          	jal	159c <neorv32_uart_printf>
        cnn4->total, cnn4->p.setup, cnn4->p.move_in, cnn4->p.move_out_wait,
        cnn4->other, cnn4->p.mmio_r, cnn4->p.mmio_w, cnn4->hash, cnn4->errors, verify_cycles);
    LOG("AFIB_CNN4_EXTRA,%u,%u\n", cnn4->p.core, cnn4->p.polls);
     620:	01892683          	lw	a3,24(s2)
     624:	00c92603          	lw	a2,12(s2)
     628:	000015b7          	lui	a1,0x1
     62c:	69458593          	addi	a1,a1,1684 # 1694 <__fini_array_end+0x30>
     630:	fff50537          	lui	a0,0xfff50
     634:	769000ef          	jal	159c <neorv32_uart_printf>
    LOG("AFIB_MMIO_SW,%u,%u,%u,%u\n", total_mmio_r, total_mmio_w, verify_mmio_r, verify_mmio_w);
     638:	00042683          	lw	a3,0(s0)
     63c:	0044a603          	lw	a2,4(s1)
     640:	000015b7          	lui	a1,0x1
     644:	00000793          	li	a5,0
     648:	00000713          	li	a4,0
     64c:	6ac58593          	addi	a1,a1,1708 # 16ac <__fini_array_end+0x48>
     650:	fff50537          	lui	a0,0xfff50
     654:	749000ef          	jal	159c <neorv32_uart_printf>
    LOG("END_AFIB_CNN4\n");
     658:	000015b7          	lui	a1,0x1
     65c:	fff50537          	lui	a0,0xfff50
     660:	6c858593          	addi	a1,a1,1736 # 16c8 <__fini_array_end+0x64>
     664:	739000ef          	jal	159c <neorv32_uart_printf>
    return cnn4->errors != 0U;
     668:	03c92503          	lw	a0,60(s2)
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
     66c:	07c12083          	lw	ra,124(sp)
     670:	07812403          	lw	s0,120(sp)
     674:	07412483          	lw	s1,116(sp)
     678:	07012903          	lw	s2,112(sp)
     67c:	06c12983          	lw	s3,108(sp)
     680:	06812a03          	lw	s4,104(sp)
     684:	06412a83          	lw	s5,100(sp)
     688:	06012b03          	lw	s6,96(sp)
     68c:	05c12b83          	lw	s7,92(sp)
     690:	05812c03          	lw	s8,88(sp)
    return cnn4->errors != 0U;
     694:	00a03533          	snez	a0,a0
}
     698:	08010113          	addi	sp,sp,128
     69c:	00008067          	ret
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     6a0:	016a8733          	add	a4,s5,s6
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     6a4:	00e58023          	sb	a4,0(a1)
    for (uint32_t i = 0; i < count; ++i) {
     6a8:	00160613          	addi	a2,a2,1
     6ac:	00150513          	addi	a0,a0,1 # fff50001 <__crt0_stack_top+0x7ff40001>
     6b0:	00158593          	addi	a1,a1,1
     6b4:	ddc610e3          	bne	a2,t3,474 <main+0x2b4>
     6b8:	e45ff06f          	j	4fc <main+0x33c>
    m->other = total > accounted ? total - accounted : 0U;
     6bc:	40f08733          	sub	a4,ra,a5
     6c0:	f0dff06f          	j	5cc <main+0x40c>

000006c4 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     6c4:	000017b7          	lui	a5,0x1
     6c8:	6d878793          	addi	a5,a5,1752 # 16d8 <__fini_array_end+0x74>
     6cc:	0047a683          	lw	a3,4(a5)
     6d0:	0087a703          	lw	a4,8(a5)
     6d4:	0007a803          	lw	a6,0(a5)
     6d8:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     6dc:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     6e0:	00d12823          	sw	a3,16(sp)
     6e4:	00e12a23          	sw	a4,20(sp)
     6e8:	00f12c23          	sw	a5,24(sp)
     6ec:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     6f0:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     6f4:	ffe60693          	addi	a3,a2,-2
     6f8:	00e00793          	li	a5,14
    tmp[i] = 0;
     6fc:	02012023          	sw	zero,32(sp)
     700:	02012223          	sw	zero,36(sp)
     704:	02012423          	sw	zero,40(sp)
     708:	02012623          	sw	zero,44(sp)
     70c:	02012823          	sw	zero,48(sp)
     710:	02012a23          	sw	zero,52(sp)
     714:	02012c23          	sw	zero,56(sp)
     718:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
     71c:	03f10713          	addi	a4,sp,63
     720:	04d7e463          	bltu	a5,a3,768 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     724:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     728:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     72c:	00058693          	mv	a3,a1
     730:	04078793          	addi	a5,a5,64
     734:	002787b3          	add	a5,a5,sp
     738:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
     73c:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     740:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     744:	fec6f0e3          	bgeu	a3,a2,724 <neorv32_aux_itoa+0x60>
     748:	01c10793          	addi	a5,sp,28
     74c:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     750:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     754:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     758:	00070663          	beqz	a4,764 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
     75c:	00e50023          	sb	a4,0(a0)
      buffer++;
     760:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     764:	fef696e3          	bne	a3,a5,750 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
     768:	00050023          	sb	zero,0(a0)
}
     76c:	04010113          	addi	sp,sp,64
     770:	00008067          	ret

00000774 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     774:	34011073          	csrw	mscratch,sp
     778:	f8010113          	addi	sp,sp,-128
     77c:	00112223          	sw	ra,4(sp)
     780:	340110f3          	csrrw	ra,mscratch,sp
     784:	00112423          	sw	ra,8(sp)
     788:	00312623          	sw	gp,12(sp)
     78c:	00412823          	sw	tp,16(sp)
     790:	00512a23          	sw	t0,20(sp)
     794:	00612c23          	sw	t1,24(sp)
     798:	00712e23          	sw	t2,28(sp)
     79c:	02812023          	sw	s0,32(sp)
     7a0:	02912223          	sw	s1,36(sp)
     7a4:	02a12423          	sw	a0,40(sp)
     7a8:	02b12623          	sw	a1,44(sp)
     7ac:	02c12823          	sw	a2,48(sp)
     7b0:	02d12a23          	sw	a3,52(sp)
     7b4:	02e12c23          	sw	a4,56(sp)
     7b8:	02f12e23          	sw	a5,60(sp)
     7bc:	05012023          	sw	a6,64(sp)
     7c0:	05112223          	sw	a7,68(sp)
     7c4:	05212423          	sw	s2,72(sp)
     7c8:	05312623          	sw	s3,76(sp)
     7cc:	05412823          	sw	s4,80(sp)
     7d0:	05512a23          	sw	s5,84(sp)
     7d4:	05612c23          	sw	s6,88(sp)
     7d8:	05712e23          	sw	s7,92(sp)
     7dc:	07812023          	sw	s8,96(sp)
     7e0:	07912223          	sw	s9,100(sp)
     7e4:	07a12423          	sw	s10,104(sp)
     7e8:	07b12623          	sw	s11,108(sp)
     7ec:	07c12823          	sw	t3,112(sp)
     7f0:	07d12a23          	sw	t4,116(sp)
     7f4:	07e12c23          	sw	t5,120(sp)
     7f8:	07f12e23          	sw	t6,124(sp)
     7fc:	34202573          	csrr	a0,mcause
     800:	01855593          	srli	a1,a0,0x18
     804:	01f57613          	andi	a2,a0,31
     808:	00261613          	slli	a2,a2,0x2
     80c:	00b60633          	add	a2,a2,a1
     810:	80005517          	auipc	a0,0x80005
     814:	82c50513          	addi	a0,a0,-2004 # 8000503c <__neorv32_rte_vector_lut>
     818:	00a60633          	add	a2,a2,a0
     81c:	00062603          	lw	a2,0(a2)
     820:	000600e7          	jalr	a2
     824:	34202573          	csrr	a0,mcause
     828:	00054c63          	bltz	a0,840 <__neorv32_rte_core+0xcc>
     82c:	00100593          	li	a1,1
     830:	00b50863          	beq	a0,a1,840 <__neorv32_rte_core+0xcc>
     834:	341025f3          	csrr	a1,mepc
     838:	00458513          	addi	a0,a1,4
     83c:	34151073          	csrw	mepc,a0
     840:	00412083          	lw	ra,4(sp)
     844:	00c12183          	lw	gp,12(sp)
     848:	01012203          	lw	tp,16(sp)
     84c:	01412283          	lw	t0,20(sp)
     850:	01812303          	lw	t1,24(sp)
     854:	01c12383          	lw	t2,28(sp)
     858:	02012403          	lw	s0,32(sp)
     85c:	02412483          	lw	s1,36(sp)
     860:	02812503          	lw	a0,40(sp)
     864:	02c12583          	lw	a1,44(sp)
     868:	03012603          	lw	a2,48(sp)
     86c:	03412683          	lw	a3,52(sp)
     870:	03812703          	lw	a4,56(sp)
     874:	03c12783          	lw	a5,60(sp)
     878:	04012803          	lw	a6,64(sp)
     87c:	04412883          	lw	a7,68(sp)
     880:	04812903          	lw	s2,72(sp)
     884:	04c12983          	lw	s3,76(sp)
     888:	05012a03          	lw	s4,80(sp)
     88c:	05412a83          	lw	s5,84(sp)
     890:	05812b03          	lw	s6,88(sp)
     894:	05c12b83          	lw	s7,92(sp)
     898:	06012c03          	lw	s8,96(sp)
     89c:	06412c83          	lw	s9,100(sp)
     8a0:	06812d03          	lw	s10,104(sp)
     8a4:	06c12d83          	lw	s11,108(sp)
     8a8:	07012e03          	lw	t3,112(sp)
     8ac:	07412e83          	lw	t4,116(sp)
     8b0:	07812f03          	lw	t5,120(sp)
     8b4:	07c12f83          	lw	t6,124(sp)
     8b8:	00812103          	lw	sp,8(sp)
     8bc:	30200073          	mret

000008c0 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
     8c0:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8c4:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
     8c8:	02112e23          	sw	ra,60(sp)
     8cc:	02912a23          	sw	s1,52(sp)
     8d0:	03212823          	sw	s2,48(sp)
     8d4:	03312623          	sw	s3,44(sp)
     8d8:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8dc:	009000ef          	jal	10e4 <neorv32_uart_available>
     8e0:	0c051463          	bnez	a0,9a8 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
     8e4:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
     8e8:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8ec:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
     8f0:	08078e63          	beqz	a5,98c <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8f4:	7f0000ef          	jal	10e4 <neorv32_uart_available>
     8f8:	0c051263          	bnez	a0,9bc <__neorv32_rte_panic+0xfc>
     8fc:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
     900:	00b7d713          	srli	a4,a5,0xb
     904:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     908:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
     90c:	04070263          	beqz	a4,950 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     910:	7d4000ef          	jal	10e4 <neorv32_uart_available>
     914:	0a051e63          	bnez	a0,9d0 <__neorv32_rte_panic+0x110>
     918:	34202973          	csrr	s2,mcause
  switch (cause) {
     91c:	00b00793          	li	a5,11
     920:	0527fa63          	bgeu	a5,s2,974 <__neorv32_rte_panic+0xb4>
     924:	800007b7          	lui	a5,0x80000
     928:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
     92c:	00f907b3          	add	a5,s2,a5
     930:	01c00713          	li	a4,28
     934:	0af76863          	bltu	a4,a5,9e4 <__neorv32_rte_panic+0x124>
     938:	00002737          	lui	a4,0x2
     93c:	00279793          	slli	a5,a5,0x2
     940:	a1070713          	addi	a4,a4,-1520 # 1a10 <__fini_array_end+0x3ac>
     944:	00e787b3          	add	a5,a5,a4
     948:	0007a783          	lw	a5,0(a5)
     94c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     950:	794000ef          	jal	10e4 <neorv32_uart_available>
     954:	fc0502e3          	beqz	a0,918 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
     958:	000015b7          	lui	a1,0x1
     95c:	71c58593          	addi	a1,a1,1820 # 171c <__fini_array_end+0xb8>
     960:	fff50537          	lui	a0,0xfff50
     964:	069000ef          	jal	11cc <neorv32_uart_puts>
     968:	34202973          	csrr	s2,mcause
  switch (cause) {
     96c:	00b00793          	li	a5,11
     970:	fb27eae3          	bltu	a5,s2,924 <__neorv32_rte_panic+0x64>
     974:	00002737          	lui	a4,0x2
     978:	00291793          	slli	a5,s2,0x2
     97c:	a8470713          	addi	a4,a4,-1404 # 1a84 <__fini_array_end+0x420>
     980:	00e787b3          	add	a5,a5,a4
     984:	0007a783          	lw	a5,0(a5)
     988:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     98c:	758000ef          	jal	10e4 <neorv32_uart_available>
     990:	f60506e3          	beqz	a0,8fc <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
     994:	000015b7          	lui	a1,0x1
     998:	71058593          	addi	a1,a1,1808 # 1710 <__fini_array_end+0xac>
     99c:	fff50537          	lui	a0,0xfff50
     9a0:	02d000ef          	jal	11cc <neorv32_uart_puts>
}
     9a4:	f59ff06f          	j	8fc <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
     9a8:	000015b7          	lui	a1,0x1
     9ac:	6ec58593          	addi	a1,a1,1772 # 16ec <__fini_array_end+0x88>
     9b0:	fff50537          	lui	a0,0xfff50
     9b4:	019000ef          	jal	11cc <neorv32_uart_puts>
}
     9b8:	f2dff06f          	j	8e4 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
     9bc:	000015b7          	lui	a1,0x1
     9c0:	70858593          	addi	a1,a1,1800 # 1708 <__fini_array_end+0xa4>
     9c4:	fff50537          	lui	a0,0xfff50
     9c8:	005000ef          	jal	11cc <neorv32_uart_puts>
}
     9cc:	f31ff06f          	j	8fc <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
     9d0:	000015b7          	lui	a1,0x1
     9d4:	71858593          	addi	a1,a1,1816 # 1718 <__fini_array_end+0xb4>
     9d8:	fff50537          	lui	a0,0xfff50
     9dc:	7f0000ef          	jal	11cc <neorv32_uart_puts>
}
     9e0:	f39ff06f          	j	918 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9e4:	fff50537          	lui	a0,0xfff50
     9e8:	6fc000ef          	jal	10e4 <neorv32_uart_available>
     9ec:	64051863          	bnez	a0,103c <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
     9f0:	000024b7          	lui	s1,0x2
     9f4:	9fc48493          	addi	s1,s1,-1540 # 19fc <__fini_array_end+0x398>
     9f8:	0004a583          	lw	a1,0(s1)
     9fc:	0044a603          	lw	a2,4(s1)
     a00:	0084a683          	lw	a3,8(s1)
     a04:	00c4a703          	lw	a4,12(s1)
     a08:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a0c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     a10:	00b12623          	sw	a1,12(sp)
     a14:	00c12823          	sw	a2,16(sp)
     a18:	00d12a23          	sw	a3,20(sp)
     a1c:	00e12c23          	sw	a4,24(sp)
     a20:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a24:	6c0000ef          	jal	10e4 <neorv32_uart_available>
     a28:	50051c63          	bnez	a0,f40 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     a2c:	00100993          	li	s3,1
     a30:	0480006f          	j	a78 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a34:	fff50537          	lui	a0,0xfff50
     a38:	000024b7          	lui	s1,0x2
     a3c:	6a8000ef          	jal	10e4 <neorv32_uart_available>
     a40:	9fc48493          	addi	s1,s1,-1540 # 19fc <__fini_array_end+0x398>
     a44:	fe0504e3          	beqz	a0,a2c <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
     a48:	000015b7          	lui	a1,0x1
     a4c:	75058593          	addi	a1,a1,1872 # 1750 <__fini_array_end+0xec>
     a50:	fff50537          	lui	a0,0xfff50
     a54:	778000ef          	jal	11cc <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     a58:	00100993          	li	s3,1
     a5c:	01c0006f          	j	a78 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a60:	fff50537          	lui	a0,0xfff50
     a64:	680000ef          	jal	10e4 <neorv32_uart_available>
     a68:	5e051463          	bnez	a0,1050 <__neorv32_rte_panic_halt+0x4a8>
     a6c:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
     a70:	00000993          	li	s3,0
     a74:	9fc48493          	addi	s1,s1,-1540 # 19fc <__fini_array_end+0x398>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a78:	fff50537          	lui	a0,0xfff50
     a7c:	668000ef          	jal	10e4 <neorv32_uart_available>
     a80:	58051063          	bnez	a0,1000 <__neorv32_rte_panic_halt+0x458>
     a84:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
     a88:	0004a583          	lw	a1,0(s1)
     a8c:	0044a603          	lw	a2,4(s1)
     a90:	0084a683          	lw	a3,8(s1)
     a94:	00c4a703          	lw	a4,12(s1)
     a98:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a9c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     aa0:	00b12623          	sw	a1,12(sp)
     aa4:	00c12823          	sw	a2,16(sp)
     aa8:	00d12a23          	sw	a3,20(sp)
     aac:	00e12c23          	sw	a4,24(sp)
     ab0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ab4:	630000ef          	jal	10e4 <neorv32_uart_available>
     ab8:	4e051863          	bnez	a0,fa8 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     abc:	fff50537          	lui	a0,0xfff50
     ac0:	624000ef          	jal	10e4 <neorv32_uart_available>
     ac4:	4c051863          	bnez	a0,f94 <__neorv32_rte_panic_halt+0x3ec>
     ac8:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
     acc:	0004a583          	lw	a1,0(s1)
     ad0:	0044a603          	lw	a2,4(s1)
     ad4:	0084a683          	lw	a3,8(s1)
     ad8:	00c4a703          	lw	a4,12(s1)
     adc:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ae0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     ae4:	00b12623          	sw	a1,12(sp)
     ae8:	00c12823          	sw	a2,16(sp)
     aec:	00d12a23          	sw	a3,20(sp)
     af0:	00e12c23          	sw	a4,24(sp)
     af4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     af8:	5ec000ef          	jal	10e4 <neorv32_uart_available>
     afc:	02051a63          	bnez	a0,b30 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
     b00:	08094063          	bltz	s2,b80 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
     b04:	08099c63          	bnez	s3,b9c <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b08:	fff50537          	lui	a0,0xfff50
     b0c:	5d8000ef          	jal	10e4 <neorv32_uart_available>
     b10:	0a051663          	bnez	a0,bbc <__neorv32_rte_panic_halt+0x14>
}
     b14:	03c12083          	lw	ra,60(sp)
     b18:	03412483          	lw	s1,52(sp)
     b1c:	03012903          	lw	s2,48(sp)
     b20:	02c12983          	lw	s3,44(sp)
     b24:	02812a03          	lw	s4,40(sp)
     b28:	04010113          	addi	sp,sp,64
     b2c:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
     b30:	03000593          	li	a1,48
     b34:	fff50537          	lui	a0,0xfff50
     b38:	02812c23          	sw	s0,56(sp)
     b3c:	67c000ef          	jal	11b8 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     b40:	07800593          	li	a1,120
     b44:	fff50537          	lui	a0,0xfff50
     b48:	670000ef          	jal	11b8 <neorv32_uart_putc>
     b4c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
     b50:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     b54:	008a57b3          	srl	a5,s4,s0
     b58:	00f7f793          	andi	a5,a5,15
     b5c:	02078793          	addi	a5,a5,32
     b60:	002787b3          	add	a5,a5,sp
     b64:	fec7c583          	lbu	a1,-20(a5)
     b68:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     b6c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     b70:	648000ef          	jal	11b8 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     b74:	fe9410e3          	bne	s0,s1,b54 <__neorv32_rte_panic+0x294>
     b78:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
     b7c:	f80954e3          	bgez	s2,b04 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b80:	fff50537          	lui	a0,0xfff50
     b84:	560000ef          	jal	10e4 <neorv32_uart_available>
     b88:	4a051063          	bnez	a0,1028 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
     b8c:	00100793          	li	a5,1
     b90:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     b94:	3047b073          	csrc	mie,a5
  if (fatal) {
     b98:	f60988e3          	beqz	s3,b08 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b9c:	fff50537          	lui	a0,0xfff50
     ba0:	544000ef          	jal	10e4 <neorv32_uart_available>
     ba4:	46051863          	bnez	a0,1014 <__neorv32_rte_panic_halt+0x46c>

00000ba8 <__neorv32_rte_panic_halt>:
    asm volatile (
     ba8:	10500073          	wfi
     bac:	ffdff06f          	j	ba8 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     bb0:	fff50537          	lui	a0,0xfff50
     bb4:	530000ef          	jal	10e4 <neorv32_uart_available>
     bb8:	f4050ee3          	beqz	a0,b14 <__neorv32_rte_panic+0x254>
}
     bbc:	03c12083          	lw	ra,60(sp)
     bc0:	03412483          	lw	s1,52(sp)
     bc4:	03012903          	lw	s2,48(sp)
     bc8:	02c12983          	lw	s3,44(sp)
     bcc:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
     bd0:	000025b7          	lui	a1,0x2
     bd4:	9e058593          	addi	a1,a1,-1568 # 19e0 <__fini_array_end+0x37c>
     bd8:	fff50537          	lui	a0,0xfff50
}
     bdc:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
     be0:	5ec0006f          	j	11cc <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     be4:	fff50537          	lui	a0,0xfff50
     be8:	4fc000ef          	jal	10e4 <neorv32_uart_available>
     bec:	46051c63          	bnez	a0,1064 <__neorv32_rte_panic_halt+0x4bc>
     bf0:	000024b7          	lui	s1,0x2
     bf4:	9fc48493          	addi	s1,s1,-1540 # 19fc <__fini_array_end+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     bf8:	00100993          	li	s3,1
     bfc:	e7dff06f          	j	a78 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c00:	fff50537          	lui	a0,0xfff50
     c04:	4e0000ef          	jal	10e4 <neorv32_uart_available>
     c08:	e60502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c0c:	000015b7          	lui	a1,0x1
     c10:	7b458593          	addi	a1,a1,1972 # 17b4 <__fini_array_end+0x150>
     c14:	fff50537          	lui	a0,0xfff50
     c18:	5b4000ef          	jal	11cc <neorv32_uart_puts>
}
     c1c:	e51ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c20:	fff50537          	lui	a0,0xfff50
     c24:	4c0000ef          	jal	10e4 <neorv32_uart_available>
     c28:	e40502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c2c:	000015b7          	lui	a1,0x1
     c30:	7d058593          	addi	a1,a1,2000 # 17d0 <__fini_array_end+0x16c>
     c34:	fff50537          	lui	a0,0xfff50
     c38:	594000ef          	jal	11cc <neorv32_uart_puts>
}
     c3c:	e31ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c40:	fff50537          	lui	a0,0xfff50
     c44:	4a0000ef          	jal	10e4 <neorv32_uart_available>
     c48:	e20502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c4c:	000015b7          	lui	a1,0x1
     c50:	7e458593          	addi	a1,a1,2020 # 17e4 <__fini_array_end+0x180>
     c54:	fff50537          	lui	a0,0xfff50
     c58:	574000ef          	jal	11cc <neorv32_uart_puts>
}
     c5c:	e11ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c60:	fff50537          	lui	a0,0xfff50
     c64:	480000ef          	jal	10e4 <neorv32_uart_available>
     c68:	e00502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c6c:	000025b7          	lui	a1,0x2
     c70:	80458593          	addi	a1,a1,-2044 # 1804 <__fini_array_end+0x1a0>
     c74:	fff50537          	lui	a0,0xfff50
     c78:	554000ef          	jal	11cc <neorv32_uart_puts>
}
     c7c:	df1ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c80:	fff50537          	lui	a0,0xfff50
     c84:	460000ef          	jal	10e4 <neorv32_uart_available>
     c88:	de0502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c8c:	000015b7          	lui	a1,0x1
     c90:	78858593          	addi	a1,a1,1928 # 1788 <__fini_array_end+0x124>
     c94:	fff50537          	lui	a0,0xfff50
     c98:	534000ef          	jal	11cc <neorv32_uart_puts>
}
     c9c:	dd1ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ca0:	fff50537          	lui	a0,0xfff50
     ca4:	440000ef          	jal	10e4 <neorv32_uart_available>
     ca8:	dc0502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     cac:	000015b7          	lui	a1,0x1
     cb0:	7a058593          	addi	a1,a1,1952 # 17a0 <__fini_array_end+0x13c>
     cb4:	fff50537          	lui	a0,0xfff50
     cb8:	514000ef          	jal	11cc <neorv32_uart_puts>
}
     cbc:	db1ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     cc0:	fff50537          	lui	a0,0xfff50
     cc4:	420000ef          	jal	10e4 <neorv32_uart_available>
     cc8:	da0502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     ccc:	000015b7          	lui	a1,0x1
     cd0:	77058593          	addi	a1,a1,1904 # 1770 <__fini_array_end+0x10c>
     cd4:	fff50537          	lui	a0,0xfff50
     cd8:	4f4000ef          	jal	11cc <neorv32_uart_puts>
}
     cdc:	d91ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ce0:	fff50537          	lui	a0,0xfff50
     ce4:	400000ef          	jal	10e4 <neorv32_uart_available>
     ce8:	d80502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     cec:	000025b7          	lui	a1,0x2
     cf0:	85058593          	addi	a1,a1,-1968 # 1850 <__fini_array_end+0x1ec>
     cf4:	fff50537          	lui	a0,0xfff50
     cf8:	4d4000ef          	jal	11cc <neorv32_uart_puts>
}
     cfc:	d71ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d00:	fff50537          	lui	a0,0xfff50
     d04:	3e0000ef          	jal	10e4 <neorv32_uart_available>
     d08:	d60502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d0c:	000025b7          	lui	a1,0x2
     d10:	83c58593          	addi	a1,a1,-1988 # 183c <__fini_array_end+0x1d8>
     d14:	fff50537          	lui	a0,0xfff50
     d18:	4b4000ef          	jal	11cc <neorv32_uart_puts>
}
     d1c:	d51ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d20:	fff50537          	lui	a0,0xfff50
     d24:	3c0000ef          	jal	10e4 <neorv32_uart_available>
     d28:	d40502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d2c:	000025b7          	lui	a1,0x2
     d30:	96458593          	addi	a1,a1,-1692 # 1964 <__fini_array_end+0x300>
     d34:	fff50537          	lui	a0,0xfff50
     d38:	494000ef          	jal	11cc <neorv32_uart_puts>
}
     d3c:	d31ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d40:	fff50537          	lui	a0,0xfff50
     d44:	3a0000ef          	jal	10e4 <neorv32_uart_available>
     d48:	d20502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d4c:	000025b7          	lui	a1,0x2
     d50:	88c58593          	addi	a1,a1,-1908 # 188c <__fini_array_end+0x228>
     d54:	fff50537          	lui	a0,0xfff50
     d58:	474000ef          	jal	11cc <neorv32_uart_puts>
}
     d5c:	d11ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d60:	fff50537          	lui	a0,0xfff50
     d64:	380000ef          	jal	10e4 <neorv32_uart_available>
     d68:	d00502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d6c:	000025b7          	lui	a1,0x2
     d70:	95458593          	addi	a1,a1,-1708 # 1954 <__fini_array_end+0x2f0>
     d74:	fff50537          	lui	a0,0xfff50
     d78:	454000ef          	jal	11cc <neorv32_uart_puts>
}
     d7c:	cf1ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d80:	fff50537          	lui	a0,0xfff50
     d84:	360000ef          	jal	10e4 <neorv32_uart_available>
     d88:	ce0502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d8c:	000025b7          	lui	a1,0x2
     d90:	87c58593          	addi	a1,a1,-1924 # 187c <__fini_array_end+0x218>
     d94:	fff50537          	lui	a0,0xfff50
     d98:	434000ef          	jal	11cc <neorv32_uart_puts>
}
     d9c:	cd1ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     da0:	fff50537          	lui	a0,0xfff50
     da4:	340000ef          	jal	10e4 <neorv32_uart_available>
     da8:	cc0502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     dac:	000025b7          	lui	a1,0x2
     db0:	86858593          	addi	a1,a1,-1944 # 1868 <__fini_array_end+0x204>
     db4:	fff50537          	lui	a0,0xfff50
     db8:	414000ef          	jal	11cc <neorv32_uart_puts>
}
     dbc:	cb1ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     dc0:	fff50537          	lui	a0,0xfff50
     dc4:	320000ef          	jal	10e4 <neorv32_uart_available>
     dc8:	ca0502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     dcc:	000025b7          	lui	a1,0x2
     dd0:	94058593          	addi	a1,a1,-1728 # 1940 <__fini_array_end+0x2dc>
     dd4:	fff50537          	lui	a0,0xfff50
     dd8:	3f4000ef          	jal	11cc <neorv32_uart_puts>
}
     ddc:	c91ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     de0:	fff50537          	lui	a0,0xfff50
     de4:	300000ef          	jal	10e4 <neorv32_uart_available>
     de8:	c80502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     dec:	000025b7          	lui	a1,0x2
     df0:	93058593          	addi	a1,a1,-1744 # 1930 <__fini_array_end+0x2cc>
     df4:	fff50537          	lui	a0,0xfff50
     df8:	3d4000ef          	jal	11cc <neorv32_uart_puts>
}
     dfc:	c71ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e00:	fff50537          	lui	a0,0xfff50
     e04:	2e0000ef          	jal	10e4 <neorv32_uart_available>
     e08:	c60502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e0c:	000025b7          	lui	a1,0x2
     e10:	92058593          	addi	a1,a1,-1760 # 1920 <__fini_array_end+0x2bc>
     e14:	fff50537          	lui	a0,0xfff50
     e18:	3b4000ef          	jal	11cc <neorv32_uart_puts>
}
     e1c:	c51ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e20:	fff50537          	lui	a0,0xfff50
     e24:	2c0000ef          	jal	10e4 <neorv32_uart_available>
     e28:	c40502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e2c:	000025b7          	lui	a1,0x2
     e30:	91058593          	addi	a1,a1,-1776 # 1910 <__fini_array_end+0x2ac>
     e34:	fff50537          	lui	a0,0xfff50
     e38:	394000ef          	jal	11cc <neorv32_uart_puts>
}
     e3c:	c31ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e40:	fff50537          	lui	a0,0xfff50
     e44:	2a0000ef          	jal	10e4 <neorv32_uart_available>
     e48:	c20502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e4c:	000025b7          	lui	a1,0x2
     e50:	90058593          	addi	a1,a1,-1792 # 1900 <__fini_array_end+0x29c>
     e54:	fff50537          	lui	a0,0xfff50
     e58:	374000ef          	jal	11cc <neorv32_uart_puts>
}
     e5c:	c11ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e60:	fff50537          	lui	a0,0xfff50
     e64:	280000ef          	jal	10e4 <neorv32_uart_available>
     e68:	c00502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e6c:	000025b7          	lui	a1,0x2
     e70:	8f058593          	addi	a1,a1,-1808 # 18f0 <__fini_array_end+0x28c>
     e74:	fff50537          	lui	a0,0xfff50
     e78:	354000ef          	jal	11cc <neorv32_uart_puts>
}
     e7c:	bf1ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e80:	fff50537          	lui	a0,0xfff50
     e84:	260000ef          	jal	10e4 <neorv32_uart_available>
     e88:	be0502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e8c:	000025b7          	lui	a1,0x2
     e90:	8e058593          	addi	a1,a1,-1824 # 18e0 <__fini_array_end+0x27c>
     e94:	fff50537          	lui	a0,0xfff50
     e98:	334000ef          	jal	11cc <neorv32_uart_puts>
}
     e9c:	bd1ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ea0:	fff50537          	lui	a0,0xfff50
     ea4:	240000ef          	jal	10e4 <neorv32_uart_available>
     ea8:	bc0502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     eac:	000025b7          	lui	a1,0x2
     eb0:	8d058593          	addi	a1,a1,-1840 # 18d0 <__fini_array_end+0x26c>
     eb4:	fff50537          	lui	a0,0xfff50
     eb8:	314000ef          	jal	11cc <neorv32_uart_puts>
}
     ebc:	bb1ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ec0:	fff50537          	lui	a0,0xfff50
     ec4:	220000ef          	jal	10e4 <neorv32_uart_available>
     ec8:	ba0502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     ecc:	000025b7          	lui	a1,0x2
     ed0:	8bc58593          	addi	a1,a1,-1860 # 18bc <__fini_array_end+0x258>
     ed4:	fff50537          	lui	a0,0xfff50
     ed8:	2f4000ef          	jal	11cc <neorv32_uart_puts>
}
     edc:	b91ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ee0:	fff50537          	lui	a0,0xfff50
     ee4:	200000ef          	jal	10e4 <neorv32_uart_available>
     ee8:	b80502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     eec:	000025b7          	lui	a1,0x2
     ef0:	8ac58593          	addi	a1,a1,-1876 # 18ac <__fini_array_end+0x248>
     ef4:	fff50537          	lui	a0,0xfff50
     ef8:	2d4000ef          	jal	11cc <neorv32_uart_puts>
}
     efc:	b71ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     f00:	fff50537          	lui	a0,0xfff50
     f04:	1e0000ef          	jal	10e4 <neorv32_uart_available>
     f08:	b60502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     f0c:	000025b7          	lui	a1,0x2
     f10:	89c58593          	addi	a1,a1,-1892 # 189c <__fini_array_end+0x238>
     f14:	fff50537          	lui	a0,0xfff50
     f18:	2b4000ef          	jal	11cc <neorv32_uart_puts>
}
     f1c:	b51ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     f20:	fff50537          	lui	a0,0xfff50
     f24:	1c0000ef          	jal	10e4 <neorv32_uart_available>
     f28:	b40502e3          	beqz	a0,a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     f2c:	000025b7          	lui	a1,0x2
     f30:	82458593          	addi	a1,a1,-2012 # 1824 <__fini_array_end+0x1c0>
     f34:	fff50537          	lui	a0,0xfff50
     f38:	294000ef          	jal	11cc <neorv32_uart_puts>
}
     f3c:	b31ff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
     f40:	03000593          	li	a1,48
     f44:	fff50537          	lui	a0,0xfff50
     f48:	02812c23          	sw	s0,56(sp)
     f4c:	26c000ef          	jal	11b8 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     f50:	07800593          	li	a1,120
     f54:	fff50537          	lui	a0,0xfff50
     f58:	260000ef          	jal	11b8 <neorv32_uart_putc>
     f5c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
     f60:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     f64:	008957b3          	srl	a5,s2,s0
     f68:	00f7f793          	andi	a5,a5,15
     f6c:	02078793          	addi	a5,a5,32
     f70:	002787b3          	add	a5,a5,sp
     f74:	fec7c583          	lbu	a1,-20(a5)
     f78:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     f7c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     f80:	238000ef          	jal	11b8 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     f84:	ff3410e3          	bne	s0,s3,f64 <__neorv32_rte_panic_halt+0x3bc>
     f88:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     f8c:	00100993          	li	s3,1
     f90:	ae9ff06f          	j	a78 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
     f94:	000025b7          	lui	a1,0x2
     f98:	99058593          	addi	a1,a1,-1648 # 1990 <__fini_array_end+0x32c>
     f9c:	fff50537          	lui	a0,0xfff50
     fa0:	22c000ef          	jal	11cc <neorv32_uart_puts>
}
     fa4:	b25ff06f          	j	ac8 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
     fa8:	03000593          	li	a1,48
     fac:	fff50537          	lui	a0,0xfff50
     fb0:	02812c23          	sw	s0,56(sp)
     fb4:	03512223          	sw	s5,36(sp)
     fb8:	200000ef          	jal	11b8 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     fbc:	07800593          	li	a1,120
     fc0:	fff50537          	lui	a0,0xfff50
     fc4:	1f4000ef          	jal	11b8 <neorv32_uart_putc>
     fc8:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
     fcc:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     fd0:	008a57b3          	srl	a5,s4,s0
     fd4:	00f7f793          	andi	a5,a5,15
     fd8:	02078793          	addi	a5,a5,32
     fdc:	002787b3          	add	a5,a5,sp
     fe0:	fec7c583          	lbu	a1,-20(a5)
     fe4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     fe8:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     fec:	1cc000ef          	jal	11b8 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     ff0:	ff5410e3          	bne	s0,s5,fd0 <__neorv32_rte_panic_halt+0x428>
     ff4:	03812403          	lw	s0,56(sp)
     ff8:	02412a83          	lw	s5,36(sp)
     ffc:	ac1ff06f          	j	abc <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1000:	000025b7          	lui	a1,0x2
    1004:	98858593          	addi	a1,a1,-1656 # 1988 <__fini_array_end+0x324>
    1008:	fff50537          	lui	a0,0xfff50
    100c:	1c0000ef          	jal	11cc <neorv32_uart_puts>
}
    1010:	a75ff06f          	j	a84 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1014:	000025b7          	lui	a1,0x2
    1018:	9b058593          	addi	a1,a1,-1616 # 19b0 <__fini_array_end+0x34c>
    101c:	fff50537          	lui	a0,0xfff50
    1020:	1ac000ef          	jal	11cc <neorv32_uart_puts>
}
    1024:	b85ff06f          	j	ba8 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1028:	000025b7          	lui	a1,0x2
    102c:	99858593          	addi	a1,a1,-1640 # 1998 <__fini_array_end+0x334>
    1030:	fff50537          	lui	a0,0xfff50
    1034:	198000ef          	jal	11cc <neorv32_uart_puts>
}
    1038:	b55ff06f          	j	b8c <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    103c:	000025b7          	lui	a1,0x2
    1040:	97458593          	addi	a1,a1,-1676 # 1974 <__fini_array_end+0x310>
    1044:	fff50537          	lui	a0,0xfff50
    1048:	184000ef          	jal	11cc <neorv32_uart_puts>
}
    104c:	9a5ff06f          	j	9f0 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1050:	000015b7          	lui	a1,0x1
    1054:	73c58593          	addi	a1,a1,1852 # 173c <__fini_array_end+0xd8>
    1058:	fff50537          	lui	a0,0xfff50
    105c:	170000ef          	jal	11cc <neorv32_uart_puts>
}
    1060:	a0dff06f          	j	a6c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1064:	000015b7          	lui	a1,0x1
    1068:	72058593          	addi	a1,a1,1824 # 1720 <__fini_array_end+0xbc>
    106c:	fff50537          	lui	a0,0xfff50
    1070:	15c000ef          	jal	11cc <neorv32_uart_puts>
    1074:	b7dff06f          	j	bf0 <__neorv32_rte_panic_halt+0x48>

00001078 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1078:	000027b7          	lui	a5,0x2
    107c:	80078793          	addi	a5,a5,-2048 # 1800 <__fini_array_end+0x19c>
    1080:	30079073          	csrw	mstatus,a5
    1084:	00000793          	li	a5,0
    1088:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    108c:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1090:	04079063          	bnez	a5,10d0 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1094:	000015b7          	lui	a1,0x1
    1098:	80005637          	lui	a2,0x80005
    109c:	8c058593          	addi	a1,a1,-1856 # 8c0 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    10a0:	00000713          	li	a4,0
    10a4:	03c60613          	addi	a2,a2,60 # 8000503c <__neorv32_rte_vector_lut>
    10a8:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    10ac:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    10b0:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    10b4:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    10b8:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    10bc:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    10c0:	00f607b3          	add	a5,a2,a5
    10c4:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    10c8:	00170713          	addi	a4,a4,1
    10cc:	fea710e3          	bne	a4,a0,10ac <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    10d0:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    10d4:	77400793          	li	a5,1908
    10d8:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    10dc:	30579073          	csrw	mtvec,a5
}
    10e0:	00008067          	ret

000010e4 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    10e4:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    10e8:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    10ec:	02e50463          	beq	a0,a4,1114 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    10f0:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    10f4:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    10f8:	00e78463          	beq	a5,a4,1100 <neorv32_uart_available+0x1c>
  }
}
    10fc:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1100:	fffe07b7          	lui	a5,0xfffe0
    1104:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1108:	020007b7          	lui	a5,0x2000
    110c:	00f57533          	and	a0,a0,a5
}
    1110:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1114:	fffe07b7          	lui	a5,0xfffe0
    1118:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    111c:	000207b7          	lui	a5,0x20
    1120:	00f57533          	and	a0,a0,a5
    1124:	00008067          	ret

00001128 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1128:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    112c:	fffe07b7          	lui	a5,0xfffe0
    1130:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1134:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1138:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    113c:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1140:	00000693          	li	a3,0
    1144:	02f77c63          	bgeu	a4,a5,117c <neorv32_uart_setup+0x54>
    1148:	3ff00593          	li	a1,1023
    114c:	0100006f          	j	115c <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    1150:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1154:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1158:	00f5fe63          	bgeu	a1,a5,1174 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    115c:	ffe68713          	addi	a4,a3,-2
    1160:	ffd77713          	andi	a4,a4,-3
    1164:	fe0716e3          	bnez	a4,1150 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1168:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    116c:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1170:	fef5e6e3          	bltu	a1,a5,115c <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1174:	00369693          	slli	a3,a3,0x3
    1178:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    117c:	fff78793          	addi	a5,a5,-1
    1180:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1184:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1188:	00679793          	slli	a5,a5,0x6
    118c:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xe3b0>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1190:	00e67733          	and	a4,a2,a4
    1194:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1198:	00b7f7b3          	and	a5,a5,a1
    119c:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    11a0:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    11a4:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    11a8:	00d50463          	beq	a0,a3,11b0 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    11ac:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    11b0:	00e52023          	sw	a4,0(a0)
}
    11b4:	00008067          	ret

000011b8 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    11b8:	00052783          	lw	a5,0(a0)
    11bc:	00c79713          	slli	a4,a5,0xc
    11c0:	fe075ce3          	bgez	a4,11b8 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    11c4:	00b52223          	sw	a1,4(a0)
}
    11c8:	00008067          	ret

000011cc <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    11cc:	0005c683          	lbu	a3,0(a1)
    11d0:	00158613          	addi	a2,a1,1
    11d4:	02068663          	beqz	a3,1200 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    11d8:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    11dc:	00d00813          	li	a6,13
    if (c == '\n') {
    11e0:	02b68263          	beq	a3,a1,1204 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    11e4:	00052783          	lw	a5,0(a0)
    11e8:	00c79713          	slli	a4,a5,0xc
    11ec:	fe075ce3          	bgez	a4,11e4 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    11f0:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    11f4:	00064683          	lbu	a3,0(a2)
    11f8:	00160613          	addi	a2,a2,1
    11fc:	fe0692e3          	bnez	a3,11e0 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1200:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1204:	00052783          	lw	a5,0(a0)
    1208:	00c79713          	slli	a4,a5,0xc
    120c:	fe075ce3          	bgez	a4,1204 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1210:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1214:	fd1ff06f          	j	11e4 <neorv32_uart_puts+0x18>

00001218 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1218:	fa010113          	addi	sp,sp,-96
    121c:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1220:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1224:	00012623          	sw	zero,12(sp)
    1228:	00012823          	sw	zero,16(sp)
    122c:	00012a23          	sw	zero,20(sp)
    1230:	00012c23          	sw	zero,24(sp)
    1234:	00012e23          	sw	zero,28(sp)
    1238:	02012023          	sw	zero,32(sp)
    123c:	02012223          	sw	zero,36(sp)
    1240:	02012423          	sw	zero,40(sp)
    1244:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    1248:	0c070663          	beqz	a4,1314 <neorv32_uart_vprintf+0xfc>
    124c:	05212823          	sw	s2,80(sp)
    1250:	05312623          	sw	s3,76(sp)
    1254:	00002937          	lui	s2,0x2
    1258:	000029b7          	lui	s3,0x2
    125c:	04812c23          	sw	s0,88(sp)
    1260:	04912a23          	sw	s1,84(sp)
    1264:	05412423          	sw	s4,72(sp)
    1268:	05512223          	sw	s5,68(sp)
    126c:	00060813          	mv	a6,a2
    1270:	05612023          	sw	s6,64(sp)
    1274:	03712e23          	sw	s7,60(sp)
    1278:	00050413          	mv	s0,a0
    127c:	00158613          	addi	a2,a1,1
    1280:	02500493          	li	s1,37
    1284:	00a00a93          	li	s5,10
    1288:	b0d90913          	addi	s2,s2,-1267 # 1b0d <_ctype_+0x1>
    128c:	00100a13          	li	s4,1
    1290:	ab498993          	addi	s3,s3,-1356 # 1ab4 <__fini_array_end+0x450>
    if (c == '%') {
    1294:	2a971c63          	bne	a4,s1,154c <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    1298:	0015c783          	lbu	a5,1(a1)
    129c:	00258b13          	addi	s6,a1,2
    12a0:	01278733          	add	a4,a5,s2
    12a4:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    12a8:	00377713          	andi	a4,a4,3
    12ac:	09470c63          	beq	a4,s4,1344 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    12b0:	02978063          	beq	a5,s1,12d0 <neorv32_uart_vprintf+0xb8>
    12b4:	f9d78713          	addi	a4,a5,-99
    12b8:	01500693          	li	a3,21
    12bc:	06e6e263          	bltu	a3,a4,1320 <neorv32_uart_vprintf+0x108>
    12c0:	00271713          	slli	a4,a4,0x2
    12c4:	01370733          	add	a4,a4,s3
    12c8:	00072703          	lw	a4,0(a4)
    12cc:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12d0:	00042783          	lw	a5,0(s0)
    12d4:	00c79713          	slli	a4,a5,0xc
    12d8:	fe075ce3          	bgez	a4,12d0 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12dc:	02500793          	li	a5,37
    12e0:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    12e4:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    12e8:	0005c703          	lbu	a4,0(a1)
    12ec:	00158613          	addi	a2,a1,1
    12f0:	fa0712e3          	bnez	a4,1294 <neorv32_uart_vprintf+0x7c>
    12f4:	05812403          	lw	s0,88(sp)
    12f8:	05412483          	lw	s1,84(sp)
    12fc:	05012903          	lw	s2,80(sp)
    1300:	04c12983          	lw	s3,76(sp)
    1304:	04812a03          	lw	s4,72(sp)
    1308:	04412a83          	lw	s5,68(sp)
    130c:	04012b03          	lw	s6,64(sp)
    1310:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1314:	05c12083          	lw	ra,92(sp)
    1318:	06010113          	addi	sp,sp,96
    131c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1320:	00042703          	lw	a4,0(s0)
    1324:	00c71693          	slli	a3,a4,0xc
    1328:	fe06dce3          	bgez	a3,1320 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    132c:	02500713          	li	a4,37
    1330:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1334:	00042703          	lw	a4,0(s0)
    1338:	00c71693          	slli	a3,a4,0xc
    133c:	fe06dce3          	bgez	a3,1334 <neorv32_uart_vprintf+0x11c>
    1340:	fa1ff06f          	j	12e0 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    1344:	02078793          	addi	a5,a5,32
    1348:	0ff7f793          	zext.b	a5,a5
    134c:	f65ff06f          	j	12b0 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1350:	00082583          	lw	a1,0(a6)
    1354:	01000613          	li	a2,16
    1358:	00c10513          	addi	a0,sp,12
    135c:	00480b93          	addi	s7,a6,4
    1360:	b64ff0ef          	jal	6c4 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1364:	00c10513          	addi	a0,sp,12
    1368:	270000ef          	jal	15d8 <strlen>
          while (i--) { // add leading zeros
    136c:	00700693          	li	a3,7
    1370:	00800793          	li	a5,8
    1374:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1378:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    137c:	fff00613          	li	a2,-1
    1380:	00f50e63          	beq	a0,a5,139c <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1384:	00042783          	lw	a5,0(s0)
    1388:	00c79713          	slli	a4,a5,0xc
    138c:	fe075ce3          	bgez	a4,1384 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1390:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1394:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    1398:	fec696e3          	bne	a3,a2,1384 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    139c:	00c14683          	lbu	a3,12(sp)
    13a0:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    13a4:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13a8:	00d00513          	li	a0,13
  while ((c = *s++)) {
    13ac:	02068263          	beqz	a3,13d0 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    13b0:	02b68663          	beq	a3,a1,13dc <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13b4:	00042783          	lw	a5,0(s0)
    13b8:	00c79713          	slli	a4,a5,0xc
    13bc:	fe075ce3          	bgez	a4,13b4 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    13c0:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13c4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    13c8:	fff64683          	lbu	a3,-1(a2)
    13cc:	fe0692e3          	bnez	a3,13b0 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    13d0:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    13d4:	000b0593          	mv	a1,s6
    13d8:	f11ff06f          	j	12e8 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13dc:	00042783          	lw	a5,0(s0)
    13e0:	00c79713          	slli	a4,a5,0xc
    13e4:	fe075ce3          	bgez	a4,13dc <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13e8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13ec:	fc9ff06f          	j	13b4 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    13f0:	00082583          	lw	a1,0(a6)
    13f4:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    13f8:	1805c463          	bltz	a1,1580 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    13fc:	00a00613          	li	a2,10
    1400:	00c10513          	addi	a0,sp,12
    1404:	ac0ff0ef          	jal	6c4 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1408:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    140c:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1410:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1414:	ec068ae3          	beqz	a3,12e8 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1418:	00a00593          	li	a1,10
  while ((c = *s++)) {
    141c:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1420:	00d00513          	li	a0,13
    if (c == '\n') {
    1424:	02b68263          	beq	a3,a1,1448 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1428:	00042783          	lw	a5,0(s0)
    142c:	00c79713          	slli	a4,a5,0xc
    1430:	fe075ce3          	bgez	a4,1428 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    1434:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1438:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    143c:	fff64683          	lbu	a3,-1(a2)
    1440:	f80688e3          	beqz	a3,13d0 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1444:	feb692e3          	bne	a3,a1,1428 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1448:	00042783          	lw	a5,0(s0)
    144c:	00c79713          	slli	a4,a5,0xc
    1450:	fe075ce3          	bgez	a4,1448 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1454:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1458:	fd1ff06f          	j	1428 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    145c:	00082683          	lw	a3,0(a6)
    1460:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1464:	00042783          	lw	a5,0(s0)
    1468:	00c79713          	slli	a4,a5,0xc
    146c:	fe075ce3          	bgez	a4,1464 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1470:	0ff6f793          	zext.b	a5,a3
    1474:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1478:	000b0593          	mv	a1,s6
}
    147c:	e6dff06f          	j	12e8 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1480:	00082583          	lw	a1,0(a6)
    1484:	00a00613          	li	a2,10
    1488:	00c10513          	addi	a0,sp,12
    148c:	00480b93          	addi	s7,a6,4
    1490:	a34ff0ef          	jal	6c4 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1494:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1498:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    149c:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    14a0:	e40684e3          	beqz	a3,12e8 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    14a4:	00a00593          	li	a1,10
  while ((c = *s++)) {
    14a8:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14ac:	00d00513          	li	a0,13
    if (c == '\n') {
    14b0:	02b68263          	beq	a3,a1,14d4 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14b4:	00042783          	lw	a5,0(s0)
    14b8:	00c79713          	slli	a4,a5,0xc
    14bc:	fe075ce3          	bgez	a4,14b4 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    14c0:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14c4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    14c8:	fff64683          	lbu	a3,-1(a2)
    14cc:	f00682e3          	beqz	a3,13d0 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    14d0:	feb692e3          	bne	a3,a1,14b4 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14d4:	00042783          	lw	a5,0(s0)
    14d8:	00c79713          	slli	a4,a5,0xc
    14dc:	fe075ce3          	bgez	a4,14d4 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14e0:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14e4:	fd1ff06f          	j	14b4 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    14e8:	00082503          	lw	a0,0(a6)
    14ec:	00480893          	addi	a7,a6,4
    14f0:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    14f4:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    14f8:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    14fc:	00150513          	addi	a0,a0,1
    1500:	de0684e3          	beqz	a3,12e8 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1504:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1508:	00d00593          	li	a1,13
    if (c == '\n') {
    150c:	02c68663          	beq	a3,a2,1538 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1510:	00042783          	lw	a5,0(s0)
    1514:	00c79713          	slli	a4,a5,0xc
    1518:	fe075ce3          	bgez	a4,1510 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    151c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1520:	00054683          	lbu	a3,0(a0)
    1524:	00150513          	addi	a0,a0,1
    1528:	fe0692e3          	bnez	a3,150c <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    152c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1530:	000b0593          	mv	a1,s6
    1534:	db5ff06f          	j	12e8 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1538:	00042783          	lw	a5,0(s0)
    153c:	00c79713          	slli	a4,a5,0xc
    1540:	fe075ce3          	bgez	a4,1538 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1544:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1548:	fc9ff06f          	j	1510 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    154c:	01570e63          	beq	a4,s5,1568 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1550:	00042783          	lw	a5,0(s0)
    1554:	00c79693          	slli	a3,a5,0xc
    1558:	fe06dce3          	bgez	a3,1550 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    155c:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1560:	00060593          	mv	a1,a2
}
    1564:	d85ff06f          	j	12e8 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1568:	00042783          	lw	a5,0(s0)
    156c:	00c79693          	slli	a3,a5,0xc
    1570:	fe06dce3          	bgez	a3,1568 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1574:	00d00793          	li	a5,13
    1578:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    157c:	fd5ff06f          	j	1550 <neorv32_uart_vprintf+0x338>
            n = -n;
    1580:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1584:	00042783          	lw	a5,0(s0)
    1588:	00c79713          	slli	a4,a5,0xc
    158c:	fe075ce3          	bgez	a4,1584 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1590:	02d00793          	li	a5,45
    1594:	00f42223          	sw	a5,4(s0)
}
    1598:	e65ff06f          	j	13fc <neorv32_uart_vprintf+0x1e4>

0000159c <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    159c:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    15a0:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    15a4:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    15a8:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    15ac:	00112e23          	sw	ra,28(sp)
    15b0:	02d12623          	sw	a3,44(sp)
    15b4:	02e12823          	sw	a4,48(sp)
    15b8:	02f12a23          	sw	a5,52(sp)
    15bc:	03012c23          	sw	a6,56(sp)
    15c0:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    15c4:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    15c8:	c51ff0ef          	jal	1218 <neorv32_uart_vprintf>
  va_end(args);
}
    15cc:	01c12083          	lw	ra,28(sp)
    15d0:	04010113          	addi	sp,sp,64
    15d4:	00008067          	ret

000015d8 <strlen>:
    15d8:	00357793          	andi	a5,a0,3
    15dc:	00050713          	mv	a4,a0
    15e0:	04079c63          	bnez	a5,1638 <strlen+0x60>
    15e4:	7f7f86b7          	lui	a3,0x7f7f8
    15e8:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    15ec:	fff00593          	li	a1,-1
    15f0:	00072603          	lw	a2,0(a4)
    15f4:	00470713          	addi	a4,a4,4
    15f8:	00d677b3          	and	a5,a2,a3
    15fc:	00d787b3          	add	a5,a5,a3
    1600:	00c7e7b3          	or	a5,a5,a2
    1604:	00d7e7b3          	or	a5,a5,a3
    1608:	feb784e3          	beq	a5,a1,15f0 <strlen+0x18>
    160c:	ffc74683          	lbu	a3,-4(a4)
    1610:	40a707b3          	sub	a5,a4,a0
    1614:	04068463          	beqz	a3,165c <strlen+0x84>
    1618:	ffd74683          	lbu	a3,-3(a4)
    161c:	02068c63          	beqz	a3,1654 <strlen+0x7c>
    1620:	ffe74503          	lbu	a0,-2(a4)
    1624:	00a03533          	snez	a0,a0
    1628:	00f50533          	add	a0,a0,a5
    162c:	ffe50513          	addi	a0,a0,-2
    1630:	00008067          	ret
    1634:	fa0688e3          	beqz	a3,15e4 <strlen+0xc>
    1638:	00074783          	lbu	a5,0(a4)
    163c:	00170713          	addi	a4,a4,1
    1640:	00377693          	andi	a3,a4,3
    1644:	fe0798e3          	bnez	a5,1634 <strlen+0x5c>
    1648:	40a70733          	sub	a4,a4,a0
    164c:	fff70513          	addi	a0,a4,-1
    1650:	00008067          	ret
    1654:	ffd78513          	addi	a0,a5,-3
    1658:	00008067          	ret
    165c:	ffc78513          	addi	a0,a5,-4
    1660:	00008067          	ret
