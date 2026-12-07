
C:\Users\Fabia\AppData\Local\Temp\afib-vec-cpu-693a7165d8\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__fini_array_end+0x1f0>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	b8838393          	addi	t2,t2,-1144 # 1bbc <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <total_mmio_w>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <total_mmio_w>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <total_mmio_w>
      54:	80005597          	auipc	a1,0x80005
      58:	0f058593          	addi	a1,a1,240 # 80005144 <__crt0_bss_end>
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
     124:	4f040413          	addi	s0,s0,1264 # 1610 <__fini_array_end>
  la    x9, __init_array_end
     128:	00001497          	auipc	s1,0x1
     12c:	4e848493          	addi	s1,s1,1256 # 1610 <__fini_array_end>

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
     184:	49040413          	addi	s0,s0,1168 # 1610 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00001497          	auipc	s1,0x1
     18c:	48848493          	addi	s1,s1,1160 # 1610 <__fini_array_end>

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
     1c0:	f9010113          	addi	sp,sp,-112
     1c4:	06112623          	sw	ra,108(sp)
     1c8:	06812423          	sw	s0,104(sp)
     1cc:	06912223          	sw	s1,100(sp)
     1d0:	07212023          	sw	s2,96(sp)
     1d4:	05312e23          	sw	s3,92(sp)
     1d8:	05412c23          	sw	s4,88(sp)
     1dc:	05512a23          	sw	s5,84(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     1e0:	645000ef          	jal	1024 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     1e4:	000055b7          	lui	a1,0x5
     1e8:	00000613          	li	a2,0
     1ec:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x2f44>
     1f0:	fff50537          	lui	a0,0xfff50
     1f4:	6e1000ef          	jal	10d4 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     1f8:	00100793          	li	a5,1
     1fc:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     200:	80004737          	lui	a4,0x80004
     204:	04070813          	addi	a6,a4,64 # 80004040 <buf0>
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
#endif
#if defined(AFIB_CNN4_ONLY) && !defined(AFIB_HOST_CHECK)
    uint32_t cnn4_state = UINT32_C(0x73000004);
     208:	730007b7          	lui	a5,0x73000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     20c:	001965b7          	lui	a1,0x196
     210:	3c6ef637          	lui	a2,0x3c6ef
     214:	41080e93          	addi	t4,a6,1040
     218:	04070713          	addi	a4,a4,64
    uint32_t cnn4_state = UINT32_C(0x73000004);
     21c:	00478793          	addi	a5,a5,4 # 73000004 <__neorv32_ram_size+0x72ff0004>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     220:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     224:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     228:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     22c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     230:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     234:	0187d693          	srli	a3,a5,0x18
     238:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     23c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     240:	feee94e3          	bne	t4,a4,228 <main+0x68>
     244:	80003737          	lui	a4,0x80003
     248:	03c70e13          	addi	t3,a4,60 # 8000303c <buf1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     24c:	001965b7          	lui	a1,0x196
     250:	3c6ef637          	lui	a2,0x3c6ef
     254:	410e0513          	addi	a0,t3,1040
    for (uint32_t i = 0; i < count; ++i)
     258:	03c70713          	addi	a4,a4,60
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     25c:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     260:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     264:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     268:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     26c:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     270:	0187d693          	srli	a3,a5,0x18
     274:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     278:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     27c:	fee514e3          	bne	a0,a4,264 <main+0xa4>
    prof = (profile_t){0};
     280:	80001737          	lui	a4,0x80001
     284:	01870713          	addi	a4,a4,24 # 80001018 <prof>
     288:	00072023          	sw	zero,0(a4)
     28c:	00072223          	sw	zero,4(a4)
     290:	00072423          	sw	zero,8(a4)
     294:	00072623          	sw	zero,12(a4)
     298:	00072823          	sw	zero,16(a4)
     29c:	00072a23          	sw	zero,20(a4)
     2a0:	00072c23          	sw	zero,24(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     2a4:	b0002973          	csrr	s2,mcycle
    for (uint32_t i = 0; i < count; ++i) {
     2a8:	80002337          	lui	t1,0x80002
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     2ac:	000103b7          	lui	t2,0x10
     2b0:	00008437          	lui	s0,0x8
     2b4:	03830513          	addi	a0,t1,56 # 80002038 <buf_skip>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     2b8:	000e0f13          	mv	t5,t3
     2bc:	03830313          	addi	t1,t1,56
     2c0:	00080893          	mv	a7,a6
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     2c4:	3b0002b7          	lui	t0,0x3b000
     2c8:	45000fb7          	lui	t6,0x45000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     2cc:	fff38393          	addi	t2,t2,-1 # ffff <__crt0_copy_data_src_begin+0xe443>
     2d0:	fff40413          	addi	s0,s0,-1 # 7fff <__crt0_copy_data_src_begin+0x6443>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     2d4:	08000093          	li	ra,128
     2d8:	07f00493          	li	s1,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     2dc:	000f0983          	lb	s3,0(t5)
     2e0:	00088603          	lb	a2,0(a7)
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     2e4:	000085b7          	lui	a1,0x8
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     2e8:	41f9d793          	srai	a5,s3,0x1f
     2ec:	41f65693          	srai	a3,a2,0x1f
     2f0:	0109da93          	srli	s5,s3,0x10
     2f4:	01065a13          	srli	s4,a2,0x10
     2f8:	01079793          	slli	a5,a5,0x10
     2fc:	01069693          	slli	a3,a3,0x10
     300:	00fae7b3          	or	a5,s5,a5
     304:	01099993          	slli	s3,s3,0x10
     308:	00da66b3          	or	a3,s4,a3
     30c:	01061613          	slli	a2,a2,0x10
     310:	02cfb633          	mulhu	a2,t6,a2
     314:	02f287b3          	mul	a5,t0,a5
     318:	0332b9b3          	mulhu	s3,t0,s3
     31c:	02df86b3          	mul	a3,t6,a3
     320:	013787b3          	add	a5,a5,s3
     324:	00c686b3          	add	a3,a3,a2
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
     328:	00d787b3          	add	a5,a5,a3
     32c:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     330:	4107d693          	srai	a3,a5,0x10
     334:	0077f633          	and	a2,a5,t2
     338:	0007c463          	bltz	a5,340 <main+0x180>
     33c:	00040593          	mv	a1,s0
     340:	00c5b5b3          	sltu	a1,a1,a2
     344:	00d585b3          	add	a1,a1,a3
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     348:	30158463          	beq	a1,ra,650 <main+0x490>
     34c:	00b30023          	sb	a1,0(t1)
    for (uint32_t i = 0; i < count; ++i) {
     350:	00188893          	addi	a7,a7,1
     354:	001f0f13          	addi	t5,t5,1
     358:	00130313          	addi	t1,t1,1
     35c:	f91e90e3          	bne	t4,a7,2dc <main+0x11c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     360:	b00028f3          	csrr	a7,mcycle
    const profile_t chosen = prof;
     364:	00072f83          	lw	t6,0(a4)
     368:	00472f03          	lw	t5,4(a4)
     36c:	00872303          	lw	t1,8(a4)
     370:	00c72583          	lw	a1,12(a4)
     374:	01072603          	lw	a2,16(a4)
     378:	01472683          	lw	a3,20(a4)
     37c:	01872783          	lw	a5,24(a4)
     380:	01f12c23          	sw	t6,24(sp)
     384:	01e12e23          	sw	t5,28(sp)
     388:	02612023          	sw	t1,32(sp)
     38c:	02b12223          	sw	a1,36(sp)
     390:	02c12423          	sw	a2,40(sp)
     394:	02d12623          	sw	a3,44(sp)
     398:	02f12823          	sw	a5,48(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     39c:	b0002373          	csrr	t1,mcycle
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
     3a0:	80000437          	lui	s0,0x80000
     3a4:	800004b7          	lui	s1,0x80000
     3a8:	00442f83          	lw	t6,4(s0) # 80000004 <total_mmio_r>
     3ac:	0004af03          	lw	t5,0(s1) # 80000000 <total_mmio_w>
    uint32_t hash = UINT32_C(2166136261);
     3b0:	811ca637          	lui	a2,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     3b4:	010002b7          	lui	t0,0x1000
     3b8:	41050593          	addi	a1,a0,1040 # fff50410 <__crt0_stack_top+0x7ff40410>
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
     3bc:	00050793          	mv	a5,a0
    uint32_t hash = UINT32_C(2166136261);
     3c0:	dc560613          	addi	a2,a2,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     3c4:	19328293          	addi	t0,t0,403 # 1000193 <__neorv32_ram_size+0xff0193>
     3c8:	0007c683          	lbu	a3,0(a5)
    for (uint32_t i = 0; i < count; ++i)
     3cc:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     3d0:	00c6c6b3          	xor	a3,a3,a2
     3d4:	02568633          	mul	a2,a3,t0
    for (uint32_t i = 0; i < count; ++i)
     3d8:	feb798e3          	bne	a5,a1,3c8 <main+0x208>
    prof = (profile_t){0};
     3dc:	800013b7          	lui	t2,0x80001
     3e0:	03438293          	addi	t0,t2,52 # 80001034 <buf_verify>
     3e4:	00072023          	sw	zero,0(a4)
     3e8:	00072223          	sw	zero,4(a4)
     3ec:	00072423          	sw	zero,8(a4)
     3f0:	00072623          	sw	zero,12(a4)
     3f4:	00072823          	sw	zero,16(a4)
     3f8:	00072a23          	sw	zero,20(a4)
     3fc:	00072c23          	sw	zero,24(a4)
     400:	03438393          	addi	t2,t2,52
        PROF_WRITE(regs[REG_VEC_A], a->words[w]);
     404:	f00000b7          	lui	ra,0xf0000
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     408:	b00029f3          	csrr	s3,mcycle
        PROF_WRITE(regs[REG_VEC_A], a->words[w]);
     40c:	01472783          	lw	a5,20(a4)
     410:	00082a03          	lw	s4,0(a6)
     414:	0004a683          	lw	a3,0(s1)
        PROF_WRITE(regs[REG_VEC_B], b->words[w]);
     418:	00278793          	addi	a5,a5,2
        PROF_WRITE(regs[REG_VEC_A], a->words[w]);
     41c:	1140a023          	sw	s4,256(ra) # f0000100 <__crt0_stack_top+0x6fff0100>
        PROF_WRITE(regs[REG_VEC_B], b->words[w]);
     420:	00f72a23          	sw	a5,20(a4)
     424:	000e2783          	lw	a5,0(t3)
     428:	00268693          	addi	a3,a3,2
     42c:	00d4a023          	sw	a3,0(s1)
     430:	10f0a223          	sw	a5,260(ra)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     434:	b00027f3          	csrr	a5,mcycle
        prof.move_in += cycle() - t0;
     438:	00472683          	lw	a3,4(a4)
     43c:	00d787b3          	add	a5,a5,a3
     440:	413787b3          	sub	a5,a5,s3
     444:	00f72223          	sw	a5,4(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     448:	b00029f3          	csrr	s3,mcycle
        out->words[w] = PROF_READ(regs[REG_VEC_B]);
     44c:	00442683          	lw	a3,4(s0)
     450:	01072783          	lw	a5,16(a4)
     454:	00168693          	addi	a3,a3,1
     458:	00d42223          	sw	a3,4(s0)
     45c:	1040a683          	lw	a3,260(ra)
     460:	00178793          	addi	a5,a5,1
     464:	00f72823          	sw	a5,16(a4)
     468:	00d3a023          	sw	a3,0(t2)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     46c:	b00027f3          	csrr	a5,mcycle
        prof.move_out_wait += cycle() - t0;
     470:	00872683          	lw	a3,8(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
     474:	00480813          	addi	a6,a6,4
     478:	004e0e13          	addi	t3,t3,4
        prof.move_out_wait += cycle() - t0;
     47c:	00d787b3          	add	a5,a5,a3
     480:	413787b3          	sub	a5,a5,s3
     484:	00f72423          	sw	a5,8(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
     488:	00438393          	addi	t2,t2,4
     48c:	f7d81ee3          	bne	a6,t4,408 <main+0x248>
    uint32_t errors = 0;
     490:	00000713          	li	a4,0
        errors += a[i] != b[i];
     494:	00050783          	lb	a5,0(a0)
     498:	00028683          	lb	a3,0(t0)
    for (uint32_t i = 0; i < count; ++i)
     49c:	00150513          	addi	a0,a0,1
     4a0:	00128293          	addi	t0,t0,1
        errors += a[i] != b[i];
     4a4:	40d787b3          	sub	a5,a5,a3
     4a8:	00f037b3          	snez	a5,a5
     4ac:	00f70733          	add	a4,a4,a5
    for (uint32_t i = 0; i < count; ++i)
     4b0:	fea592e3          	bne	a1,a0,494 <main+0x2d4>
    verify_mmio_r += total_mmio_r - mmio_r0;
     4b4:	80c1a503          	lw	a0,-2036(gp) # 8000000c <verify_mmio_r>
    verify_mmio_w += total_mmio_w - mmio_w0;
     4b8:	8081a583          	lw	a1,-2040(gp) # 80000008 <verify_mmio_w>
    verify_mmio_r += total_mmio_r - mmio_r0;
     4bc:	00442683          	lw	a3,4(s0)
    verify_mmio_w += total_mmio_w - mmio_w0;
     4c0:	0004a783          	lw	a5,0(s1)
    verify_mmio_r += total_mmio_r - mmio_r0;
     4c4:	00a686b3          	add	a3,a3,a0
    verify_mmio_w += total_mmio_w - mmio_w0;
     4c8:	00b787b3          	add	a5,a5,a1
    verify_mmio_r += total_mmio_r - mmio_r0;
     4cc:	41f686b3          	sub	a3,a3,t6
    verify_mmio_w += total_mmio_w - mmio_w0;
     4d0:	41e787b3          	sub	a5,a5,t5
    verify_mmio_r += total_mmio_r - mmio_r0;
     4d4:	80d1a623          	sw	a3,-2036(gp) # 8000000c <verify_mmio_r>
    verify_mmio_w += total_mmio_w - mmio_w0;
     4d8:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_mmio_w>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     4dc:	b0002573          	csrr	a0,mcycle
    verify_cycles += cycle() - t0;
     4e0:	8101a583          	lw	a1,-2032(gp) # 80000010 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     4e4:	8141a683          	lw	a3,-2028(gp) # 80000014 <metric_count>
    verify_cycles += cycle() - t0;
     4e8:	406585b3          	sub	a1,a1,t1
     4ec:	00a585b3          	add	a1,a1,a0
     4f0:	80b1a823          	sw	a1,-2032(gp) # 80000010 <verify_cycles>
    metric_add(METRIC_ADD, len, ch, 1U, total, h, errors, chosen);
     4f4:	800009b7          	lui	s3,0x80000
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     4f8:	03f00793          	li	a5,63
     4fc:	01812f03          	lw	t5,24(sp)
     500:	01c12e83          	lw	t4,28(sp)
     504:	02012303          	lw	t1,32(sp)
     508:	02412083          	lw	ra,36(sp)
     50c:	02812383          	lw	t2,40(sp)
     510:	02c12283          	lw	t0,44(sp)
     514:	03012f83          	lw	t6,48(sp)
     518:	01898993          	addi	s3,s3,24 # 80000018 <metrics>
     51c:	06d7ee63          	bltu	a5,a3,598 <main+0x3d8>
    m->kind = kind;
     520:	00669513          	slli	a0,a3,0x6
     524:	00a987b3          	add	a5,s3,a0
    const uint32_t total = cycle() - t0;
     528:	412888b3          	sub	a7,a7,s2
    m->kind = kind;
     52c:	00400913          	li	s2,4
     530:	0127ae23          	sw	s2,28(a5)
    m->len = len;
     534:	04100913          	li	s2,65
     538:	0327a223          	sw	s2,36(a5)
    m->ch = ch;
     53c:	01000913          	li	s2,16
     540:	0327a423          	sw	s2,40(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     544:	01ee8833          	add	a6,t4,t5
    m->stride = stride;
     548:	00100913          	li	s2,1
    m->errors = errors;
     54c:	02e7ae23          	sw	a4,60(a5)
    m->index = metric_count;
     550:	02d7a023          	sw	a3,32(a5)
    m->stride = stride;
     554:	0327a623          	sw	s2,44(a5)
    m->total = total;
     558:	0317a823          	sw	a7,48(a5)
    m->hash = hash;
     55c:	02c7ac23          	sw	a2,56(a5)
    m->p = chosen;
     560:	01e7a023          	sw	t5,0(a5)
     564:	01d7a223          	sw	t4,4(a5)
     568:	0067a423          	sw	t1,8(a5)
     56c:	0017a623          	sw	ra,12(a5)
     570:	0077a823          	sw	t2,16(a5)
     574:	0057aa23          	sw	t0,20(a5)
     578:	01f7ac23          	sw	t6,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     57c:	006807b3          	add	a5,a6,t1
    m->other = total > accounted ? total - accounted : 0U;
     580:	00000713          	li	a4,0
     584:	0f17e263          	bltu	a5,a7,668 <main+0x4a8>
     588:	00a98533          	add	a0,s3,a0
    ++metric_count;
     58c:	00168693          	addi	a3,a3,1
    m->other = total > accounted ? total - accounted : 0U;
     590:	02e52a23          	sw	a4,52(a0)
    ++metric_count;
     594:	80d1aa23          	sw	a3,-2028(gp) # 80000014 <metric_count>
    fill_i8(buf0.bytes, 65U * 16U, &cnn4_state);
    fill_i8(buf1.bytes, 65U * 16U, &cnn4_state);
    run_residual(regs, &buf0, &buf1, &buf_skip, 65U, 16U);
    const metric_t *cnn4 = &metrics[0];
    LOG("AFIB_CNN4_ADD4,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     598:	03c9ae03          	lw	t3,60(s3)
     59c:	0389a303          	lw	t1,56(s3)
     5a0:	0149a503          	lw	a0,20(s3)
     5a4:	0109a883          	lw	a7,16(s3)
     5a8:	0349a803          	lw	a6,52(s3)
     5ac:	0089a783          	lw	a5,8(s3)
     5b0:	0049a703          	lw	a4,4(s3)
     5b4:	0009a683          	lw	a3,0(s3)
     5b8:	0309a603          	lw	a2,48(s3)
     5bc:	00b12623          	sw	a1,12(sp)
     5c0:	000015b7          	lui	a1,0x1
     5c4:	01c12423          	sw	t3,8(sp)
     5c8:	00612223          	sw	t1,4(sp)
     5cc:	00a12023          	sw	a0,0(sp)
     5d0:	61058593          	addi	a1,a1,1552 # 1610 <__fini_array_end>
     5d4:	fff50537          	lui	a0,0xfff50
     5d8:	771000ef          	jal	1548 <neorv32_uart_printf>
        cnn4->total, cnn4->p.setup, cnn4->p.move_in, cnn4->p.move_out_wait,
        cnn4->other, cnn4->p.mmio_r, cnn4->p.mmio_w, cnn4->hash, cnn4->errors, verify_cycles);
    LOG("AFIB_CNN4_EXTRA,%u,%u\n", cnn4->p.core, cnn4->p.polls);
     5dc:	0189a683          	lw	a3,24(s3)
     5e0:	00c9a603          	lw	a2,12(s3)
     5e4:	000015b7          	lui	a1,0x1
     5e8:	64058593          	addi	a1,a1,1600 # 1640 <__fini_array_end+0x30>
     5ec:	fff50537          	lui	a0,0xfff50
     5f0:	759000ef          	jal	1548 <neorv32_uart_printf>
    LOG("AFIB_MMIO_SW,%u,%u,%u,%u\n", total_mmio_r, total_mmio_w, verify_mmio_r, verify_mmio_w);
     5f4:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_mmio_w>
     5f8:	80c1a703          	lw	a4,-2036(gp) # 8000000c <verify_mmio_r>
     5fc:	0004a683          	lw	a3,0(s1)
     600:	00442603          	lw	a2,4(s0)
     604:	000015b7          	lui	a1,0x1
     608:	65858593          	addi	a1,a1,1624 # 1658 <__fini_array_end+0x48>
     60c:	fff50537          	lui	a0,0xfff50
     610:	739000ef          	jal	1548 <neorv32_uart_printf>
    LOG("END_AFIB_CNN4\n");
     614:	000015b7          	lui	a1,0x1
     618:	fff50537          	lui	a0,0xfff50
     61c:	67458593          	addi	a1,a1,1652 # 1674 <__fini_array_end+0x64>
     620:	729000ef          	jal	1548 <neorv32_uart_printf>
    return cnn4->errors != 0U;
     624:	03c9a503          	lw	a0,60(s3)
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
     628:	06c12083          	lw	ra,108(sp)
     62c:	06812403          	lw	s0,104(sp)
     630:	06412483          	lw	s1,100(sp)
     634:	06012903          	lw	s2,96(sp)
     638:	05c12983          	lw	s3,92(sp)
     63c:	05812a03          	lw	s4,88(sp)
     640:	05412a83          	lw	s5,84(sp)
     644:	00a03533          	snez	a0,a0
     648:	07010113          	addi	sp,sp,112
     64c:	00008067          	ret
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     650:	00930023          	sb	s1,0(t1)
    for (uint32_t i = 0; i < count; ++i) {
     654:	00188893          	addi	a7,a7,1
     658:	001f0f13          	addi	t5,t5,1
     65c:	00130313          	addi	t1,t1,1
     660:	c7d89ee3          	bne	a7,t4,2dc <main+0x11c>
     664:	cfdff06f          	j	360 <main+0x1a0>
    m->other = total > accounted ? total - accounted : 0U;
     668:	40f88733          	sub	a4,a7,a5
     66c:	f1dff06f          	j	588 <main+0x3c8>

00000670 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     670:	000017b7          	lui	a5,0x1
     674:	68478793          	addi	a5,a5,1668 # 1684 <__fini_array_end+0x74>
     678:	0047a683          	lw	a3,4(a5)
     67c:	0087a703          	lw	a4,8(a5)
     680:	0007a803          	lw	a6,0(a5)
     684:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     688:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     68c:	00d12823          	sw	a3,16(sp)
     690:	00e12a23          	sw	a4,20(sp)
     694:	00f12c23          	sw	a5,24(sp)
     698:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     69c:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     6a0:	ffe60693          	addi	a3,a2,-2
     6a4:	00e00793          	li	a5,14
    tmp[i] = 0;
     6a8:	02012023          	sw	zero,32(sp)
     6ac:	02012223          	sw	zero,36(sp)
     6b0:	02012423          	sw	zero,40(sp)
     6b4:	02012623          	sw	zero,44(sp)
     6b8:	02012823          	sw	zero,48(sp)
     6bc:	02012a23          	sw	zero,52(sp)
     6c0:	02012c23          	sw	zero,56(sp)
     6c4:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
     6c8:	03f10713          	addi	a4,sp,63
     6cc:	04d7e463          	bltu	a5,a3,714 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     6d0:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     6d4:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     6d8:	00058693          	mv	a3,a1
     6dc:	04078793          	addi	a5,a5,64
     6e0:	002787b3          	add	a5,a5,sp
     6e4:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
     6e8:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     6ec:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     6f0:	fec6f0e3          	bgeu	a3,a2,6d0 <neorv32_aux_itoa+0x60>
     6f4:	01c10793          	addi	a5,sp,28
     6f8:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     6fc:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     700:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     704:	00070663          	beqz	a4,710 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
     708:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
     70c:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     710:	fef696e3          	bne	a3,a5,6fc <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
     714:	00050023          	sb	zero,0(a0)
}
     718:	04010113          	addi	sp,sp,64
     71c:	00008067          	ret

00000720 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     720:	34011073          	csrw	mscratch,sp
     724:	f8010113          	addi	sp,sp,-128
     728:	00112223          	sw	ra,4(sp)
     72c:	340110f3          	csrrw	ra,mscratch,sp
     730:	00112423          	sw	ra,8(sp)
     734:	00312623          	sw	gp,12(sp)
     738:	00412823          	sw	tp,16(sp)
     73c:	00512a23          	sw	t0,20(sp)
     740:	00612c23          	sw	t1,24(sp)
     744:	00712e23          	sw	t2,28(sp)
     748:	02812023          	sw	s0,32(sp)
     74c:	02912223          	sw	s1,36(sp)
     750:	02a12423          	sw	a0,40(sp)
     754:	02b12623          	sw	a1,44(sp)
     758:	02c12823          	sw	a2,48(sp)
     75c:	02d12a23          	sw	a3,52(sp)
     760:	02e12c23          	sw	a4,56(sp)
     764:	02f12e23          	sw	a5,60(sp)
     768:	05012023          	sw	a6,64(sp)
     76c:	05112223          	sw	a7,68(sp)
     770:	05212423          	sw	s2,72(sp)
     774:	05312623          	sw	s3,76(sp)
     778:	05412823          	sw	s4,80(sp)
     77c:	05512a23          	sw	s5,84(sp)
     780:	05612c23          	sw	s6,88(sp)
     784:	05712e23          	sw	s7,92(sp)
     788:	07812023          	sw	s8,96(sp)
     78c:	07912223          	sw	s9,100(sp)
     790:	07a12423          	sw	s10,104(sp)
     794:	07b12623          	sw	s11,108(sp)
     798:	07c12823          	sw	t3,112(sp)
     79c:	07d12a23          	sw	t4,116(sp)
     7a0:	07e12c23          	sw	t5,120(sp)
     7a4:	07f12e23          	sw	t6,124(sp)
     7a8:	34202573          	csrr	a0,mcause
     7ac:	01855593          	srli	a1,a0,0x18
     7b0:	01f57613          	andi	a2,a0,31
     7b4:	00261613          	slli	a2,a2,0x2
     7b8:	00b60633          	add	a2,a2,a1
     7bc:	80005517          	auipc	a0,0x80005
     7c0:	88850513          	addi	a0,a0,-1912 # 80005044 <__neorv32_rte_vector_lut>
     7c4:	00a60633          	add	a2,a2,a0
     7c8:	00062603          	lw	a2,0(a2)
     7cc:	000600e7          	jalr	a2
     7d0:	34202573          	csrr	a0,mcause
     7d4:	00054c63          	bltz	a0,7ec <__neorv32_rte_core+0xcc>
     7d8:	00100593          	li	a1,1
     7dc:	00b50863          	beq	a0,a1,7ec <__neorv32_rte_core+0xcc>
     7e0:	341025f3          	csrr	a1,mepc
     7e4:	00458513          	addi	a0,a1,4
     7e8:	34151073          	csrw	mepc,a0
     7ec:	00412083          	lw	ra,4(sp)
     7f0:	00c12183          	lw	gp,12(sp)
     7f4:	01012203          	lw	tp,16(sp)
     7f8:	01412283          	lw	t0,20(sp)
     7fc:	01812303          	lw	t1,24(sp)
     800:	01c12383          	lw	t2,28(sp)
     804:	02012403          	lw	s0,32(sp)
     808:	02412483          	lw	s1,36(sp)
     80c:	02812503          	lw	a0,40(sp)
     810:	02c12583          	lw	a1,44(sp)
     814:	03012603          	lw	a2,48(sp)
     818:	03412683          	lw	a3,52(sp)
     81c:	03812703          	lw	a4,56(sp)
     820:	03c12783          	lw	a5,60(sp)
     824:	04012803          	lw	a6,64(sp)
     828:	04412883          	lw	a7,68(sp)
     82c:	04812903          	lw	s2,72(sp)
     830:	04c12983          	lw	s3,76(sp)
     834:	05012a03          	lw	s4,80(sp)
     838:	05412a83          	lw	s5,84(sp)
     83c:	05812b03          	lw	s6,88(sp)
     840:	05c12b83          	lw	s7,92(sp)
     844:	06012c03          	lw	s8,96(sp)
     848:	06412c83          	lw	s9,100(sp)
     84c:	06812d03          	lw	s10,104(sp)
     850:	06c12d83          	lw	s11,108(sp)
     854:	07012e03          	lw	t3,112(sp)
     858:	07412e83          	lw	t4,116(sp)
     85c:	07812f03          	lw	t5,120(sp)
     860:	07c12f83          	lw	t6,124(sp)
     864:	00812103          	lw	sp,8(sp)
     868:	30200073          	mret

0000086c <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
     86c:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     870:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
     874:	02112e23          	sw	ra,60(sp)
     878:	02912a23          	sw	s1,52(sp)
     87c:	03212823          	sw	s2,48(sp)
     880:	03312623          	sw	s3,44(sp)
     884:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     888:	009000ef          	jal	1090 <neorv32_uart_available>
     88c:	0c051463          	bnez	a0,954 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
     890:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
     894:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     898:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
     89c:	08078e63          	beqz	a5,938 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8a0:	7f0000ef          	jal	1090 <neorv32_uart_available>
     8a4:	0c051263          	bnez	a0,968 <__neorv32_rte_panic+0xfc>
     8a8:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
     8ac:	00b7d713          	srli	a4,a5,0xb
     8b0:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8b4:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
     8b8:	04070263          	beqz	a4,8fc <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8bc:	7d4000ef          	jal	1090 <neorv32_uart_available>
     8c0:	0a051e63          	bnez	a0,97c <__neorv32_rte_panic+0x110>
     8c4:	34202973          	csrr	s2,mcause
  switch (cause) {
     8c8:	00b00793          	li	a5,11
     8cc:	0527fa63          	bgeu	a5,s2,920 <__neorv32_rte_panic+0xb4>
     8d0:	800007b7          	lui	a5,0x80000
     8d4:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
     8d8:	00f907b3          	add	a5,s2,a5
     8dc:	01c00713          	li	a4,28
     8e0:	0af76863          	bltu	a4,a5,990 <__neorv32_rte_panic+0x124>
     8e4:	00002737          	lui	a4,0x2
     8e8:	00279793          	slli	a5,a5,0x2
     8ec:	9bc70713          	addi	a4,a4,-1604 # 19bc <__fini_array_end+0x3ac>
     8f0:	00e787b3          	add	a5,a5,a4
     8f4:	0007a783          	lw	a5,0(a5)
     8f8:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8fc:	794000ef          	jal	1090 <neorv32_uart_available>
     900:	fc0502e3          	beqz	a0,8c4 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
     904:	000015b7          	lui	a1,0x1
     908:	6c858593          	addi	a1,a1,1736 # 16c8 <__fini_array_end+0xb8>
     90c:	fff50537          	lui	a0,0xfff50
     910:	069000ef          	jal	1178 <neorv32_uart_puts>
     914:	34202973          	csrr	s2,mcause
  switch (cause) {
     918:	00b00793          	li	a5,11
     91c:	fb27eae3          	bltu	a5,s2,8d0 <__neorv32_rte_panic+0x64>
     920:	00002737          	lui	a4,0x2
     924:	00291793          	slli	a5,s2,0x2
     928:	a3070713          	addi	a4,a4,-1488 # 1a30 <__fini_array_end+0x420>
     92c:	00e787b3          	add	a5,a5,a4
     930:	0007a783          	lw	a5,0(a5)
     934:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     938:	758000ef          	jal	1090 <neorv32_uart_available>
     93c:	f60506e3          	beqz	a0,8a8 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
     940:	000015b7          	lui	a1,0x1
     944:	6bc58593          	addi	a1,a1,1724 # 16bc <__fini_array_end+0xac>
     948:	fff50537          	lui	a0,0xfff50
     94c:	02d000ef          	jal	1178 <neorv32_uart_puts>
}
     950:	f59ff06f          	j	8a8 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
     954:	000015b7          	lui	a1,0x1
     958:	69858593          	addi	a1,a1,1688 # 1698 <__fini_array_end+0x88>
     95c:	fff50537          	lui	a0,0xfff50
     960:	019000ef          	jal	1178 <neorv32_uart_puts>
}
     964:	f2dff06f          	j	890 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
     968:	000015b7          	lui	a1,0x1
     96c:	6b458593          	addi	a1,a1,1716 # 16b4 <__fini_array_end+0xa4>
     970:	fff50537          	lui	a0,0xfff50
     974:	005000ef          	jal	1178 <neorv32_uart_puts>
}
     978:	f31ff06f          	j	8a8 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
     97c:	000015b7          	lui	a1,0x1
     980:	6c458593          	addi	a1,a1,1732 # 16c4 <__fini_array_end+0xb4>
     984:	fff50537          	lui	a0,0xfff50
     988:	7f0000ef          	jal	1178 <neorv32_uart_puts>
}
     98c:	f39ff06f          	j	8c4 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     990:	fff50537          	lui	a0,0xfff50
     994:	6fc000ef          	jal	1090 <neorv32_uart_available>
     998:	64051863          	bnez	a0,fe8 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
     99c:	000024b7          	lui	s1,0x2
     9a0:	9a848493          	addi	s1,s1,-1624 # 19a8 <__fini_array_end+0x398>
     9a4:	0004a583          	lw	a1,0(s1)
     9a8:	0044a603          	lw	a2,4(s1)
     9ac:	0084a683          	lw	a3,8(s1)
     9b0:	00c4a703          	lw	a4,12(s1)
     9b4:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9b8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     9bc:	00b12623          	sw	a1,12(sp)
     9c0:	00c12823          	sw	a2,16(sp)
     9c4:	00d12a23          	sw	a3,20(sp)
     9c8:	00e12c23          	sw	a4,24(sp)
     9cc:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9d0:	6c0000ef          	jal	1090 <neorv32_uart_available>
     9d4:	50051c63          	bnez	a0,eec <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     9d8:	00100993          	li	s3,1
     9dc:	0480006f          	j	a24 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9e0:	fff50537          	lui	a0,0xfff50
     9e4:	000024b7          	lui	s1,0x2
     9e8:	6a8000ef          	jal	1090 <neorv32_uart_available>
     9ec:	9a848493          	addi	s1,s1,-1624 # 19a8 <__fini_array_end+0x398>
     9f0:	fe0504e3          	beqz	a0,9d8 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
     9f4:	000015b7          	lui	a1,0x1
     9f8:	6fc58593          	addi	a1,a1,1788 # 16fc <__fini_array_end+0xec>
     9fc:	fff50537          	lui	a0,0xfff50
     a00:	778000ef          	jal	1178 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     a04:	00100993          	li	s3,1
     a08:	01c0006f          	j	a24 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a0c:	fff50537          	lui	a0,0xfff50
     a10:	680000ef          	jal	1090 <neorv32_uart_available>
     a14:	5e051463          	bnez	a0,ffc <__neorv32_rte_panic_halt+0x4a8>
     a18:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
     a1c:	00000993          	li	s3,0
     a20:	9a848493          	addi	s1,s1,-1624 # 19a8 <__fini_array_end+0x398>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a24:	fff50537          	lui	a0,0xfff50
     a28:	668000ef          	jal	1090 <neorv32_uart_available>
     a2c:	58051063          	bnez	a0,fac <__neorv32_rte_panic_halt+0x458>
     a30:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
     a34:	0004a583          	lw	a1,0(s1)
     a38:	0044a603          	lw	a2,4(s1)
     a3c:	0084a683          	lw	a3,8(s1)
     a40:	00c4a703          	lw	a4,12(s1)
     a44:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a48:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     a4c:	00b12623          	sw	a1,12(sp)
     a50:	00c12823          	sw	a2,16(sp)
     a54:	00d12a23          	sw	a3,20(sp)
     a58:	00e12c23          	sw	a4,24(sp)
     a5c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a60:	630000ef          	jal	1090 <neorv32_uart_available>
     a64:	4e051863          	bnez	a0,f54 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a68:	fff50537          	lui	a0,0xfff50
     a6c:	624000ef          	jal	1090 <neorv32_uart_available>
     a70:	4c051863          	bnez	a0,f40 <__neorv32_rte_panic_halt+0x3ec>
     a74:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
     a78:	0004a583          	lw	a1,0(s1)
     a7c:	0044a603          	lw	a2,4(s1)
     a80:	0084a683          	lw	a3,8(s1)
     a84:	00c4a703          	lw	a4,12(s1)
     a88:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a8c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     a90:	00b12623          	sw	a1,12(sp)
     a94:	00c12823          	sw	a2,16(sp)
     a98:	00d12a23          	sw	a3,20(sp)
     a9c:	00e12c23          	sw	a4,24(sp)
     aa0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     aa4:	5ec000ef          	jal	1090 <neorv32_uart_available>
     aa8:	02051a63          	bnez	a0,adc <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
     aac:	08094063          	bltz	s2,b2c <__neorv32_rte_panic+0x2c0>
  if (fatal) {
     ab0:	08099c63          	bnez	s3,b48 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ab4:	fff50537          	lui	a0,0xfff50
     ab8:	5d8000ef          	jal	1090 <neorv32_uart_available>
     abc:	0a051663          	bnez	a0,b68 <__neorv32_rte_panic_halt+0x14>
}
     ac0:	03c12083          	lw	ra,60(sp)
     ac4:	03412483          	lw	s1,52(sp)
     ac8:	03012903          	lw	s2,48(sp)
     acc:	02c12983          	lw	s3,44(sp)
     ad0:	02812a03          	lw	s4,40(sp)
     ad4:	04010113          	addi	sp,sp,64
     ad8:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
     adc:	03000593          	li	a1,48
     ae0:	fff50537          	lui	a0,0xfff50
     ae4:	02812c23          	sw	s0,56(sp)
     ae8:	67c000ef          	jal	1164 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     aec:	07800593          	li	a1,120
     af0:	fff50537          	lui	a0,0xfff50
     af4:	670000ef          	jal	1164 <neorv32_uart_putc>
     af8:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
     afc:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     b00:	008a57b3          	srl	a5,s4,s0
     b04:	00f7f793          	andi	a5,a5,15
     b08:	02078793          	addi	a5,a5,32
     b0c:	002787b3          	add	a5,a5,sp
     b10:	fec7c583          	lbu	a1,-20(a5)
     b14:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     b18:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     b1c:	648000ef          	jal	1164 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     b20:	fe9410e3          	bne	s0,s1,b00 <__neorv32_rte_panic+0x294>
     b24:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
     b28:	f80954e3          	bgez	s2,ab0 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b2c:	fff50537          	lui	a0,0xfff50
     b30:	560000ef          	jal	1090 <neorv32_uart_available>
     b34:	4a051063          	bnez	a0,fd4 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
     b38:	00100793          	li	a5,1
     b3c:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     b40:	3047b073          	csrc	mie,a5
  if (fatal) {
     b44:	f60988e3          	beqz	s3,ab4 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b48:	fff50537          	lui	a0,0xfff50
     b4c:	544000ef          	jal	1090 <neorv32_uart_available>
     b50:	46051863          	bnez	a0,fc0 <__neorv32_rte_panic_halt+0x46c>

00000b54 <__neorv32_rte_panic_halt>:
    asm volatile (
     b54:	10500073          	wfi
     b58:	ffdff06f          	j	b54 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b5c:	fff50537          	lui	a0,0xfff50
     b60:	530000ef          	jal	1090 <neorv32_uart_available>
     b64:	f4050ee3          	beqz	a0,ac0 <__neorv32_rte_panic+0x254>
}
     b68:	03c12083          	lw	ra,60(sp)
     b6c:	03412483          	lw	s1,52(sp)
     b70:	03012903          	lw	s2,48(sp)
     b74:	02c12983          	lw	s3,44(sp)
     b78:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
     b7c:	000025b7          	lui	a1,0x2
     b80:	98c58593          	addi	a1,a1,-1652 # 198c <__fini_array_end+0x37c>
     b84:	fff50537          	lui	a0,0xfff50
}
     b88:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
     b8c:	5ec0006f          	j	1178 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b90:	fff50537          	lui	a0,0xfff50
     b94:	4fc000ef          	jal	1090 <neorv32_uart_available>
     b98:	46051c63          	bnez	a0,1010 <__neorv32_rte_panic_halt+0x4bc>
     b9c:	000024b7          	lui	s1,0x2
     ba0:	9a848493          	addi	s1,s1,-1624 # 19a8 <__fini_array_end+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     ba4:	00100993          	li	s3,1
     ba8:	e7dff06f          	j	a24 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     bac:	fff50537          	lui	a0,0xfff50
     bb0:	4e0000ef          	jal	1090 <neorv32_uart_available>
     bb4:	e60502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     bb8:	000015b7          	lui	a1,0x1
     bbc:	76058593          	addi	a1,a1,1888 # 1760 <__fini_array_end+0x150>
     bc0:	fff50537          	lui	a0,0xfff50
     bc4:	5b4000ef          	jal	1178 <neorv32_uart_puts>
}
     bc8:	e51ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     bcc:	fff50537          	lui	a0,0xfff50
     bd0:	4c0000ef          	jal	1090 <neorv32_uart_available>
     bd4:	e40502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     bd8:	000015b7          	lui	a1,0x1
     bdc:	77c58593          	addi	a1,a1,1916 # 177c <__fini_array_end+0x16c>
     be0:	fff50537          	lui	a0,0xfff50
     be4:	594000ef          	jal	1178 <neorv32_uart_puts>
}
     be8:	e31ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     bec:	fff50537          	lui	a0,0xfff50
     bf0:	4a0000ef          	jal	1090 <neorv32_uart_available>
     bf4:	e20502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     bf8:	000015b7          	lui	a1,0x1
     bfc:	79058593          	addi	a1,a1,1936 # 1790 <__fini_array_end+0x180>
     c00:	fff50537          	lui	a0,0xfff50
     c04:	574000ef          	jal	1178 <neorv32_uart_puts>
}
     c08:	e11ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c0c:	fff50537          	lui	a0,0xfff50
     c10:	480000ef          	jal	1090 <neorv32_uart_available>
     c14:	e00502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c18:	000015b7          	lui	a1,0x1
     c1c:	7b058593          	addi	a1,a1,1968 # 17b0 <__fini_array_end+0x1a0>
     c20:	fff50537          	lui	a0,0xfff50
     c24:	554000ef          	jal	1178 <neorv32_uart_puts>
}
     c28:	df1ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c2c:	fff50537          	lui	a0,0xfff50
     c30:	460000ef          	jal	1090 <neorv32_uart_available>
     c34:	de0502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c38:	000015b7          	lui	a1,0x1
     c3c:	73458593          	addi	a1,a1,1844 # 1734 <__fini_array_end+0x124>
     c40:	fff50537          	lui	a0,0xfff50
     c44:	534000ef          	jal	1178 <neorv32_uart_puts>
}
     c48:	dd1ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c4c:	fff50537          	lui	a0,0xfff50
     c50:	440000ef          	jal	1090 <neorv32_uart_available>
     c54:	dc0502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c58:	000015b7          	lui	a1,0x1
     c5c:	74c58593          	addi	a1,a1,1868 # 174c <__fini_array_end+0x13c>
     c60:	fff50537          	lui	a0,0xfff50
     c64:	514000ef          	jal	1178 <neorv32_uart_puts>
}
     c68:	db1ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c6c:	fff50537          	lui	a0,0xfff50
     c70:	420000ef          	jal	1090 <neorv32_uart_available>
     c74:	da0502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c78:	000015b7          	lui	a1,0x1
     c7c:	71c58593          	addi	a1,a1,1820 # 171c <__fini_array_end+0x10c>
     c80:	fff50537          	lui	a0,0xfff50
     c84:	4f4000ef          	jal	1178 <neorv32_uart_puts>
}
     c88:	d91ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c8c:	fff50537          	lui	a0,0xfff50
     c90:	400000ef          	jal	1090 <neorv32_uart_available>
     c94:	d80502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c98:	000015b7          	lui	a1,0x1
     c9c:	7fc58593          	addi	a1,a1,2044 # 17fc <__fini_array_end+0x1ec>
     ca0:	fff50537          	lui	a0,0xfff50
     ca4:	4d4000ef          	jal	1178 <neorv32_uart_puts>
}
     ca8:	d71ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     cac:	fff50537          	lui	a0,0xfff50
     cb0:	3e0000ef          	jal	1090 <neorv32_uart_available>
     cb4:	d60502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     cb8:	000015b7          	lui	a1,0x1
     cbc:	7e858593          	addi	a1,a1,2024 # 17e8 <__fini_array_end+0x1d8>
     cc0:	fff50537          	lui	a0,0xfff50
     cc4:	4b4000ef          	jal	1178 <neorv32_uart_puts>
}
     cc8:	d51ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ccc:	fff50537          	lui	a0,0xfff50
     cd0:	3c0000ef          	jal	1090 <neorv32_uart_available>
     cd4:	d40502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     cd8:	000025b7          	lui	a1,0x2
     cdc:	91058593          	addi	a1,a1,-1776 # 1910 <__fini_array_end+0x300>
     ce0:	fff50537          	lui	a0,0xfff50
     ce4:	494000ef          	jal	1178 <neorv32_uart_puts>
}
     ce8:	d31ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     cec:	fff50537          	lui	a0,0xfff50
     cf0:	3a0000ef          	jal	1090 <neorv32_uart_available>
     cf4:	d20502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     cf8:	000025b7          	lui	a1,0x2
     cfc:	83858593          	addi	a1,a1,-1992 # 1838 <__fini_array_end+0x228>
     d00:	fff50537          	lui	a0,0xfff50
     d04:	474000ef          	jal	1178 <neorv32_uart_puts>
}
     d08:	d11ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d0c:	fff50537          	lui	a0,0xfff50
     d10:	380000ef          	jal	1090 <neorv32_uart_available>
     d14:	d00502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d18:	000025b7          	lui	a1,0x2
     d1c:	90058593          	addi	a1,a1,-1792 # 1900 <__fini_array_end+0x2f0>
     d20:	fff50537          	lui	a0,0xfff50
     d24:	454000ef          	jal	1178 <neorv32_uart_puts>
}
     d28:	cf1ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d2c:	fff50537          	lui	a0,0xfff50
     d30:	360000ef          	jal	1090 <neorv32_uart_available>
     d34:	ce0502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d38:	000025b7          	lui	a1,0x2
     d3c:	82858593          	addi	a1,a1,-2008 # 1828 <__fini_array_end+0x218>
     d40:	fff50537          	lui	a0,0xfff50
     d44:	434000ef          	jal	1178 <neorv32_uart_puts>
}
     d48:	cd1ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d4c:	fff50537          	lui	a0,0xfff50
     d50:	340000ef          	jal	1090 <neorv32_uart_available>
     d54:	cc0502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d58:	000025b7          	lui	a1,0x2
     d5c:	81458593          	addi	a1,a1,-2028 # 1814 <__fini_array_end+0x204>
     d60:	fff50537          	lui	a0,0xfff50
     d64:	414000ef          	jal	1178 <neorv32_uart_puts>
}
     d68:	cb1ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d6c:	fff50537          	lui	a0,0xfff50
     d70:	320000ef          	jal	1090 <neorv32_uart_available>
     d74:	ca0502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d78:	000025b7          	lui	a1,0x2
     d7c:	8ec58593          	addi	a1,a1,-1812 # 18ec <__fini_array_end+0x2dc>
     d80:	fff50537          	lui	a0,0xfff50
     d84:	3f4000ef          	jal	1178 <neorv32_uart_puts>
}
     d88:	c91ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d8c:	fff50537          	lui	a0,0xfff50
     d90:	300000ef          	jal	1090 <neorv32_uart_available>
     d94:	c80502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d98:	000025b7          	lui	a1,0x2
     d9c:	8dc58593          	addi	a1,a1,-1828 # 18dc <__fini_array_end+0x2cc>
     da0:	fff50537          	lui	a0,0xfff50
     da4:	3d4000ef          	jal	1178 <neorv32_uart_puts>
}
     da8:	c71ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     dac:	fff50537          	lui	a0,0xfff50
     db0:	2e0000ef          	jal	1090 <neorv32_uart_available>
     db4:	c60502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     db8:	000025b7          	lui	a1,0x2
     dbc:	8cc58593          	addi	a1,a1,-1844 # 18cc <__fini_array_end+0x2bc>
     dc0:	fff50537          	lui	a0,0xfff50
     dc4:	3b4000ef          	jal	1178 <neorv32_uart_puts>
}
     dc8:	c51ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     dcc:	fff50537          	lui	a0,0xfff50
     dd0:	2c0000ef          	jal	1090 <neorv32_uart_available>
     dd4:	c40502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     dd8:	000025b7          	lui	a1,0x2
     ddc:	8bc58593          	addi	a1,a1,-1860 # 18bc <__fini_array_end+0x2ac>
     de0:	fff50537          	lui	a0,0xfff50
     de4:	394000ef          	jal	1178 <neorv32_uart_puts>
}
     de8:	c31ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     dec:	fff50537          	lui	a0,0xfff50
     df0:	2a0000ef          	jal	1090 <neorv32_uart_available>
     df4:	c20502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     df8:	000025b7          	lui	a1,0x2
     dfc:	8ac58593          	addi	a1,a1,-1876 # 18ac <__fini_array_end+0x29c>
     e00:	fff50537          	lui	a0,0xfff50
     e04:	374000ef          	jal	1178 <neorv32_uart_puts>
}
     e08:	c11ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e0c:	fff50537          	lui	a0,0xfff50
     e10:	280000ef          	jal	1090 <neorv32_uart_available>
     e14:	c00502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e18:	000025b7          	lui	a1,0x2
     e1c:	89c58593          	addi	a1,a1,-1892 # 189c <__fini_array_end+0x28c>
     e20:	fff50537          	lui	a0,0xfff50
     e24:	354000ef          	jal	1178 <neorv32_uart_puts>
}
     e28:	bf1ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e2c:	fff50537          	lui	a0,0xfff50
     e30:	260000ef          	jal	1090 <neorv32_uart_available>
     e34:	be0502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e38:	000025b7          	lui	a1,0x2
     e3c:	88c58593          	addi	a1,a1,-1908 # 188c <__fini_array_end+0x27c>
     e40:	fff50537          	lui	a0,0xfff50
     e44:	334000ef          	jal	1178 <neorv32_uart_puts>
}
     e48:	bd1ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e4c:	fff50537          	lui	a0,0xfff50
     e50:	240000ef          	jal	1090 <neorv32_uart_available>
     e54:	bc0502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e58:	000025b7          	lui	a1,0x2
     e5c:	87c58593          	addi	a1,a1,-1924 # 187c <__fini_array_end+0x26c>
     e60:	fff50537          	lui	a0,0xfff50
     e64:	314000ef          	jal	1178 <neorv32_uart_puts>
}
     e68:	bb1ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e6c:	fff50537          	lui	a0,0xfff50
     e70:	220000ef          	jal	1090 <neorv32_uart_available>
     e74:	ba0502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e78:	000025b7          	lui	a1,0x2
     e7c:	86858593          	addi	a1,a1,-1944 # 1868 <__fini_array_end+0x258>
     e80:	fff50537          	lui	a0,0xfff50
     e84:	2f4000ef          	jal	1178 <neorv32_uart_puts>
}
     e88:	b91ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e8c:	fff50537          	lui	a0,0xfff50
     e90:	200000ef          	jal	1090 <neorv32_uart_available>
     e94:	b80502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e98:	000025b7          	lui	a1,0x2
     e9c:	85858593          	addi	a1,a1,-1960 # 1858 <__fini_array_end+0x248>
     ea0:	fff50537          	lui	a0,0xfff50
     ea4:	2d4000ef          	jal	1178 <neorv32_uart_puts>
}
     ea8:	b71ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     eac:	fff50537          	lui	a0,0xfff50
     eb0:	1e0000ef          	jal	1090 <neorv32_uart_available>
     eb4:	b60502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     eb8:	000025b7          	lui	a1,0x2
     ebc:	84858593          	addi	a1,a1,-1976 # 1848 <__fini_array_end+0x238>
     ec0:	fff50537          	lui	a0,0xfff50
     ec4:	2b4000ef          	jal	1178 <neorv32_uart_puts>
}
     ec8:	b51ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ecc:	fff50537          	lui	a0,0xfff50
     ed0:	1c0000ef          	jal	1090 <neorv32_uart_available>
     ed4:	b40502e3          	beqz	a0,a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     ed8:	000015b7          	lui	a1,0x1
     edc:	7d058593          	addi	a1,a1,2000 # 17d0 <__fini_array_end+0x1c0>
     ee0:	fff50537          	lui	a0,0xfff50
     ee4:	294000ef          	jal	1178 <neorv32_uart_puts>
}
     ee8:	b31ff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
     eec:	03000593          	li	a1,48
     ef0:	fff50537          	lui	a0,0xfff50
     ef4:	02812c23          	sw	s0,56(sp)
     ef8:	26c000ef          	jal	1164 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     efc:	07800593          	li	a1,120
     f00:	fff50537          	lui	a0,0xfff50
     f04:	260000ef          	jal	1164 <neorv32_uart_putc>
     f08:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
     f0c:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     f10:	008957b3          	srl	a5,s2,s0
     f14:	00f7f793          	andi	a5,a5,15
     f18:	02078793          	addi	a5,a5,32
     f1c:	002787b3          	add	a5,a5,sp
     f20:	fec7c583          	lbu	a1,-20(a5)
     f24:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     f28:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     f2c:	238000ef          	jal	1164 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     f30:	ff3410e3          	bne	s0,s3,f10 <__neorv32_rte_panic_halt+0x3bc>
     f34:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     f38:	00100993          	li	s3,1
     f3c:	ae9ff06f          	j	a24 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
     f40:	000025b7          	lui	a1,0x2
     f44:	93c58593          	addi	a1,a1,-1732 # 193c <__fini_array_end+0x32c>
     f48:	fff50537          	lui	a0,0xfff50
     f4c:	22c000ef          	jal	1178 <neorv32_uart_puts>
}
     f50:	b25ff06f          	j	a74 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
     f54:	03000593          	li	a1,48
     f58:	fff50537          	lui	a0,0xfff50
     f5c:	02812c23          	sw	s0,56(sp)
     f60:	03512223          	sw	s5,36(sp)
     f64:	200000ef          	jal	1164 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     f68:	07800593          	li	a1,120
     f6c:	fff50537          	lui	a0,0xfff50
     f70:	1f4000ef          	jal	1164 <neorv32_uart_putc>
     f74:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
     f78:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     f7c:	008a57b3          	srl	a5,s4,s0
     f80:	00f7f793          	andi	a5,a5,15
     f84:	02078793          	addi	a5,a5,32
     f88:	002787b3          	add	a5,a5,sp
     f8c:	fec7c583          	lbu	a1,-20(a5)
     f90:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     f94:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     f98:	1cc000ef          	jal	1164 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     f9c:	ff5410e3          	bne	s0,s5,f7c <__neorv32_rte_panic_halt+0x428>
     fa0:	03812403          	lw	s0,56(sp)
     fa4:	02412a83          	lw	s5,36(sp)
     fa8:	ac1ff06f          	j	a68 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
     fac:	000025b7          	lui	a1,0x2
     fb0:	93458593          	addi	a1,a1,-1740 # 1934 <__fini_array_end+0x324>
     fb4:	fff50537          	lui	a0,0xfff50
     fb8:	1c0000ef          	jal	1178 <neorv32_uart_puts>
}
     fbc:	a75ff06f          	j	a30 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
     fc0:	000025b7          	lui	a1,0x2
     fc4:	95c58593          	addi	a1,a1,-1700 # 195c <__fini_array_end+0x34c>
     fc8:	fff50537          	lui	a0,0xfff50
     fcc:	1ac000ef          	jal	1178 <neorv32_uart_puts>
}
     fd0:	b85ff06f          	j	b54 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
     fd4:	000025b7          	lui	a1,0x2
     fd8:	94458593          	addi	a1,a1,-1724 # 1944 <__fini_array_end+0x334>
     fdc:	fff50537          	lui	a0,0xfff50
     fe0:	198000ef          	jal	1178 <neorv32_uart_puts>
}
     fe4:	b55ff06f          	j	b38 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
     fe8:	000025b7          	lui	a1,0x2
     fec:	92058593          	addi	a1,a1,-1760 # 1920 <__fini_array_end+0x310>
     ff0:	fff50537          	lui	a0,0xfff50
     ff4:	184000ef          	jal	1178 <neorv32_uart_puts>
}
     ff8:	9a5ff06f          	j	99c <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
     ffc:	000015b7          	lui	a1,0x1
    1000:	6e858593          	addi	a1,a1,1768 # 16e8 <__fini_array_end+0xd8>
    1004:	fff50537          	lui	a0,0xfff50
    1008:	170000ef          	jal	1178 <neorv32_uart_puts>
}
    100c:	a0dff06f          	j	a18 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1010:	000015b7          	lui	a1,0x1
    1014:	6cc58593          	addi	a1,a1,1740 # 16cc <__fini_array_end+0xbc>
    1018:	fff50537          	lui	a0,0xfff50
    101c:	15c000ef          	jal	1178 <neorv32_uart_puts>
    1020:	b7dff06f          	j	b9c <__neorv32_rte_panic_halt+0x48>

00001024 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1024:	000027b7          	lui	a5,0x2
    1028:	80078793          	addi	a5,a5,-2048 # 1800 <__fini_array_end+0x1f0>
    102c:	30079073          	csrw	mstatus,a5
    1030:	00000793          	li	a5,0
    1034:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1038:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    103c:	04079063          	bnez	a5,107c <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1040:	000015b7          	lui	a1,0x1
    1044:	80005637          	lui	a2,0x80005
    1048:	86c58593          	addi	a1,a1,-1940 # 86c <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    104c:	00000713          	li	a4,0
    1050:	04460613          	addi	a2,a2,68 # 80005044 <__neorv32_rte_vector_lut>
    1054:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1058:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    105c:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1060:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1064:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1068:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    106c:	00f607b3          	add	a5,a2,a5
    1070:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1074:	00170713          	addi	a4,a4,1
    1078:	fea710e3          	bne	a4,a0,1058 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    107c:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1080:	72000793          	li	a5,1824
    1084:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1088:	30579073          	csrw	mtvec,a5
}
    108c:	00008067          	ret

00001090 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1090:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1094:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1098:	02e50463          	beq	a0,a4,10c0 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    109c:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    10a0:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    10a4:	00e78463          	beq	a5,a4,10ac <neorv32_uart_available+0x1c>
  }
}
    10a8:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    10ac:	fffe07b7          	lui	a5,0xfffe0
    10b0:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    10b4:	020007b7          	lui	a5,0x2000
    10b8:	00f57533          	and	a0,a0,a5
}
    10bc:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    10c0:	fffe07b7          	lui	a5,0xfffe0
    10c4:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    10c8:	000207b7          	lui	a5,0x20
    10cc:	00f57533          	and	a0,a0,a5
    10d0:	00008067          	ret

000010d4 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    10d4:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    10d8:	fffe07b7          	lui	a5,0xfffe0
    10dc:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    10e0:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    10e4:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    10e8:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    10ec:	00000693          	li	a3,0
    10f0:	02f77c63          	bgeu	a4,a5,1128 <neorv32_uart_setup+0x54>
    10f4:	3ff00593          	li	a1,1023
    10f8:	0100006f          	j	1108 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    10fc:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1100:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1104:	00f5fe63          	bgeu	a1,a5,1120 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1108:	ffe68713          	addi	a4,a3,-2
    110c:	ffd77713          	andi	a4,a4,-3
    1110:	fe0716e3          	bnez	a4,10fc <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1114:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    1118:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    111c:	fef5e6e3          	bltu	a1,a5,1108 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1120:	00369693          	slli	a3,a3,0x3
    1124:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1128:	fff78793          	addi	a5,a5,-1
    112c:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1130:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1134:	00679793          	slli	a5,a5,0x6
    1138:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xe404>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    113c:	00e67733          	and	a4,a2,a4
    1140:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1144:	00b7f7b3          	and	a5,a5,a1
    1148:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    114c:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1150:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1154:	00d50463          	beq	a0,a3,115c <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1158:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    115c:	00e52023          	sw	a4,0(a0)
}
    1160:	00008067          	ret

00001164 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1164:	00052783          	lw	a5,0(a0)
    1168:	00c79713          	slli	a4,a5,0xc
    116c:	fe075ce3          	bgez	a4,1164 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1170:	00b52223          	sw	a1,4(a0)
}
    1174:	00008067          	ret

00001178 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1178:	0005c683          	lbu	a3,0(a1)
    117c:	00158613          	addi	a2,a1,1
    1180:	02068663          	beqz	a3,11ac <neorv32_uart_puts+0x34>
    if (c == '\n') {
    1184:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1188:	00d00813          	li	a6,13
    if (c == '\n') {
    118c:	02b68263          	beq	a3,a1,11b0 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1190:	00052783          	lw	a5,0(a0)
    1194:	00c79713          	slli	a4,a5,0xc
    1198:	fe075ce3          	bgez	a4,1190 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    119c:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    11a0:	00064683          	lbu	a3,0(a2)
    11a4:	00160613          	addi	a2,a2,1
    11a8:	fe0692e3          	bnez	a3,118c <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    11ac:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    11b0:	00052783          	lw	a5,0(a0)
    11b4:	00c79713          	slli	a4,a5,0xc
    11b8:	fe075ce3          	bgez	a4,11b0 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    11bc:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    11c0:	fd1ff06f          	j	1190 <neorv32_uart_puts+0x18>

000011c4 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    11c4:	fa010113          	addi	sp,sp,-96
    11c8:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    11cc:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    11d0:	00012623          	sw	zero,12(sp)
    11d4:	00012823          	sw	zero,16(sp)
    11d8:	00012a23          	sw	zero,20(sp)
    11dc:	00012c23          	sw	zero,24(sp)
    11e0:	00012e23          	sw	zero,28(sp)
    11e4:	02012023          	sw	zero,32(sp)
    11e8:	02012223          	sw	zero,36(sp)
    11ec:	02012423          	sw	zero,40(sp)
    11f0:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    11f4:	0c070663          	beqz	a4,12c0 <neorv32_uart_vprintf+0xfc>
    11f8:	05212823          	sw	s2,80(sp)
    11fc:	05312623          	sw	s3,76(sp)
    1200:	00002937          	lui	s2,0x2
    1204:	000029b7          	lui	s3,0x2
    1208:	04812c23          	sw	s0,88(sp)
    120c:	04912a23          	sw	s1,84(sp)
    1210:	05412423          	sw	s4,72(sp)
    1214:	05512223          	sw	s5,68(sp)
    1218:	00060813          	mv	a6,a2
    121c:	05612023          	sw	s6,64(sp)
    1220:	03712e23          	sw	s7,60(sp)
    1224:	00050413          	mv	s0,a0
    1228:	00158613          	addi	a2,a1,1
    122c:	02500493          	li	s1,37
    1230:	00a00a93          	li	s5,10
    1234:	ab990913          	addi	s2,s2,-1351 # 1ab9 <_ctype_+0x1>
    1238:	00100a13          	li	s4,1
    123c:	a6098993          	addi	s3,s3,-1440 # 1a60 <__fini_array_end+0x450>
    if (c == '%') {
    1240:	2a971c63          	bne	a4,s1,14f8 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    1244:	0015c783          	lbu	a5,1(a1)
    1248:	00258b13          	addi	s6,a1,2
    124c:	01278733          	add	a4,a5,s2
    1250:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    1254:	00377713          	andi	a4,a4,3
    1258:	09470c63          	beq	a4,s4,12f0 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    125c:	02978063          	beq	a5,s1,127c <neorv32_uart_vprintf+0xb8>
    1260:	f9d78713          	addi	a4,a5,-99
    1264:	01500693          	li	a3,21
    1268:	06e6e263          	bltu	a3,a4,12cc <neorv32_uart_vprintf+0x108>
    126c:	00271713          	slli	a4,a4,0x2
    1270:	01370733          	add	a4,a4,s3
    1274:	00072703          	lw	a4,0(a4)
    1278:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    127c:	00042783          	lw	a5,0(s0)
    1280:	00c79713          	slli	a4,a5,0xc
    1284:	fe075ce3          	bgez	a4,127c <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1288:	02500793          	li	a5,37
    128c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1290:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    1294:	0005c703          	lbu	a4,0(a1)
    1298:	00158613          	addi	a2,a1,1
    129c:	fa0712e3          	bnez	a4,1240 <neorv32_uart_vprintf+0x7c>
    12a0:	05812403          	lw	s0,88(sp)
    12a4:	05412483          	lw	s1,84(sp)
    12a8:	05012903          	lw	s2,80(sp)
    12ac:	04c12983          	lw	s3,76(sp)
    12b0:	04812a03          	lw	s4,72(sp)
    12b4:	04412a83          	lw	s5,68(sp)
    12b8:	04012b03          	lw	s6,64(sp)
    12bc:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    12c0:	05c12083          	lw	ra,92(sp)
    12c4:	06010113          	addi	sp,sp,96
    12c8:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12cc:	00042703          	lw	a4,0(s0)
    12d0:	00c71693          	slli	a3,a4,0xc
    12d4:	fe06dce3          	bgez	a3,12cc <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12d8:	02500713          	li	a4,37
    12dc:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12e0:	00042703          	lw	a4,0(s0)
    12e4:	00c71693          	slli	a3,a4,0xc
    12e8:	fe06dce3          	bgez	a3,12e0 <neorv32_uart_vprintf+0x11c>
    12ec:	fa1ff06f          	j	128c <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    12f0:	02078793          	addi	a5,a5,32
    12f4:	0ff7f793          	zext.b	a5,a5
    12f8:	f65ff06f          	j	125c <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    12fc:	00082583          	lw	a1,0(a6)
    1300:	01000613          	li	a2,16
    1304:	00c10513          	addi	a0,sp,12
    1308:	00480b93          	addi	s7,a6,4
    130c:	b64ff0ef          	jal	670 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1310:	00c10513          	addi	a0,sp,12
    1314:	270000ef          	jal	1584 <strlen>
          while (i--) { // add leading zeros
    1318:	00700693          	li	a3,7
    131c:	00800793          	li	a5,8
    1320:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1324:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1328:	fff00613          	li	a2,-1
    132c:	00f50e63          	beq	a0,a5,1348 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1330:	00042783          	lw	a5,0(s0)
    1334:	00c79713          	slli	a4,a5,0xc
    1338:	fe075ce3          	bgez	a4,1330 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    133c:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1340:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    1344:	fec696e3          	bne	a3,a2,1330 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    1348:	00c14683          	lbu	a3,12(sp)
    134c:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    1350:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1354:	00d00513          	li	a0,13
  while ((c = *s++)) {
    1358:	02068263          	beqz	a3,137c <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    135c:	02b68663          	beq	a3,a1,1388 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1360:	00042783          	lw	a5,0(s0)
    1364:	00c79713          	slli	a4,a5,0xc
    1368:	fe075ce3          	bgez	a4,1360 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    136c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1370:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1374:	fff64683          	lbu	a3,-1(a2)
    1378:	fe0692e3          	bnez	a3,135c <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    137c:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1380:	000b0593          	mv	a1,s6
    1384:	f11ff06f          	j	1294 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1388:	00042783          	lw	a5,0(s0)
    138c:	00c79713          	slli	a4,a5,0xc
    1390:	fe075ce3          	bgez	a4,1388 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1394:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1398:	fc9ff06f          	j	1360 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    139c:	00082583          	lw	a1,0(a6)
    13a0:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    13a4:	1805c463          	bltz	a1,152c <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    13a8:	00a00613          	li	a2,10
    13ac:	00c10513          	addi	a0,sp,12
    13b0:	ac0ff0ef          	jal	670 <neorv32_aux_itoa>
  while ((c = *s++)) {
    13b4:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    13b8:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    13bc:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    13c0:	ec068ae3          	beqz	a3,1294 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    13c4:	00a00593          	li	a1,10
  while ((c = *s++)) {
    13c8:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13cc:	00d00513          	li	a0,13
    if (c == '\n') {
    13d0:	02b68263          	beq	a3,a1,13f4 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13d4:	00042783          	lw	a5,0(s0)
    13d8:	00c79713          	slli	a4,a5,0xc
    13dc:	fe075ce3          	bgez	a4,13d4 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    13e0:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13e4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    13e8:	fff64683          	lbu	a3,-1(a2)
    13ec:	f80688e3          	beqz	a3,137c <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    13f0:	feb692e3          	bne	a3,a1,13d4 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13f4:	00042783          	lw	a5,0(s0)
    13f8:	00c79713          	slli	a4,a5,0xc
    13fc:	fe075ce3          	bgez	a4,13f4 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1400:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1404:	fd1ff06f          	j	13d4 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1408:	00082683          	lw	a3,0(a6)
    140c:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1410:	00042783          	lw	a5,0(s0)
    1414:	00c79713          	slli	a4,a5,0xc
    1418:	fe075ce3          	bgez	a4,1410 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    141c:	0ff6f793          	zext.b	a5,a3
    1420:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1424:	000b0593          	mv	a1,s6
}
    1428:	e6dff06f          	j	1294 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    142c:	00082583          	lw	a1,0(a6)
    1430:	00a00613          	li	a2,10
    1434:	00c10513          	addi	a0,sp,12
    1438:	00480b93          	addi	s7,a6,4
    143c:	a34ff0ef          	jal	670 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1440:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1444:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1448:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    144c:	e40684e3          	beqz	a3,1294 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1450:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1454:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1458:	00d00513          	li	a0,13
    if (c == '\n') {
    145c:	02b68263          	beq	a3,a1,1480 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1460:	00042783          	lw	a5,0(s0)
    1464:	00c79713          	slli	a4,a5,0xc
    1468:	fe075ce3          	bgez	a4,1460 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    146c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1470:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1474:	fff64683          	lbu	a3,-1(a2)
    1478:	f00682e3          	beqz	a3,137c <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    147c:	feb692e3          	bne	a3,a1,1460 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1480:	00042783          	lw	a5,0(s0)
    1484:	00c79713          	slli	a4,a5,0xc
    1488:	fe075ce3          	bgez	a4,1480 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    148c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1490:	fd1ff06f          	j	1460 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1494:	00082503          	lw	a0,0(a6)
    1498:	00480893          	addi	a7,a6,4
    149c:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    14a0:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    14a4:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    14a8:	00150513          	addi	a0,a0,1
    14ac:	de0684e3          	beqz	a3,1294 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    14b0:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14b4:	00d00593          	li	a1,13
    if (c == '\n') {
    14b8:	02c68663          	beq	a3,a2,14e4 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14bc:	00042783          	lw	a5,0(s0)
    14c0:	00c79713          	slli	a4,a5,0xc
    14c4:	fe075ce3          	bgez	a4,14bc <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14c8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    14cc:	00054683          	lbu	a3,0(a0)
    14d0:	00150513          	addi	a0,a0,1
    14d4:	fe0692e3          	bnez	a3,14b8 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    14d8:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    14dc:	000b0593          	mv	a1,s6
    14e0:	db5ff06f          	j	1294 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14e4:	00042783          	lw	a5,0(s0)
    14e8:	00c79713          	slli	a4,a5,0xc
    14ec:	fe075ce3          	bgez	a4,14e4 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14f0:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14f4:	fc9ff06f          	j	14bc <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    14f8:	01570e63          	beq	a4,s5,1514 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14fc:	00042783          	lw	a5,0(s0)
    1500:	00c79693          	slli	a3,a5,0xc
    1504:	fe06dce3          	bgez	a3,14fc <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1508:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    150c:	00060593          	mv	a1,a2
}
    1510:	d85ff06f          	j	1294 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1514:	00042783          	lw	a5,0(s0)
    1518:	00c79693          	slli	a3,a5,0xc
    151c:	fe06dce3          	bgez	a3,1514 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1520:	00d00793          	li	a5,13
    1524:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1528:	fd5ff06f          	j	14fc <neorv32_uart_vprintf+0x338>
            n = -n;
    152c:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1530:	00042783          	lw	a5,0(s0)
    1534:	00c79713          	slli	a4,a5,0xc
    1538:	fe075ce3          	bgez	a4,1530 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    153c:	02d00793          	li	a5,45
    1540:	00f42223          	sw	a5,4(s0)
}
    1544:	e65ff06f          	j	13a8 <neorv32_uart_vprintf+0x1e4>

00001548 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1548:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    154c:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1550:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1554:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1558:	00112e23          	sw	ra,28(sp)
    155c:	02d12623          	sw	a3,44(sp)
    1560:	02e12823          	sw	a4,48(sp)
    1564:	02f12a23          	sw	a5,52(sp)
    1568:	03012c23          	sw	a6,56(sp)
    156c:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1570:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1574:	c51ff0ef          	jal	11c4 <neorv32_uart_vprintf>
  va_end(args);
}
    1578:	01c12083          	lw	ra,28(sp)
    157c:	04010113          	addi	sp,sp,64
    1580:	00008067          	ret

00001584 <strlen>:
    1584:	00357793          	andi	a5,a0,3
    1588:	00050713          	mv	a4,a0
    158c:	04079c63          	bnez	a5,15e4 <strlen+0x60>
    1590:	7f7f86b7          	lui	a3,0x7f7f8
    1594:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    1598:	fff00593          	li	a1,-1
    159c:	00072603          	lw	a2,0(a4)
    15a0:	00470713          	addi	a4,a4,4
    15a4:	00d677b3          	and	a5,a2,a3
    15a8:	00d787b3          	add	a5,a5,a3
    15ac:	00c7e7b3          	or	a5,a5,a2
    15b0:	00d7e7b3          	or	a5,a5,a3
    15b4:	feb784e3          	beq	a5,a1,159c <strlen+0x18>
    15b8:	ffc74683          	lbu	a3,-4(a4)
    15bc:	40a707b3          	sub	a5,a4,a0
    15c0:	04068463          	beqz	a3,1608 <strlen+0x84>
    15c4:	ffd74683          	lbu	a3,-3(a4)
    15c8:	02068c63          	beqz	a3,1600 <strlen+0x7c>
    15cc:	ffe74503          	lbu	a0,-2(a4)
    15d0:	00a03533          	snez	a0,a0
    15d4:	00f50533          	add	a0,a0,a5
    15d8:	ffe50513          	addi	a0,a0,-2
    15dc:	00008067          	ret
    15e0:	fa0688e3          	beqz	a3,1590 <strlen+0xc>
    15e4:	00074783          	lbu	a5,0(a4)
    15e8:	00170713          	addi	a4,a4,1
    15ec:	00377693          	andi	a3,a4,3
    15f0:	fe0798e3          	bnez	a5,15e0 <strlen+0x5c>
    15f4:	40a70733          	sub	a4,a4,a0
    15f8:	fff70513          	addi	a0,a4,-1
    15fc:	00008067          	ret
    1600:	ffd78513          	addi	a0,a5,-3
    1604:	00008067          	ret
    1608:	ffc78513          	addi	a0,a5,-4
    160c:	00008067          	ret
