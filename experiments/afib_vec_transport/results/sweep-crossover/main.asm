
C:\Users\Fabia\AppData\Local\Temp\afib-vec-dmem-91c73c2a45\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <neorv32_rte_setup+0x38>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	4e438393          	addi	t2,t2,1252 # 2518 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <q_shift>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <q_shift>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <q_shift>
      54:	80004597          	auipc	a1,0x80004
      58:	0e058593          	addi	a1,a1,224 # 80004134 <__crt0_bss_end>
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
     120:	00002417          	auipc	s0,0x2
     124:	c9840413          	addi	s0,s0,-872 # 1db8 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	c9048493          	addi	s1,s1,-880 # 1db8 <__fini_array_end>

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
     180:	00002417          	auipc	s0,0x2
     184:	c3840413          	addi	s0,s0,-968 # 1db8 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	c3048493          	addi	s1,s1,-976 # 1db8 <__fini_array_end>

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
     1c0:	f6010113          	addi	sp,sp,-160
     1c4:	08112e23          	sw	ra,156(sp)
     1c8:	08812c23          	sw	s0,152(sp)
     1cc:	08912a23          	sw	s1,148(sp)
     1d0:	09212823          	sw	s2,144(sp)
     1d4:	09312623          	sw	s3,140(sp)
     1d8:	09412423          	sw	s4,136(sp)
     1dc:	09512223          	sw	s5,132(sp)
     1e0:	09612023          	sw	s6,128(sp)
     1e4:	07712e23          	sw	s7,124(sp)
     1e8:	07812c23          	sw	s8,120(sp)
     1ec:	07912a23          	sw	s9,116(sp)
     1f0:	07a12823          	sw	s10,112(sp)
     1f4:	07b12623          	sw	s11,108(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     1f8:	5d0010ef          	jal	17c8 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     1fc:	000055b7          	lui	a1,0x5
     200:	00000613          	li	a2,0
     204:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x25e8>
     208:	fff50537          	lui	a0,0xfff50
     20c:	670010ef          	jal	187c <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     210:	00100793          	li	a5,1
     214:	3207b073          	csrc	mcountinhibit,a5
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     218:	800037b7          	lui	a5,0x80003
    static const shape_t pa_shapes[] = {
        {1,1}, {2,1}, {4,1}, {8,1}, {16,1}, {32,1}, {64,1},
        {1,2}, {2,2}, {3,2}, {4,2}, {6,2}, {8,2}, {12,2}, {16,2},
        {24,2}, {32,2}, {64,2}, {128,2}, {256,2}, {513,2}, {1025,2}
    };
    uint32_t rng = UINT32_C(0x20261202);
     21c:	20261db7          	lui	s11,0x20261
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     220:	03078c13          	addi	s8,a5,48 # 80003030 <buf0>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     224:	800007b7          	lui	a5,0x80000
    uint32_t rng = UINT32_C(0x20261202);
     228:	202d8d93          	addi	s11,s11,514 # 20261202 <__neorv32_ram_size+0x20251202>
     22c:	00002a37          	lui	s4,0x2
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     230:	000084b7          	lui	s1,0x8
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     234:	800029b7          	lui	s3,0x80002
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     238:	02478d13          	addi	s10,a5,36 # 80000024 <buf_verify>
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     23c:	00010937          	lui	s2,0x10
    uint32_t exp_r = 0, exp_w = 0, total_err = 0;
     240:	00000793          	li	a5,0
        regs[REG_VEC_A] = a->words[full_words];
     244:	03b12a23          	sw	s11,52(sp)
     248:	258a0a13          	addi	s4,s4,600 # 2258 <res_shapes.1>
     24c:	80001bb7          	lui	s7,0x80001
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     250:	02c98993          	addi	s3,s3,44 # 8000202c <buf1>
    uint32_t exp_r = 0, exp_w = 0, total_err = 0;
     254:	04012023          	sw	zero,64(sp)
     258:	02012e23          	sw	zero,60(sp)
     25c:	00002cb7          	lui	s9,0x2
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     260:	fff90913          	addi	s2,s2,-1 # ffff <__crt0_copy_data_src_begin+0xdae7>
     264:	00148493          	addi	s1,s1,1 # 8001 <__crt0_copy_data_src_begin+0x5ae9>
        regs[REG_VEC_A] = a->words[full_words];
     268:	f0000437          	lui	s0,0xf0000
     26c:	00078d93          	mv	s11,a5

    for (uint32_t i = 0; i < sizeof(res_shapes) / sizeof(res_shapes[0]); ++i) {
        const uint32_t len = res_shapes[i].len, ch = res_shapes[i].ch;
     270:	000a2603          	lw	a2,0(s4)
     274:	004a2683          	lw	a3,4(s4)
        const uint32_t n = len * ch;
        const uint32_t words = (n + 3U) >> 2;
        uint32_t local_rng = (len == 65U && ch == 16U) ? UINT32_C(0x73000004) : rng;
     278:	04100793          	li	a5,65
        const uint32_t n = len * ch;
     27c:	02d60733          	mul	a4,a2,a3
        const uint32_t words = (n + 3U) >> 2;
     280:	00370293          	addi	t0,a4,3
     284:	0022d293          	srli	t0,t0,0x2
        uint32_t local_rng = (len == 65U && ch == 16U) ? UINT32_C(0x73000004) : rng;
     288:	2ef60ce3          	beq	a2,a5,d80 <main+0xbc0>
    for (uint32_t i = 0; i < count; ++i)
     28c:	03412783          	lw	a5,52(sp)
     290:	360702e3          	beqz	a4,df4 <main+0xc34>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     294:	001968b7          	lui	a7,0x196
     298:	3c6ef837          	lui	a6,0x3c6ef
     29c:	00ec0333          	add	t1,s8,a4
    for (uint32_t i = 0; i < count; ++i)
     2a0:	000c0593          	mv	a1,s8
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     2a4:	60d88893          	addi	a7,a7,1549 # 19660d <__neorv32_ram_size+0x18660d>
     2a8:	35f80813          	addi	a6,a6,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     2ac:	031787b3          	mul	a5,a5,a7
    for (uint32_t i = 0; i < count; ++i)
     2b0:	00158593          	addi	a1,a1,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     2b4:	010787b3          	add	a5,a5,a6
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     2b8:	0187d513          	srli	a0,a5,0x18
     2bc:	f8050513          	addi	a0,a0,-128 # fff4ff80 <__crt0_stack_top+0x7ff3ff80>
        dst[i] = lcg_i8(state);
     2c0:	fea58fa3          	sb	a0,-1(a1)
    for (uint32_t i = 0; i < count; ++i)
     2c4:	feb314e3          	bne	t1,a1,2ac <main+0xec>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     2c8:	001968b7          	lui	a7,0x196
     2cc:	3c6ef837          	lui	a6,0x3c6ef
     2d0:	00e98333          	add	t1,s3,a4
    for (uint32_t i = 0; i < count; ++i)
     2d4:	00098593          	mv	a1,s3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     2d8:	60d88893          	addi	a7,a7,1549 # 19660d <__neorv32_ram_size+0x18660d>
     2dc:	35f80813          	addi	a6,a6,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     2e0:	031787b3          	mul	a5,a5,a7
    for (uint32_t i = 0; i < count; ++i)
     2e4:	00158593          	addi	a1,a1,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     2e8:	010787b3          	add	a5,a5,a6
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     2ec:	0187d513          	srli	a0,a5,0x18
     2f0:	f8050513          	addi	a0,a0,-128
        dst[i] = lcg_i8(state);
     2f4:	fea58fa3          	sb	a0,-1(a1)
    for (uint32_t i = 0; i < count; ++i)
     2f8:	feb314e3          	bne	t1,a1,2e0 <main+0x120>
        fill_i8(buf0.bytes, n, &local_rng);
        fill_i8(buf1.bytes, n, &local_rng);
        if (!(len == 65U && ch == 16U)) rng = local_rng;
     2fc:	04100593          	li	a1,65
     300:	18b60ee3          	beq	a2,a1,c9c <main+0xadc>
     304:	02f12a23          	sw	a5,52(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     308:	b0002b73          	csrr	s6,mcycle
     30c:	000b0793          	mv	a5,s6
    const uint32_t full_words = count >> 2;
     310:	00275f93          	srli	t6,a4,0x2
    for (uint32_t i = 0; i < count; ++i) {
     314:	1a0700e3          	beqz	a4,cb4 <main+0xaf4>
     318:	028b8e13          	addi	t3,s7,40 # 80001028 <buf_skip>
     31c:	00ec03b3          	add	t2,s8,a4
     320:	00098313          	mv	t1,s3
     324:	000c0893          	mv	a7,s8
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     328:	3b000f37          	lui	t5,0x3b000
     32c:	45000eb7          	lui	t4,0x45000
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     330:	08000093          	li	ra,128
     334:	07f00a93          	li	s5,127
     338:	02c12623          	sw	a2,44(sp)
     33c:	02d12823          	sw	a3,48(sp)
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     340:	00030783          	lb	a5,0(t1)
     344:	00088603          	lb	a2,0(a7)
     348:	41f7d593          	srai	a1,a5,0x1f
     34c:	41f65693          	srai	a3,a2,0x1f
     350:	0107d813          	srli	a6,a5,0x10
     354:	01065513          	srli	a0,a2,0x10
     358:	01059593          	slli	a1,a1,0x10
     35c:	01069693          	slli	a3,a3,0x10
     360:	00b865b3          	or	a1,a6,a1
     364:	01079793          	slli	a5,a5,0x10
     368:	00d566b3          	or	a3,a0,a3
     36c:	01061613          	slli	a2,a2,0x10
     370:	02bf05b3          	mul	a1,t5,a1
     374:	02ceb633          	mulhu	a2,t4,a2
     378:	02ff37b3          	mulhu	a5,t5,a5
     37c:	02de86b3          	mul	a3,t4,a3
     380:	00f587b3          	add	a5,a1,a5
     384:	00c686b3          	add	a3,a3,a2
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
     388:	00d787b3          	add	a5,a5,a3
     38c:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     390:	00f7d693          	srli	a3,a5,0xf
     394:	0127f633          	and	a2,a5,s2
     398:	0016f693          	andi	a3,a3,1
     39c:	00963633          	sltu	a2,a2,s1
     3a0:	4107d593          	srai	a1,a5,0x10
     3a4:	00163613          	seqz	a2,a2
     3a8:	00b686b3          	add	a3,a3,a1
     3ac:	1207c2e3          	bltz	a5,cd0 <main+0xb10>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     3b0:	121692e3          	bne	a3,ra,cd4 <main+0xb14>
     3b4:	015e0023          	sb	s5,0(t3)
    for (uint32_t i = 0; i < count; ++i) {
     3b8:	00188893          	addi	a7,a7,1
     3bc:	00130313          	addi	t1,t1,1
     3c0:	001e0e13          	addi	t3,t3,1
     3c4:	f7139ee3          	bne	t2,a7,340 <main+0x180>
     3c8:	02c12603          	lw	a2,44(sp)
     3cc:	03012683          	lw	a3,48(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     3d0:	b00027f3          	csrr	a5,mcycle

        uint32_t t0 = cycle();
        residual_add(buf0.bytes, buf1.bytes, buf_skip.bytes, n);
        const uint32_t c_cpu = cycle() - t0;
     3d4:	416787b3          	sub	a5,a5,s6
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     3d8:	b0002873          	csrr	a6,mcycle
    for (uint32_t w = 0; w < full_words; ++w) {
     3dc:	120f82e3          	beqz	t6,d00 <main+0xb40>
     3e0:	000d0313          	mv	t1,s10
     3e4:	00098893          	mv	a7,s3
     3e8:	000c0513          	mv	a0,s8
     3ec:	00000593          	li	a1,0
        regs[REG_VEC_A] = a->words[w];
     3f0:	00052e03          	lw	t3,0(a0)
    for (uint32_t w = 0; w < full_words; ++w) {
     3f4:	00430313          	addi	t1,t1,4
     3f8:	00158593          	addi	a1,a1,1
        regs[REG_VEC_A] = a->words[w];
     3fc:	11c42023          	sw	t3,256(s0) # f0000100 <__crt0_stack_top+0x6fff0100>
        regs[REG_VEC_B] = b->words[w];
     400:	0008ae03          	lw	t3,0(a7)
    for (uint32_t w = 0; w < full_words; ++w) {
     404:	00450513          	addi	a0,a0,4
     408:	00488893          	addi	a7,a7,4
        regs[REG_VEC_B] = b->words[w];
     40c:	11c42223          	sw	t3,260(s0)
        out->words[w] = regs[REG_VEC_B];
     410:	10442e03          	lw	t3,260(s0)
     414:	ffc32e23          	sw	t3,-4(t1)
    for (uint32_t w = 0; w < full_words; ++w) {
     418:	fdf5ece3          	bltu	a1,t6,3f0 <main+0x230>
    const uint32_t rem = count & 3U;
     41c:	00377513          	andi	a0,a4,3
    if (rem) {
     420:	0e0512e3          	bnez	a0,d04 <main+0xb44>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     424:	b00025f3          	csrr	a1,mcycle

        t0 = cycle();
        residual_add_mmio_min(regs, &buf0, &buf1, &buf_verify, n);
        const uint32_t c_mmio = cycle() - t0;
     428:	41058833          	sub	a6,a1,a6
    for (uint32_t i = 0; i < count; ++i)
     42c:	800015b7          	lui	a1,0x80001
     430:	02858893          	addi	a7,a1,40 # 80001028 <buf_skip>
     434:	00ed0e33          	add	t3,s10,a4
    const uint32_t rem = count & 3U;
     438:	000d0513          	mv	a0,s10
    uint32_t errors = 0;
     43c:	00000e93          	li	t4,0
        errors += a[i] != b[i];
     440:	00050583          	lb	a1,0(a0)
     444:	00088303          	lb	t1,0(a7)
    for (uint32_t i = 0; i < count; ++i)
     448:	00150513          	addi	a0,a0,1
     44c:	00188893          	addi	a7,a7,1
        errors += a[i] != b[i];
     450:	406585b3          	sub	a1,a1,t1
     454:	00b035b3          	snez	a1,a1
     458:	00be8eb3          	add	t4,t4,a1
    for (uint32_t i = 0; i < count; ++i)
     45c:	feae12e3          	bne	t3,a0,440 <main+0x280>
     460:	01dd8db3          	add	s11,s11,t4
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     464:	b0002e73          	csrr	t3,mcycle
    return vdmem_exec_min(regs, a, b, out, 1U | (count << 8));
     468:	00871593          	slli	a1,a4,0x8
     46c:	0015e593          	ori	a1,a1,1
    __asm__ volatile ("fence" ::: "memory");
     470:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     474:	13842023          	sw	s8,288(s0)
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     478:	13342223          	sw	s3,292(s0)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     47c:	13a42423          	sw	s10,296(s0)
    regs[REG_VDMEM_CTRL] = ctrl;
     480:	12b42623          	sw	a1,300(s0)
    uint32_t polls = 0, status = 0;
     484:	00000313          	li	t1,0
     488:	0080006f          	j	490 <main+0x2d0>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     48c:	00050c63          	beqz	a0,4a4 <main+0x2e4>
        status = regs[REG_VDMEM_CTRL];
     490:	12c42583          	lw	a1,300(s0)
        ++polls;
     494:	00130313          	addi	t1,t1,1
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     498:	80030513          	addi	a0,t1,-2048
     49c:	0015f593          	andi	a1,a1,1
     4a0:	fe0586e3          	beqz	a1,48c <main+0x2cc>
    __asm__ volatile ("fence" ::: "memory");
     4a4:	0ff0000f          	fence
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     4a8:	b00028f3          	csrr	a7,mcycle
        const uint32_t err_mmio = bytes_diff(buf_verify.bytes, buf_skip.bytes, n);

        t0 = cycle();
        const uint32_t polls = residual_add_dmem_min(regs, &buf0, &buf1, &buf_verify, n);
        const uint32_t c_dmem = cycle() - t0;
        const uint32_t core_dmem = regs[REG_VDMEM_CYCLES];
     4ac:	f0000537          	lui	a0,0xf0000
     4b0:	13052083          	lw	ra,304(a0) # f0000130 <__crt0_stack_top+0x6fff0130>
    uint32_t hash = UINT32_C(2166136261);
     4b4:	811ca5b7          	lui	a1,0x811ca
        const uint32_t c_dmem = cycle() - t0;
     4b8:	41c888b3          	sub	a7,a7,t3
    uint32_t errors = 0;
     4bc:	00000f13          	li	t5,0
    uint32_t hash = UINT32_C(2166136261);
     4c0:	dc558593          	addi	a1,a1,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    for (uint32_t i = 0; i < count; ++i)
     4c4:	06070063          	beqz	a4,524 <main+0x364>
     4c8:	028b8513          	addi	a0,s7,40
     4cc:	00ed0ab3          	add	s5,s10,a4
     4d0:	028b8f93          	addi	t6,s7,40
     4d4:	000d0e13          	mv	t3,s10
        errors += a[i] != b[i];
     4d8:	000e0583          	lb	a1,0(t3)
     4dc:	000f8383          	lb	t2,0(t6)
    for (uint32_t i = 0; i < count; ++i)
     4e0:	001e0e13          	addi	t3,t3,1
     4e4:	001f8f93          	addi	t6,t6,1
        errors += a[i] != b[i];
     4e8:	407585b3          	sub	a1,a1,t2
     4ec:	00b035b3          	snez	a1,a1
     4f0:	00bf0f33          	add	t5,t5,a1
    for (uint32_t i = 0; i < count; ++i)
     4f4:	ffca92e3          	bne	s5,t3,4d8 <main+0x318>
    uint32_t hash = UINT32_C(2166136261);
     4f8:	811ca5b7          	lui	a1,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     4fc:	01000fb7          	lui	t6,0x1000
     500:	00a703b3          	add	t2,a4,a0
    uint32_t hash = UINT32_C(2166136261);
     504:	dc558593          	addi	a1,a1,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     508:	193f8f93          	addi	t6,t6,403 # 1000193 <__neorv32_ram_size+0xff0193>
     50c:	00054e03          	lbu	t3,0(a0)
    for (uint32_t i = 0; i < count; ++i)
     510:	00150513          	addi	a0,a0,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     514:	00be45b3          	xor	a1,t3,a1
     518:	03f585b3          	mul	a1,a1,t6
    for (uint32_t i = 0; i < count; ++i)
     51c:	fe7518e3          	bne	a0,t2,50c <main+0x34c>

        const uint32_t mmio_r = words, mmio_w = 2U * words;
        const uint32_t dmem_r = polls, dmem_w = 4U;
        exp_r += mmio_r + dmem_r + 1U;
        exp_w += mmio_w + dmem_w;
        total_err += err_mmio + err_dmem;
     520:	01ed8db3          	add	s11,s11,t5
        const uint32_t mmio_r = words, mmio_w = 2U * words;
     524:	03c12503          	lw	a0,60(sp)
     528:	00129f93          	slli	t6,t0,0x1
        LOG("AFIB_SWEEP,residual_add,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     52c:	00b12e23          	sw	a1,28(sp)
     530:	00150e13          	addi	t3,a0,1
     534:	04012503          	lw	a0,64(sp)
     538:	005e0e33          	add	t3,t3,t0
     53c:	00400593          	li	a1,4
     540:	00450393          	addi	t2,a0,4
     544:	00612623          	sw	t1,12(sp)
        exp_r += mmio_r + dmem_r + 1U;
     548:	006e0333          	add	t1,t3,t1
        LOG("AFIB_SWEEP,residual_add,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     54c:	00b12823          	sw	a1,16(sp)
        exp_r += mmio_r + dmem_r + 1U;
     550:	02612e23          	sw	t1,60(sp)
        LOG("AFIB_SWEEP,residual_add,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     554:	01e12c23          	sw	t5,24(sp)
        exp_w += mmio_w + dmem_w;
     558:	007f8333          	add	t1,t6,t2
        LOG("AFIB_SWEEP,residual_add,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     55c:	01d12a23          	sw	t4,20(sp)
     560:	01f12423          	sw	t6,8(sp)
     564:	00512223          	sw	t0,4(sp)
     568:	00112023          	sw	ra,0(sp)
     56c:	db8c8593          	addi	a1,s9,-584 # 1db8 <__fini_array_end>
     570:	fff50537          	lui	a0,0xfff50
        exp_w += mmio_w + dmem_w;
     574:	04612023          	sw	t1,64(sp)
        LOG("AFIB_SWEEP,residual_add,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     578:	778010ef          	jal	1cf0 <neorv32_uart_printf>
    for (uint32_t i = 0; i < sizeof(res_shapes) / sizeof(res_shapes[0]); ++i) {
     57c:	000027b7          	lui	a5,0x2
     580:	008a0a13          	addi	s4,s4,8
     584:	31878793          	addi	a5,a5,792 # 2318 <res_shapes.1+0xc0>
     588:	cf4794e3          	bne	a5,s4,270 <main+0xb0>
     58c:	000027b7          	lui	a5,0x2
     590:	1a878a93          	addi	s5,a5,424 # 21a8 <pa_shapes.0>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     594:	81818793          	addi	a5,gp,-2024 # 80000018 <q_bias>
     598:	05b12223          	sw	s11,68(sp)
     59c:	04f12423          	sw	a5,72(sp)
     5a0:	03412d83          	lw	s11,52(sp)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     5a4:	800007b7          	lui	a5,0x80000
     5a8:	00c78b93          	addi	s7,a5,12 # 8000000c <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     5ac:	800007b7          	lui	a5,0x80000
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     5b0:	f0000cb7          	lui	s9,0xf0000
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     5b4:	00078b13          	mv	s6,a5
            len, ch, n, c_cpu, c_mmio, c_dmem, core_dmem,
            mmio_r, mmio_w, dmem_r, dmem_w, err_mmio, err_dmem, h);
    }

    for (uint32_t i = 0; i < sizeof(pa_shapes) / sizeof(pa_shapes[0]); ++i) {
        const uint32_t len = pa_shapes[i].len, ch = pa_shapes[i].ch;
     5b8:	000aa603          	lw	a2,0(s5)
     5bc:	004aa683          	lw	a3,4(s5)
        const uint32_t n = len * ch;
     5c0:	02d60733          	mul	a4,a2,a3
        const uint32_t words = (n + 3U) >> 2;
     5c4:	00370793          	addi	a5,a4,3
     5c8:	0027d593          	srli	a1,a5,0x2
    for (uint32_t i = 0; i < count; ++i)
     5cc:	02070c63          	beqz	a4,604 <main+0x444>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5d0:	001968b7          	lui	a7,0x196
     5d4:	3c6ef837          	lui	a6,0x3c6ef
     5d8:	00ec0333          	add	t1,s8,a4
    for (uint32_t i = 0; i < count; ++i)
     5dc:	000c0793          	mv	a5,s8
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5e0:	60d88893          	addi	a7,a7,1549 # 19660d <__neorv32_ram_size+0x18660d>
     5e4:	35f80813          	addi	a6,a6,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     5e8:	031d8db3          	mul	s11,s11,a7
    for (uint32_t i = 0; i < count; ++i)
     5ec:	00178793          	addi	a5,a5,1 # 80000001 <q_shift+0x1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5f0:	010d8db3          	add	s11,s11,a6
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     5f4:	018dd513          	srli	a0,s11,0x18
     5f8:	f8050513          	addi	a0,a0,-128 # fff4ff80 <__crt0_stack_top+0x7ff3ff80>
        dst[i] = lcg_i8(state);
     5fc:	fea78fa3          	sb	a0,-1(a5)
    for (uint32_t i = 0; i < count; ++i)
     600:	fe6794e3          	bne	a5,t1,5e8 <main+0x428>
    for (uint32_t c = 0; c < ch; ++c) {
     604:	74068863          	beqz	a3,d54 <main+0xb94>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     608:	001967b7          	lui	a5,0x196
     60c:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
     610:	02fd88b3          	mul	a7,s11,a5
     614:	3c6ef537          	lui	a0,0x3c6ef
     618:	35f50513          	addi	a0,a0,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     61c:	40000337          	lui	t1,0x40000
     620:	fff30e13          	addi	t3,t1,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     624:	04812f03          	lw	t5,72(sp)
    for (uint32_t c = 0; c < ch; ++c) {
     628:	00100e93          	li	t4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     62c:	00a888b3          	add	a7,a7,a0
     630:	02f88833          	mul	a6,a7,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     634:	0148d893          	srli	a7,a7,0x14
     638:	80088893          	addi	a7,a7,-2048
     63c:	011f2023          	sw	a7,0(t5) # 3b000000 <__neorv32_ram_size+0x3aff0000>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     640:	00a80833          	add	a6,a6,a0
     644:	02f80db3          	mul	s11,a6,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     648:	01c87833          	and	a6,a6,t3
     64c:	00686833          	or	a6,a6,t1
     650:	010ba023          	sw	a6,0(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     654:	00ad8db3          	add	s11,s11,a0
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     658:	018dd813          	srli	a6,s11,0x18
     65c:	00787813          	andi	a6,a6,7
     660:	00580813          	addi	a6,a6,5
     664:	010b2023          	sw	a6,0(s6)
    for (uint32_t c = 0; c < ch; ++c) {
     668:	09d68663          	beq	a3,t4,6f4 <main+0x534>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     66c:	02fd88b3          	mul	a7,s11,a5
    for (uint32_t c = 0; c < ch; ++c) {
     670:	00200e93          	li	t4,2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     674:	00a888b3          	add	a7,a7,a0
     678:	02f88833          	mul	a6,a7,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     67c:	0148d893          	srli	a7,a7,0x14
     680:	80088893          	addi	a7,a7,-2048
     684:	011f2223          	sw	a7,4(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     688:	00a80833          	add	a6,a6,a0
     68c:	02f80db3          	mul	s11,a6,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     690:	01c87833          	and	a6,a6,t3
     694:	00686833          	or	a6,a6,t1
     698:	010ba223          	sw	a6,4(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     69c:	00ad8db3          	add	s11,s11,a0
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     6a0:	018dd813          	srli	a6,s11,0x18
     6a4:	00787813          	andi	a6,a6,7
     6a8:	00580813          	addi	a6,a6,5
     6ac:	010b2223          	sw	a6,4(s6)
    for (uint32_t c = 0; c < ch; ++c) {
     6b0:	05d68263          	beq	a3,t4,6f4 <main+0x534>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6b4:	02fd88b3          	mul	a7,s11,a5
     6b8:	00a888b3          	add	a7,a7,a0
     6bc:	02f88833          	mul	a6,a7,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     6c0:	0148d893          	srli	a7,a7,0x14
     6c4:	80088893          	addi	a7,a7,-2048
     6c8:	011f2423          	sw	a7,8(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6cc:	00a80833          	add	a6,a6,a0
     6d0:	02f807b3          	mul	a5,a6,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     6d4:	01c87833          	and	a6,a6,t3
     6d8:	00686833          	or	a6,a6,t1
     6dc:	010ba423          	sw	a6,8(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6e0:	00a78db3          	add	s11,a5,a0
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     6e4:	018dd793          	srli	a5,s11,0x18
     6e8:	0077f793          	andi	a5,a5,7
     6ec:	00578793          	addi	a5,a5,5
     6f0:	00fb2423          	sw	a5,8(s6)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     6f4:	b00027f3          	csrr	a5,mcycle
    for (uint32_t pos = 0; pos < len; ++pos) {
     6f8:	1e060e63          	beqz	a2,8f4 <main+0x734>
    const uint32_t shift = q_shift[ch];
     6fc:	008b2503          	lw	a0,8(s6)
     700:	000b2403          	lw	s0,0(s6)
     704:	004b2a03          	lw	s4,4(s6)
     708:	00050813          	mv	a6,a0
     70c:	02a12a23          	sw	a0,52(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     710:	00100513          	li	a0,1
     714:	008513b3          	sll	t2,a0,s0
     718:	014510b3          	sll	ra,a0,s4
     71c:	01051533          	sll	a0,a0,a6
    const int32_t corrected = raw + q_bias[ch];
     720:	04812803          	lw	a6,72(sp)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     724:	000bae83          	lw	t4,0(s7)
     728:	004baf03          	lw	t5,4(s7)
    const int32_t corrected = raw + q_bias[ch];
     72c:	00482483          	lw	s1,4(a6)
     730:	00082983          	lw	s3,0(a6)
     734:	00882803          	lw	a6,8(a6)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     738:	008baf83          	lw	t6,8(s7)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     73c:	fff38393          	addi	t2,t2,-1
    const int32_t corrected = raw + q_bias[ch];
     740:	03012c23          	sw	a6,56(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     744:	fff50813          	addi	a6,a0,-1
     748:	fff08093          	addi	ra,ra,-1
     74c:	80001537          	lui	a0,0x80001
     750:	03012823          	sw	a6,48(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     754:	00185813          	srli	a6,a6,0x1
     758:	02850893          	addi	a7,a0,40 # 80001028 <buf_skip>
     75c:	03012623          	sw	a6,44(sp)
        for (uint32_t c = 0; c < ch; ++c)
     760:	05512c23          	sw	s5,88(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     764:	0013d913          	srli	s2,t2,0x1
     768:	0010d513          	srli	a0,ra,0x1
     76c:	000c0813          	mv	a6,s8
    for (uint32_t pos = 0; pos < len; ++pos) {
     770:	00000313          	li	t1,0
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     774:	40000e37          	lui	t3,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     778:	07f00293          	li	t0,127
        for (uint32_t c = 0; c < ch; ++c)
     77c:	04e12623          	sw	a4,76(sp)
     780:	04b12823          	sw	a1,80(sp)
     784:	05b12a23          	sw	s11,84(sp)
     788:	00048a93          	mv	s5,s1
     78c:	04f12e23          	sw	a5,92(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     790:	00080583          	lb	a1,0(a6)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     794:	00000d93          	li	s11,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     798:	00459593          	slli	a1,a1,0x4
    const int32_t corrected = raw + q_bias[ch];
     79c:	013585b3          	add	a1,a1,s3
    const int64_t product = (int64_t)corrected * q_mult[ch];
     7a0:	03d58733          	mul	a4,a1,t4
     7a4:	03d595b3          	mulh	a1,a1,t4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     7a8:	01c707b3          	add	a5,a4,t3
     7ac:	00e7b733          	sltu	a4,a5,a4
     7b0:	01f7d793          	srli	a5,a5,0x1f
     7b4:	00b70733          	add	a4,a4,a1
     7b8:	00171713          	slli	a4,a4,0x1
     7bc:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     7c0:	01f7d593          	srli	a1,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     7c4:	00f3f733          	and	a4,t2,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     7c8:	012585b3          	add	a1,a1,s2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     7cc:	00e5b733          	sltu	a4,a1,a4
     7d0:	4087d7b3          	sra	a5,a5,s0
     7d4:	00f70733          	add	a4,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     7d8:	00074a63          	bltz	a4,7ec <main+0x62c>
     7dc:	07f00d93          	li	s11,127
     7e0:	00e2c663          	blt	t0,a4,7ec <main+0x62c>
     7e4:	01871d93          	slli	s11,a4,0x18
     7e8:	418ddd93          	srai	s11,s11,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     7ec:	01b88023          	sb	s11,0(a7)
        for (uint32_t c = 0; c < ch; ++c)
     7f0:	00100793          	li	a5,1
     7f4:	0cf68e63          	beq	a3,a5,8d0 <main+0x710>
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     7f8:	00180583          	lb	a1,1(a6)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     7fc:	00000d93          	li	s11,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     800:	00459593          	slli	a1,a1,0x4
    const int32_t corrected = raw + q_bias[ch];
     804:	015585b3          	add	a1,a1,s5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     808:	03e58733          	mul	a4,a1,t5
     80c:	03e595b3          	mulh	a1,a1,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     810:	01c707b3          	add	a5,a4,t3
     814:	00e7b733          	sltu	a4,a5,a4
     818:	01f7d793          	srli	a5,a5,0x1f
     81c:	00b70733          	add	a4,a4,a1
     820:	00171713          	slli	a4,a4,0x1
     824:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     828:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     82c:	00f0f5b3          	and	a1,ra,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     830:	00a70733          	add	a4,a4,a0
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     834:	00b73733          	sltu	a4,a4,a1
     838:	4147d7b3          	sra	a5,a5,s4
     83c:	00f70733          	add	a4,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     840:	00074a63          	bltz	a4,854 <main+0x694>
     844:	07f00d93          	li	s11,127
     848:	00e2c663          	blt	t0,a4,854 <main+0x694>
     84c:	01871d93          	slli	s11,a4,0x18
     850:	418ddd93          	srai	s11,s11,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     854:	01b880a3          	sb	s11,1(a7)
        for (uint32_t c = 0; c < ch; ++c)
     858:	00200793          	li	a5,2
     85c:	06f68a63          	beq	a3,a5,8d0 <main+0x710>
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     860:	00280583          	lb	a1,2(a6)
    const int32_t corrected = raw + q_bias[ch];
     864:	03812783          	lw	a5,56(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     868:	02c12483          	lw	s1,44(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     86c:	00459593          	slli	a1,a1,0x4
    const int32_t corrected = raw + q_bias[ch];
     870:	00f585b3          	add	a1,a1,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     874:	03f58733          	mul	a4,a1,t6
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     878:	00000d93          	li	s11,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
     87c:	03f595b3          	mulh	a1,a1,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     880:	01c707b3          	add	a5,a4,t3
     884:	00e7b733          	sltu	a4,a5,a4
     888:	01f7d793          	srli	a5,a5,0x1f
     88c:	00b70733          	add	a4,a4,a1
     890:	00171713          	slli	a4,a4,0x1
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     894:	03012583          	lw	a1,48(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     898:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     89c:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     8a0:	00f5f5b3          	and	a1,a1,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     8a4:	00970733          	add	a4,a4,s1
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     8a8:	00b73733          	sltu	a4,a4,a1
     8ac:	03412583          	lw	a1,52(sp)
     8b0:	40b7d7b3          	sra	a5,a5,a1
     8b4:	00f70733          	add	a4,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     8b8:	00074a63          	bltz	a4,8cc <main+0x70c>
     8bc:	07f00d93          	li	s11,127
     8c0:	00e2c663          	blt	t0,a4,8cc <main+0x70c>
     8c4:	01871d93          	slli	s11,a4,0x18
     8c8:	418ddd93          	srai	s11,s11,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     8cc:	01b88123          	sb	s11,2(a7)
    for (uint32_t pos = 0; pos < len; ++pos) {
     8d0:	00130313          	addi	t1,t1,1
     8d4:	00d80833          	add	a6,a6,a3
     8d8:	00d888b3          	add	a7,a7,a3
     8dc:	eac36ae3          	bltu	t1,a2,790 <main+0x5d0>
     8e0:	04c12703          	lw	a4,76(sp)
     8e4:	05012583          	lw	a1,80(sp)
     8e8:	05412d83          	lw	s11,84(sp)
     8ec:	05812a83          	lw	s5,88(sp)
     8f0:	05c12783          	lw	a5,92(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     8f4:	b0002573          	csrr	a0,mcycle
        fill_i8(buf0.bytes, n, &rng);
        fill_qparams(ch, &rng);

        uint32_t t0 = cycle();
        preact_relu(buf0.bytes, buf_skip.bytes, len, ch);
        const uint32_t c_cpu = cycle() - t0;
     8f8:	40f507b3          	sub	a5,a0,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     8fc:	b0002873          	csrr	a6,mcycle
    if (ch == 1U) {
     900:	00100513          	li	a0,1
            regs[REG_QBIAS + c] = (uint32_t)q_bias[0];
     904:	04812f83          	lw	t6,72(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     908:	00080f13          	mv	t5,a6
    if (ch == 1U) {
     90c:	48a68463          	beq	a3,a0,d94 <main+0xbd4>
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     910:	000fa883          	lw	a7,0(t6)
     914:	f0000e37          	lui	t3,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     918:	f0000537          	lui	a0,0xf0000
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     91c:	411e2023          	sw	a7,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     920:	000ba883          	lw	a7,0(s7)
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     924:	f0000337          	lui	t1,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     928:	45152023          	sw	a7,1088(a0) # f0000440 <__crt0_stack_top+0x6fff0440>
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     92c:	000b2e83          	lw	t4,0(s6)
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     930:	f00008b7          	lui	a7,0xf0000
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     934:	41d00eb3          	neg	t4,t4
     938:	49d32023          	sw	t4,1152(t1) # f0000480 <__crt0_stack_top+0x6fff0480>
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     93c:	004fae83          	lw	t4,4(t6)
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     940:	f0000337          	lui	t1,0xf0000
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     944:	41d8a223          	sw	t4,1028(a7) # f0000404 <__crt0_stack_top+0x6fff0404>
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     948:	004bae83          	lw	t4,4(s7)
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     94c:	f00008b7          	lui	a7,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     950:	45d32223          	sw	t4,1092(t1) # f0000444 <__crt0_stack_top+0x6fff0444>
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     954:	004b2303          	lw	t1,4(s6)
        for (uint32_t c = 0; c < ch; ++c) {
     958:	00200e93          	li	t4,2
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     95c:	40600333          	neg	t1,t1
     960:	4868a223          	sw	t1,1156(a7) # f0000484 <__crt0_stack_top+0x6fff0484>
        for (uint32_t c = 0; c < ch; ++c) {
     964:	03d68463          	beq	a3,t4,98c <main+0x7cc>
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     968:	008fa503          	lw	a0,8(t6)
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     96c:	f0000337          	lui	t1,0xf0000
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     970:	40ae2423          	sw	a0,1032(t3)
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     974:	008ba883          	lw	a7,8(s7)
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     978:	f0000537          	lui	a0,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     97c:	45132423          	sw	a7,1096(t1) # f0000448 <__crt0_stack_top+0x6fff0448>
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     980:	008b2883          	lw	a7,8(s6)
     984:	411008b3          	neg	a7,a7
     988:	49152423          	sw	a7,1160(a0) # f0000488 <__crt0_stack_top+0x6fff0488>
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     98c:	007f0537          	lui	a0,0x7f0
     990:	4caca023          	sw	a0,1216(s9) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    const uint32_t full_words = total_bytes >> 2;
     994:	00275e93          	srli	t4,a4,0x2
    for (uint32_t w = 0; w < full_words; ++w) {
     998:	020e8863          	beqz	t4,9c8 <main+0x808>
     99c:	002e9e13          	slli	t3,t4,0x2
     9a0:	01cc0e33          	add	t3,s8,t3
     9a4:	000d0893          	mv	a7,s10
     9a8:	000c0513          	mv	a0,s8
        regs[REG_VEC_PREACT] = in->words[w];
     9ac:	00052303          	lw	t1,0(a0) # 7f0000 <__neorv32_ram_size+0x7e0000>
    for (uint32_t w = 0; w < full_words; ++w) {
     9b0:	00488893          	addi	a7,a7,4
     9b4:	00450513          	addi	a0,a0,4
        regs[REG_VEC_PREACT] = in->words[w];
     9b8:	106caa23          	sw	t1,276(s9)
        out->words[w] = regs[REG_VEC_PREACT];
     9bc:	114ca303          	lw	t1,276(s9)
     9c0:	fe68ae23          	sw	t1,-4(a7)
    for (uint32_t w = 0; w < full_words; ++w) {
     9c4:	feae14e3          	bne	t3,a0,9ac <main+0x7ec>
    const uint32_t rem = total_bytes & 3U;
     9c8:	00377893          	andi	a7,a4,3
    if (rem) {
     9cc:	3a088063          	beqz	a7,d6c <main+0xbac>
        regs[REG_VEC_PREACT] = in->words[full_words];
     9d0:	002e9513          	slli	a0,t4,0x2
     9d4:	00ac0533          	add	a0,s8,a0
     9d8:	00052303          	lw	t1,0(a0)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     9dc:	ffc77513          	andi	a0,a4,-4
     9e0:	00ad0533          	add	a0,s10,a0
        regs[REG_VEC_PREACT] = in->words[full_words];
     9e4:	106caa23          	sw	t1,276(s9)
        const uint32_t v = regs[REG_VEC_PREACT];
     9e8:	114ca303          	lw	t1,276(s9)
        for (uint32_t b = 0; b < rem; ++b)
     9ec:	00277e13          	andi	t3,a4,2
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     9f0:	00650023          	sb	t1,0(a0)
        for (uint32_t b = 0; b < rem; ++b)
     9f4:	000e0e63          	beqz	t3,a10 <main+0x850>
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     9f8:	00835e13          	srli	t3,t1,0x8
     9fc:	01c500a3          	sb	t3,1(a0)
        for (uint32_t b = 0; b < rem; ++b)
     a00:	00300e13          	li	t3,3
     a04:	01c89663          	bne	a7,t3,a10 <main+0x850>
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     a08:	01035313          	srli	t1,t1,0x10
     a0c:	00650123          	sb	t1,2(a0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a10:	b0002573          	csrr	a0,mcycle

        t0 = cycle();
        preact_relu_mmio_min(regs, &buf0, &buf_verify, len, ch);
        const uint32_t c_mmio = cycle() - t0;
     a14:	41050833          	sub	a6,a0,a6
    for (uint32_t i = 0; i < count; ++i)
     a18:	80001537          	lui	a0,0x80001
     a1c:	02850313          	addi	t1,a0,40 # 80001028 <buf_skip>
     a20:	00ed0eb3          	add	t4,s10,a4
    for (uint32_t w = 0; w < full_words; ++w) {
     a24:	000d0893          	mv	a7,s10
    uint32_t errors = 0;
     a28:	00000f93          	li	t6,0
        errors += a[i] != b[i];
     a2c:	00088503          	lb	a0,0(a7)
     a30:	00030e03          	lb	t3,0(t1)
    for (uint32_t i = 0; i < count; ++i)
     a34:	00188893          	addi	a7,a7,1
     a38:	00130313          	addi	t1,t1,1
        errors += a[i] != b[i];
     a3c:	41c50533          	sub	a0,a0,t3
     a40:	00a03533          	snez	a0,a0
     a44:	00af8fb3          	add	t6,t6,a0
    for (uint32_t i = 0; i < count; ++i)
     a48:	ffd892e3          	bne	a7,t4,a2c <main+0x86c>
     a4c:	04412503          	lw	a0,68(sp)
     a50:	01f50533          	add	a0,a0,t6
     a54:	04a12223          	sw	a0,68(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a58:	b0002e73          	csrr	t3,mcycle
    for (uint32_t c = 0; c < ch; ++c) {
     a5c:	08068263          	beqz	a3,ae0 <main+0x920>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a60:	04812283          	lw	t0,72(sp)
     a64:	f0000eb7          	lui	t4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a68:	f0000537          	lui	a0,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a6c:	0002a883          	lw	a7,0(t0)
    for (uint32_t c = 0; c < ch; ++c) {
     a70:	00100f13          	li	t5,1
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a74:	411ea023          	sw	a7,1024(t4) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a78:	000ba303          	lw	t1,0(s7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a7c:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a80:	44652023          	sw	t1,1088(a0) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a84:	000b2303          	lw	t1,0(s6)
     a88:	40600333          	neg	t1,t1
     a8c:	4868a023          	sw	t1,1152(a7) # f0000480 <__crt0_stack_top+0x6fff0480>
    for (uint32_t c = 0; c < ch; ++c) {
     a90:	05e68863          	beq	a3,t5,ae0 <main+0x920>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a94:	0042a883          	lw	a7,4(t0)
    for (uint32_t c = 0; c < ch; ++c) {
     a98:	00200f13          	li	t5,2
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a9c:	411ea223          	sw	a7,1028(t4)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     aa0:	004ba303          	lw	t1,4(s7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     aa4:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     aa8:	44652223          	sw	t1,1092(a0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     aac:	004b2303          	lw	t1,4(s6)
     ab0:	40600333          	neg	t1,t1
     ab4:	4868a223          	sw	t1,1156(a7) # f0000484 <__crt0_stack_top+0x6fff0484>
    for (uint32_t c = 0; c < ch; ++c) {
     ab8:	03e68463          	beq	a3,t5,ae0 <main+0x920>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     abc:	0082a503          	lw	a0,8(t0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ac0:	f0000337          	lui	t1,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ac4:	40aea423          	sw	a0,1032(t4)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ac8:	008ba883          	lw	a7,8(s7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     acc:	f0000537          	lui	a0,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ad0:	45132423          	sw	a7,1096(t1) # f0000448 <__crt0_stack_top+0x6fff0448>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     ad4:	008b2883          	lw	a7,8(s6)
     ad8:	411008b3          	neg	a7,a7
     adc:	49152423          	sw	a7,1160(a0) # f0000488 <__crt0_stack_top+0x6fff0488>
    return vdmem_exec_min(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
     ae0:	fff68513          	addi	a0,a3,-1
     ae4:	00153513          	seqz	a0,a0
     ae8:	00871893          	slli	a7,a4,0x8
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     aec:	007f0337          	lui	t1,0x7f0
    return vdmem_exec_min(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
     af0:	00351513          	slli	a0,a0,0x3
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     af4:	4c6ca023          	sw	t1,1216(s9)
    return vdmem_exec_min(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
     af8:	01156533          	or	a0,a0,a7
    __asm__ volatile ("fence" ::: "memory");
     afc:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     b00:	138ca023          	sw	s8,288(s9)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     b04:	13aca423          	sw	s10,296(s9)
    regs[REG_VDMEM_CTRL] = ctrl;
     b08:	12aca623          	sw	a0,300(s9)
    uint32_t polls = 0, status = 0;
     b0c:	00000313          	li	t1,0
     b10:	0080006f          	j	b18 <main+0x958>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     b14:	00088c63          	beqz	a7,b2c <main+0x96c>
        status = regs[REG_VDMEM_CTRL];
     b18:	12cca503          	lw	a0,300(s9)
        ++polls;
     b1c:	00130313          	addi	t1,t1,1 # 7f0001 <__neorv32_ram_size+0x7e0001>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     b20:	80030893          	addi	a7,t1,-2048
     b24:	00157513          	andi	a0,a0,1
     b28:	fe0506e3          	beqz	a0,b14 <main+0x954>
    __asm__ volatile ("fence" ::: "memory");
     b2c:	0ff0000f          	fence
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     b30:	b00028f3          	csrr	a7,mcycle
        const uint32_t err_mmio = bytes_diff(buf_verify.bytes, buf_skip.bytes, n);

        t0 = cycle();
        const uint32_t polls = preact_relu_dmem_min(regs, &buf0, &buf_verify, len, ch);
        const uint32_t c_dmem = cycle() - t0;
        const uint32_t core_dmem = regs[REG_VDMEM_CYCLES];
     b34:	f0000eb7          	lui	t4,0xf0000
     b38:	130ea383          	lw	t2,304(t4) # f0000130 <__crt0_stack_top+0x6fff0130>
    uint32_t hash = UINT32_C(2166136261);
     b3c:	811ca537          	lui	a0,0x811ca
        const uint32_t c_dmem = cycle() - t0;
     b40:	41c888b3          	sub	a7,a7,t3
    uint32_t errors = 0;
     b44:	00000293          	li	t0,0
    uint32_t hash = UINT32_C(2166136261);
     b48:	dc550513          	addi	a0,a0,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    for (uint32_t i = 0; i < count; ++i)
     b4c:	06070663          	beqz	a4,bb8 <main+0x9f8>
     b50:	80001537          	lui	a0,0x80001
     b54:	02850e93          	addi	t4,a0,40 # 80001028 <buf_skip>
     b58:	00ed00b3          	add	ra,s10,a4
     b5c:	02850f13          	addi	t5,a0,40
     b60:	000d0e13          	mv	t3,s10
        errors += a[i] != b[i];
     b64:	000e0503          	lb	a0,0(t3)
     b68:	000f0403          	lb	s0,0(t5)
    for (uint32_t i = 0; i < count; ++i)
     b6c:	001e0e13          	addi	t3,t3,1
     b70:	001f0f13          	addi	t5,t5,1
        errors += a[i] != b[i];
     b74:	40850533          	sub	a0,a0,s0
     b78:	00a03533          	snez	a0,a0
     b7c:	00a282b3          	add	t0,t0,a0
    for (uint32_t i = 0; i < count; ++i)
     b80:	fe1e12e3          	bne	t3,ra,b64 <main+0x9a4>
    uint32_t hash = UINT32_C(2166136261);
     b84:	811ca537          	lui	a0,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     b88:	01000f37          	lui	t5,0x1000
     b8c:	01d700b3          	add	ra,a4,t4
    uint32_t hash = UINT32_C(2166136261);
     b90:	dc550513          	addi	a0,a0,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     b94:	193f0f13          	addi	t5,t5,403 # 1000193 <__neorv32_ram_size+0xff0193>
     b98:	000ece03          	lbu	t3,0(t4)
    for (uint32_t i = 0; i < count; ++i)
     b9c:	001e8e93          	addi	t4,t4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     ba0:	00ae4533          	xor	a0,t3,a0
     ba4:	03e50533          	mul	a0,a0,t5
    for (uint32_t i = 0; i < count; ++i)
     ba8:	ffd098e3          	bne	ra,t4,b98 <main+0x9d8>

        const uint32_t mmio_r = words, mmio_w = 7U + words;
        const uint32_t dmem_r = polls, dmem_w = (3U * ch + 1U) + 3U;
        exp_r += mmio_r + dmem_r + 1U;
        exp_w += mmio_w + dmem_w;
        total_err += err_mmio + err_dmem;
     bac:	04412e03          	lw	t3,68(sp)
     bb0:	005e0e33          	add	t3,t3,t0
     bb4:	05c12223          	sw	t3,68(sp)
        const uint32_t mmio_r = words, mmio_w = 7U + words;
     bb8:	03c12e03          	lw	t3,60(sp)
     bbc:	04012f03          	lw	t5,64(sp)
        const uint32_t dmem_r = polls, dmem_w = (3U * ch + 1U) + 3U;
     bc0:	00169093          	slli	ra,a3,0x1
     bc4:	00d080b3          	add	ra,ra,a3
     bc8:	001e0e13          	addi	t3,t3,1
     bcc:	00408093          	addi	ra,ra,4
     bd0:	00be0e33          	add	t3,t3,a1
        const uint32_t mmio_r = words, mmio_w = 7U + words;
     bd4:	00758e93          	addi	t4,a1,7
        exp_r += mmio_r + dmem_r + 1U;
     bd8:	01e08f33          	add	t5,ra,t5
        LOG("AFIB_SWEEP,preact_relu,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     bdc:	00612623          	sw	t1,12(sp)
     be0:	00b12223          	sw	a1,4(sp)
        exp_r += mmio_r + dmem_r + 1U;
     be4:	006e0333          	add	t1,t3,t1
        LOG("AFIB_SWEEP,preact_relu,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     be8:	000025b7          	lui	a1,0x2
     bec:	00a12e23          	sw	a0,28(sp)
        exp_r += mmio_r + dmem_r + 1U;
     bf0:	02612e23          	sw	t1,60(sp)
        LOG("AFIB_SWEEP,preact_relu,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     bf4:	00512c23          	sw	t0,24(sp)
        exp_w += mmio_w + dmem_w;
     bf8:	01df0333          	add	t1,t5,t4
        LOG("AFIB_SWEEP,preact_relu,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     bfc:	01f12a23          	sw	t6,20(sp)
     c00:	00112823          	sw	ra,16(sp)
     c04:	01d12423          	sw	t4,8(sp)
     c08:	00712023          	sw	t2,0(sp)
     c0c:	e0058593          	addi	a1,a1,-512 # 1e00 <__fini_array_end+0x48>
     c10:	fff50537          	lui	a0,0xfff50
        exp_w += mmio_w + dmem_w;
     c14:	04612023          	sw	t1,64(sp)
        LOG("AFIB_SWEEP,preact_relu,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     c18:	0d8010ef          	jal	1cf0 <neorv32_uart_printf>
    for (uint32_t i = 0; i < sizeof(pa_shapes) / sizeof(pa_shapes[0]); ++i) {
     c1c:	000027b7          	lui	a5,0x2
     c20:	008a8a93          	addi	s5,s5,8
     c24:	25878793          	addi	a5,a5,600 # 2258 <res_shapes.1>
     c28:	98fa98e3          	bne	s5,a5,5b8 <main+0x3f8>
            len, ch, n, c_cpu, c_mmio, c_dmem, core_dmem,
            mmio_r, mmio_w, dmem_r, dmem_w, err_mmio, err_dmem, h);
    }

    LOG("AFIB_SWEEP_TOTAL,%u,%u,%u\n", exp_r, exp_w, total_err);
     c2c:	04412403          	lw	s0,68(sp)
     c30:	04012683          	lw	a3,64(sp)
     c34:	03c12603          	lw	a2,60(sp)
     c38:	000025b7          	lui	a1,0x2
     c3c:	00040713          	mv	a4,s0
     c40:	e4458593          	addi	a1,a1,-444 # 1e44 <__fini_array_end+0x8c>
     c44:	fff50537          	lui	a0,0xfff50
     c48:	0a8010ef          	jal	1cf0 <neorv32_uart_printf>
    LOG("END_AFIB_SWEEP\n");
     c4c:	000025b7          	lui	a1,0x2
     c50:	fff50537          	lui	a0,0xfff50
     c54:	e6058593          	addi	a1,a1,-416 # 1e60 <__fini_array_end+0xa8>
     c58:	098010ef          	jal	1cf0 <neorv32_uart_printf>
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
     c5c:	09c12083          	lw	ra,156(sp)
    return total_err != 0U;
     c60:	00803533          	snez	a0,s0
}
     c64:	09812403          	lw	s0,152(sp)
     c68:	09412483          	lw	s1,148(sp)
     c6c:	09012903          	lw	s2,144(sp)
     c70:	08c12983          	lw	s3,140(sp)
     c74:	08812a03          	lw	s4,136(sp)
     c78:	08412a83          	lw	s5,132(sp)
     c7c:	08012b03          	lw	s6,128(sp)
     c80:	07c12b83          	lw	s7,124(sp)
     c84:	07812c03          	lw	s8,120(sp)
     c88:	07412c83          	lw	s9,116(sp)
     c8c:	07012d03          	lw	s10,112(sp)
     c90:	06c12d83          	lw	s11,108(sp)
     c94:	0a010113          	addi	sp,sp,160
     c98:	00008067          	ret
        if (!(len == 65U && ch == 16U)) rng = local_rng;
     c9c:	01000593          	li	a1,16
     ca0:	e6b69263          	bne	a3,a1,304 <main+0x144>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     ca4:	b0002b73          	csrr	s6,mcycle
     ca8:	000b0793          	mv	a5,s6
    const uint32_t full_words = count >> 2;
     cac:	00275f93          	srli	t6,a4,0x2
    for (uint32_t i = 0; i < count; ++i) {
     cb0:	e6071463          	bnez	a4,318 <main+0x158>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     cb4:	b00025f3          	csrr	a1,mcycle
        const uint32_t c_cpu = cycle() - t0;
     cb8:	40f587b3          	sub	a5,a1,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     cbc:	b00025f3          	csrr	a1,mcycle
     cc0:	b0002873          	csrr	a6,mcycle
    uint32_t errors = 0;
     cc4:	00000e93          	li	t4,0
        const uint32_t c_mmio = cycle() - t0;
     cc8:	40b80833          	sub	a6,a6,a1
    for (uint32_t i = 0; i < count; ++i)
     ccc:	f98ff06f          	j	464 <main+0x2a4>
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     cd0:	00b606b3          	add	a3,a2,a1
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     cd4:	00de0023          	sb	a3,0(t3)
    for (uint32_t i = 0; i < count; ++i) {
     cd8:	00188893          	addi	a7,a7,1
     cdc:	00130313          	addi	t1,t1,1
     ce0:	001e0e13          	addi	t3,t3,1
     ce4:	e5139e63          	bne	t2,a7,340 <main+0x180>
     ce8:	02c12603          	lw	a2,44(sp)
     cec:	03012683          	lw	a3,48(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     cf0:	b00027f3          	csrr	a5,mcycle
        const uint32_t c_cpu = cycle() - t0;
     cf4:	416787b3          	sub	a5,a5,s6
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     cf8:	b0002873          	csrr	a6,mcycle
    for (uint32_t w = 0; w < full_words; ++w) {
     cfc:	ee0f9263          	bnez	t6,3e0 <main+0x220>
    const uint32_t rem = count & 3U;
     d00:	00070513          	mv	a0,a4
        regs[REG_VEC_A] = a->words[full_words];
     d04:	002f9f93          	slli	t6,t6,0x2
     d08:	01fc05b3          	add	a1,s8,t6
     d0c:	0005a883          	lw	a7,0(a1)
        regs[REG_VEC_B] = b->words[full_words];
     d10:	01f98fb3          	add	t6,s3,t6
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     d14:	ffc77593          	andi	a1,a4,-4
        regs[REG_VEC_A] = a->words[full_words];
     d18:	11142023          	sw	a7,256(s0)
        regs[REG_VEC_B] = b->words[full_words];
     d1c:	000fa883          	lw	a7,0(t6)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     d20:	00bd05b3          	add	a1,s10,a1
        for (uint32_t k = 0; k < rem; ++k)
     d24:	00100313          	li	t1,1
        regs[REG_VEC_B] = b->words[full_words];
     d28:	11142223          	sw	a7,260(s0)
        const uint32_t v = regs[REG_VEC_B];
     d2c:	10442883          	lw	a7,260(s0)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     d30:	01158023          	sb	a7,0(a1)
        for (uint32_t k = 0; k < rem; ++k)
     d34:	ee650863          	beq	a0,t1,424 <main+0x264>
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     d38:	0088d313          	srli	t1,a7,0x8
     d3c:	006580a3          	sb	t1,1(a1)
        for (uint32_t k = 0; k < rem; ++k)
     d40:	00300313          	li	t1,3
     d44:	ee651063          	bne	a0,t1,424 <main+0x264>
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     d48:	0108d893          	srli	a7,a7,0x10
     d4c:	01158123          	sb	a7,2(a1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d50:	ed4ff06f          	j	424 <main+0x264>
     d54:	b00027f3          	csrr	a5,mcycle
     d58:	b0002573          	csrr	a0,mcycle
        const uint32_t c_cpu = cycle() - t0;
     d5c:	40f507b3          	sub	a5,a0,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d60:	b0002f73          	csrr	t5,mcycle
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     d64:	007f0537          	lui	a0,0x7f0
     d68:	4caca023          	sw	a0,1216(s9)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d6c:	b0002873          	csrr	a6,mcycle
    uint32_t errors = 0;
     d70:	00000f93          	li	t6,0
        const uint32_t c_mmio = cycle() - t0;
     d74:	41e80833          	sub	a6,a6,t5
    for (uint32_t i = 0; i < count; ++i)
     d78:	ca0710e3          	bnez	a4,a18 <main+0x858>
     d7c:	cddff06f          	j	a58 <main+0x898>
        uint32_t local_rng = (len == 65U && ch == 16U) ? UINT32_C(0x73000004) : rng;
     d80:	01000793          	li	a5,16
     d84:	06f68263          	beq	a3,a5,de8 <main+0xc28>
    for (uint32_t i = 0; i < count; ++i)
     d88:	03412783          	lw	a5,52(sp)
     d8c:	d0071463          	bnez	a4,294 <main+0xd4>
     d90:	d74ff06f          	j	304 <main+0x144>
            regs[REG_QBIAS + c] = (uint32_t)q_bias[0];
     d94:	000fa503          	lw	a0,0(t6)
     d98:	f0000e37          	lui	t3,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[0];
     d9c:	f0000337          	lui	t1,0xf0000
            regs[REG_QBIAS + c] = (uint32_t)q_bias[0];
     da0:	40ae2023          	sw	a0,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
            regs[REG_QMULT + c] = (uint32_t)q_mult[0];
     da4:	000ba503          	lw	a0,0(s7)
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[0]);
     da8:	f00008b7          	lui	a7,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[0];
     dac:	44a32023          	sw	a0,1088(t1) # f0000440 <__crt0_stack_top+0x6fff0440>
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[0]);
     db0:	000b2e83          	lw	t4,0(s6)
            regs[REG_QBIAS + c] = (uint32_t)q_bias[0];
     db4:	f0000537          	lui	a0,0xf0000
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[0]);
     db8:	41d00eb3          	neg	t4,t4
     dbc:	49d8a023          	sw	t4,1152(a7) # f0000480 <__crt0_stack_top+0x6fff0480>
            regs[REG_QBIAS + c] = (uint32_t)q_bias[0];
     dc0:	000fae83          	lw	t4,0(t6)
            regs[REG_QMULT + c] = (uint32_t)q_mult[0];
     dc4:	f00008b7          	lui	a7,0xf0000
            regs[REG_QBIAS + c] = (uint32_t)q_bias[0];
     dc8:	41d52223          	sw	t4,1028(a0) # f0000404 <__crt0_stack_top+0x6fff0404>
            regs[REG_QMULT + c] = (uint32_t)q_mult[0];
     dcc:	000bae83          	lw	t4,0(s7)
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[0]);
     dd0:	f0000537          	lui	a0,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[0];
     dd4:	45d8a223          	sw	t4,1092(a7) # f0000444 <__crt0_stack_top+0x6fff0444>
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[0]);
     dd8:	000b2883          	lw	a7,0(s6)
     ddc:	411008b3          	neg	a7,a7
     de0:	49152223          	sw	a7,1156(a0) # f0000484 <__crt0_stack_top+0x6fff0484>
        for (uint32_t c = 0; c < 2U; ++c) {
     de4:	ba9ff06f          	j	98c <main+0x7cc>
        uint32_t local_rng = (len == 65U && ch == 16U) ? UINT32_C(0x73000004) : rng;
     de8:	730007b7          	lui	a5,0x73000
     dec:	00478793          	addi	a5,a5,4 # 73000004 <__neorv32_ram_size+0x72ff0004>
     df0:	ca4ff06f          	j	294 <main+0xd4>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     df4:	b00027f3          	csrr	a5,mcycle
     df8:	b00025f3          	csrr	a1,mcycle
        const uint32_t c_cpu = cycle() - t0;
     dfc:	40f587b3          	sub	a5,a1,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     e00:	b00025f3          	csrr	a1,mcycle
     e04:	b0002873          	csrr	a6,mcycle
    uint32_t errors = 0;
     e08:	00000e93          	li	t4,0
        const uint32_t c_mmio = cycle() - t0;
     e0c:	40b80833          	sub	a6,a6,a1
    for (uint32_t i = 0; i < count; ++i)
     e10:	e54ff06f          	j	464 <main+0x2a4>

00000e14 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     e14:	000027b7          	lui	a5,0x2
     e18:	e7078793          	addi	a5,a5,-400 # 1e70 <__fini_array_end+0xb8>
     e1c:	0047a683          	lw	a3,4(a5)
     e20:	0087a703          	lw	a4,8(a5)
     e24:	0007a803          	lw	a6,0(a5)
     e28:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     e2c:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     e30:	00d12823          	sw	a3,16(sp)
     e34:	00e12a23          	sw	a4,20(sp)
     e38:	00f12c23          	sw	a5,24(sp)
     e3c:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     e40:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     e44:	ffe60693          	addi	a3,a2,-2
     e48:	00e00793          	li	a5,14
    tmp[i] = 0;
     e4c:	02012023          	sw	zero,32(sp)
     e50:	02012223          	sw	zero,36(sp)
     e54:	02012423          	sw	zero,40(sp)
     e58:	02012623          	sw	zero,44(sp)
     e5c:	02012823          	sw	zero,48(sp)
     e60:	02012a23          	sw	zero,52(sp)
     e64:	02012c23          	sw	zero,56(sp)
     e68:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
     e6c:	03f10713          	addi	a4,sp,63
     e70:	04d7e463          	bltu	a5,a3,eb8 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     e74:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     e78:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     e7c:	00058693          	mv	a3,a1
     e80:	04078793          	addi	a5,a5,64
     e84:	002787b3          	add	a5,a5,sp
     e88:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
     e8c:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     e90:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     e94:	fec6f0e3          	bgeu	a3,a2,e74 <neorv32_aux_itoa+0x60>
     e98:	01c10793          	addi	a5,sp,28
     e9c:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     ea0:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     ea4:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     ea8:	00070663          	beqz	a4,eb4 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
     eac:	00e50023          	sb	a4,0(a0)
      buffer++;
     eb0:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     eb4:	fef696e3          	bne	a3,a5,ea0 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
     eb8:	00050023          	sb	zero,0(a0)
}
     ebc:	04010113          	addi	sp,sp,64
     ec0:	00008067          	ret

00000ec4 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     ec4:	34011073          	csrw	mscratch,sp
     ec8:	f8010113          	addi	sp,sp,-128
     ecc:	00112223          	sw	ra,4(sp)
     ed0:	340110f3          	csrrw	ra,mscratch,sp
     ed4:	00112423          	sw	ra,8(sp)
     ed8:	00312623          	sw	gp,12(sp)
     edc:	00412823          	sw	tp,16(sp)
     ee0:	00512a23          	sw	t0,20(sp)
     ee4:	00612c23          	sw	t1,24(sp)
     ee8:	00712e23          	sw	t2,28(sp)
     eec:	02812023          	sw	s0,32(sp)
     ef0:	02912223          	sw	s1,36(sp)
     ef4:	02a12423          	sw	a0,40(sp)
     ef8:	02b12623          	sw	a1,44(sp)
     efc:	02c12823          	sw	a2,48(sp)
     f00:	02d12a23          	sw	a3,52(sp)
     f04:	02e12c23          	sw	a4,56(sp)
     f08:	02f12e23          	sw	a5,60(sp)
     f0c:	05012023          	sw	a6,64(sp)
     f10:	05112223          	sw	a7,68(sp)
     f14:	05212423          	sw	s2,72(sp)
     f18:	05312623          	sw	s3,76(sp)
     f1c:	05412823          	sw	s4,80(sp)
     f20:	05512a23          	sw	s5,84(sp)
     f24:	05612c23          	sw	s6,88(sp)
     f28:	05712e23          	sw	s7,92(sp)
     f2c:	07812023          	sw	s8,96(sp)
     f30:	07912223          	sw	s9,100(sp)
     f34:	07a12423          	sw	s10,104(sp)
     f38:	07b12623          	sw	s11,108(sp)
     f3c:	07c12823          	sw	t3,112(sp)
     f40:	07d12a23          	sw	t4,116(sp)
     f44:	07e12c23          	sw	t5,120(sp)
     f48:	07f12e23          	sw	t6,124(sp)
     f4c:	34202573          	csrr	a0,mcause
     f50:	01855593          	srli	a1,a0,0x18
     f54:	01f57613          	andi	a2,a0,31
     f58:	00261613          	slli	a2,a2,0x2
     f5c:	00b60633          	add	a2,a2,a1
     f60:	80003517          	auipc	a0,0x80003
     f64:	0d450513          	addi	a0,a0,212 # 80004034 <__neorv32_rte_vector_lut>
     f68:	00a60633          	add	a2,a2,a0
     f6c:	00062603          	lw	a2,0(a2)
     f70:	000600e7          	jalr	a2
     f74:	34202573          	csrr	a0,mcause
     f78:	00054c63          	bltz	a0,f90 <__neorv32_rte_core+0xcc>
     f7c:	00100593          	li	a1,1
     f80:	00b50863          	beq	a0,a1,f90 <__neorv32_rte_core+0xcc>
     f84:	341025f3          	csrr	a1,mepc
     f88:	00458513          	addi	a0,a1,4
     f8c:	34151073          	csrw	mepc,a0
     f90:	00412083          	lw	ra,4(sp)
     f94:	00c12183          	lw	gp,12(sp)
     f98:	01012203          	lw	tp,16(sp)
     f9c:	01412283          	lw	t0,20(sp)
     fa0:	01812303          	lw	t1,24(sp)
     fa4:	01c12383          	lw	t2,28(sp)
     fa8:	02012403          	lw	s0,32(sp)
     fac:	02412483          	lw	s1,36(sp)
     fb0:	02812503          	lw	a0,40(sp)
     fb4:	02c12583          	lw	a1,44(sp)
     fb8:	03012603          	lw	a2,48(sp)
     fbc:	03412683          	lw	a3,52(sp)
     fc0:	03812703          	lw	a4,56(sp)
     fc4:	03c12783          	lw	a5,60(sp)
     fc8:	04012803          	lw	a6,64(sp)
     fcc:	04412883          	lw	a7,68(sp)
     fd0:	04812903          	lw	s2,72(sp)
     fd4:	04c12983          	lw	s3,76(sp)
     fd8:	05012a03          	lw	s4,80(sp)
     fdc:	05412a83          	lw	s5,84(sp)
     fe0:	05812b03          	lw	s6,88(sp)
     fe4:	05c12b83          	lw	s7,92(sp)
     fe8:	06012c03          	lw	s8,96(sp)
     fec:	06412c83          	lw	s9,100(sp)
     ff0:	06812d03          	lw	s10,104(sp)
     ff4:	06c12d83          	lw	s11,108(sp)
     ff8:	07012e03          	lw	t3,112(sp)
     ffc:	07412e83          	lw	t4,116(sp)
    1000:	07812f03          	lw	t5,120(sp)
    1004:	07c12f83          	lw	t6,124(sp)
    1008:	00812103          	lw	sp,8(sp)
    100c:	30200073          	mret

00001010 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1010:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1014:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1018:	02112e23          	sw	ra,60(sp)
    101c:	02912a23          	sw	s1,52(sp)
    1020:	03212823          	sw	s2,48(sp)
    1024:	03312623          	sw	s3,44(sp)
    1028:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    102c:	00d000ef          	jal	1838 <neorv32_uart_available>
    1030:	0c051463          	bnez	a0,10f8 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1034:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1038:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    103c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1040:	08078e63          	beqz	a5,10dc <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1044:	7f4000ef          	jal	1838 <neorv32_uart_available>
    1048:	0c051263          	bnez	a0,110c <__neorv32_rte_panic+0xfc>
    104c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1050:	00b7d713          	srli	a4,a5,0xb
    1054:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1058:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    105c:	04070263          	beqz	a4,10a0 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1060:	7d8000ef          	jal	1838 <neorv32_uart_available>
    1064:	0a051e63          	bnez	a0,1120 <__neorv32_rte_panic+0x110>
    1068:	34202973          	csrr	s2,mcause
  switch (cause) {
    106c:	00b00793          	li	a5,11
    1070:	0527fa63          	bgeu	a5,s2,10c4 <__neorv32_rte_panic+0xb4>
    1074:	800007b7          	lui	a5,0x80000
    1078:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    107c:	00f907b3          	add	a5,s2,a5
    1080:	01c00713          	li	a4,28
    1084:	0af76863          	bltu	a4,a5,1134 <__neorv32_rte_panic+0x124>
    1088:	00002737          	lui	a4,0x2
    108c:	00279793          	slli	a5,a5,0x2
    1090:	31870713          	addi	a4,a4,792 # 2318 <res_shapes.1+0xc0>
    1094:	00e787b3          	add	a5,a5,a4
    1098:	0007a783          	lw	a5,0(a5)
    109c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10a0:	798000ef          	jal	1838 <neorv32_uart_available>
    10a4:	fc0502e3          	beqz	a0,1068 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    10a8:	000025b7          	lui	a1,0x2
    10ac:	eb458593          	addi	a1,a1,-332 # 1eb4 <__fini_array_end+0xfc>
    10b0:	fff50537          	lui	a0,0xfff50
    10b4:	06d000ef          	jal	1920 <neorv32_uart_puts>
    10b8:	34202973          	csrr	s2,mcause
  switch (cause) {
    10bc:	00b00793          	li	a5,11
    10c0:	fb27eae3          	bltu	a5,s2,1074 <__neorv32_rte_panic+0x64>
    10c4:	00002737          	lui	a4,0x2
    10c8:	00291793          	slli	a5,s2,0x2
    10cc:	38c70713          	addi	a4,a4,908 # 238c <res_shapes.1+0x134>
    10d0:	00e787b3          	add	a5,a5,a4
    10d4:	0007a783          	lw	a5,0(a5)
    10d8:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10dc:	75c000ef          	jal	1838 <neorv32_uart_available>
    10e0:	f60506e3          	beqz	a0,104c <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    10e4:	000025b7          	lui	a1,0x2
    10e8:	ea858593          	addi	a1,a1,-344 # 1ea8 <__fini_array_end+0xf0>
    10ec:	fff50537          	lui	a0,0xfff50
    10f0:	031000ef          	jal	1920 <neorv32_uart_puts>
}
    10f4:	f59ff06f          	j	104c <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    10f8:	000025b7          	lui	a1,0x2
    10fc:	e8458593          	addi	a1,a1,-380 # 1e84 <__fini_array_end+0xcc>
    1100:	fff50537          	lui	a0,0xfff50
    1104:	01d000ef          	jal	1920 <neorv32_uart_puts>
}
    1108:	f2dff06f          	j	1034 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    110c:	000025b7          	lui	a1,0x2
    1110:	ea058593          	addi	a1,a1,-352 # 1ea0 <__fini_array_end+0xe8>
    1114:	fff50537          	lui	a0,0xfff50
    1118:	009000ef          	jal	1920 <neorv32_uart_puts>
}
    111c:	f31ff06f          	j	104c <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1120:	000025b7          	lui	a1,0x2
    1124:	eb058593          	addi	a1,a1,-336 # 1eb0 <__fini_array_end+0xf8>
    1128:	fff50537          	lui	a0,0xfff50
    112c:	7f4000ef          	jal	1920 <neorv32_uart_puts>
}
    1130:	f39ff06f          	j	1068 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1134:	fff50537          	lui	a0,0xfff50
    1138:	700000ef          	jal	1838 <neorv32_uart_available>
    113c:	64051863          	bnez	a0,178c <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    1140:	000024b7          	lui	s1,0x2
    1144:	19448493          	addi	s1,s1,404 # 2194 <__fini_array_end+0x3dc>
    1148:	0004a583          	lw	a1,0(s1)
    114c:	0044a603          	lw	a2,4(s1)
    1150:	0084a683          	lw	a3,8(s1)
    1154:	00c4a703          	lw	a4,12(s1)
    1158:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    115c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1160:	00b12623          	sw	a1,12(sp)
    1164:	00c12823          	sw	a2,16(sp)
    1168:	00d12a23          	sw	a3,20(sp)
    116c:	00e12c23          	sw	a4,24(sp)
    1170:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1174:	6c4000ef          	jal	1838 <neorv32_uart_available>
    1178:	50051c63          	bnez	a0,1690 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    117c:	00100993          	li	s3,1
    1180:	0480006f          	j	11c8 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1184:	fff50537          	lui	a0,0xfff50
    1188:	000024b7          	lui	s1,0x2
    118c:	6ac000ef          	jal	1838 <neorv32_uart_available>
    1190:	19448493          	addi	s1,s1,404 # 2194 <__fini_array_end+0x3dc>
    1194:	fe0504e3          	beqz	a0,117c <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1198:	000025b7          	lui	a1,0x2
    119c:	ee858593          	addi	a1,a1,-280 # 1ee8 <__fini_array_end+0x130>
    11a0:	fff50537          	lui	a0,0xfff50
    11a4:	77c000ef          	jal	1920 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    11a8:	00100993          	li	s3,1
    11ac:	01c0006f          	j	11c8 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11b0:	fff50537          	lui	a0,0xfff50
    11b4:	684000ef          	jal	1838 <neorv32_uart_available>
    11b8:	5e051463          	bnez	a0,17a0 <__neorv32_rte_panic_halt+0x4a8>
    11bc:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
    11c0:	00000993          	li	s3,0
    11c4:	19448493          	addi	s1,s1,404 # 2194 <__fini_array_end+0x3dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11c8:	fff50537          	lui	a0,0xfff50
    11cc:	66c000ef          	jal	1838 <neorv32_uart_available>
    11d0:	58051063          	bnez	a0,1750 <__neorv32_rte_panic_halt+0x458>
    11d4:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    11d8:	0004a583          	lw	a1,0(s1)
    11dc:	0044a603          	lw	a2,4(s1)
    11e0:	0084a683          	lw	a3,8(s1)
    11e4:	00c4a703          	lw	a4,12(s1)
    11e8:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11ec:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    11f0:	00b12623          	sw	a1,12(sp)
    11f4:	00c12823          	sw	a2,16(sp)
    11f8:	00d12a23          	sw	a3,20(sp)
    11fc:	00e12c23          	sw	a4,24(sp)
    1200:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1204:	634000ef          	jal	1838 <neorv32_uart_available>
    1208:	4e051863          	bnez	a0,16f8 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    120c:	fff50537          	lui	a0,0xfff50
    1210:	628000ef          	jal	1838 <neorv32_uart_available>
    1214:	4c051863          	bnez	a0,16e4 <__neorv32_rte_panic_halt+0x3ec>
    1218:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    121c:	0004a583          	lw	a1,0(s1)
    1220:	0044a603          	lw	a2,4(s1)
    1224:	0084a683          	lw	a3,8(s1)
    1228:	00c4a703          	lw	a4,12(s1)
    122c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1230:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1234:	00b12623          	sw	a1,12(sp)
    1238:	00c12823          	sw	a2,16(sp)
    123c:	00d12a23          	sw	a3,20(sp)
    1240:	00e12c23          	sw	a4,24(sp)
    1244:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1248:	5f0000ef          	jal	1838 <neorv32_uart_available>
    124c:	02051a63          	bnez	a0,1280 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    1250:	08094063          	bltz	s2,12d0 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    1254:	08099c63          	bnez	s3,12ec <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1258:	fff50537          	lui	a0,0xfff50
    125c:	5dc000ef          	jal	1838 <neorv32_uart_available>
    1260:	0a051663          	bnez	a0,130c <__neorv32_rte_panic_halt+0x14>
}
    1264:	03c12083          	lw	ra,60(sp)
    1268:	03412483          	lw	s1,52(sp)
    126c:	03012903          	lw	s2,48(sp)
    1270:	02c12983          	lw	s3,44(sp)
    1274:	02812a03          	lw	s4,40(sp)
    1278:	04010113          	addi	sp,sp,64
    127c:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1280:	03000593          	li	a1,48
    1284:	fff50537          	lui	a0,0xfff50
    1288:	02812c23          	sw	s0,56(sp)
    128c:	680000ef          	jal	190c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1290:	07800593          	li	a1,120
    1294:	fff50537          	lui	a0,0xfff50
    1298:	674000ef          	jal	190c <neorv32_uart_putc>
    129c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    12a0:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    12a4:	008a57b3          	srl	a5,s4,s0
    12a8:	00f7f793          	andi	a5,a5,15
    12ac:	02078793          	addi	a5,a5,32
    12b0:	002787b3          	add	a5,a5,sp
    12b4:	fec7c583          	lbu	a1,-20(a5)
    12b8:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    12bc:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    12c0:	64c000ef          	jal	190c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    12c4:	fe9410e3          	bne	s0,s1,12a4 <__neorv32_rte_panic+0x294>
    12c8:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    12cc:	f80954e3          	bgez	s2,1254 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12d0:	fff50537          	lui	a0,0xfff50
    12d4:	564000ef          	jal	1838 <neorv32_uart_available>
    12d8:	4a051063          	bnez	a0,1778 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    12dc:	00100793          	li	a5,1
    12e0:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    12e4:	3047b073          	csrc	mie,a5
  if (fatal) {
    12e8:	f60988e3          	beqz	s3,1258 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12ec:	fff50537          	lui	a0,0xfff50
    12f0:	548000ef          	jal	1838 <neorv32_uart_available>
    12f4:	46051863          	bnez	a0,1764 <__neorv32_rte_panic_halt+0x46c>

000012f8 <__neorv32_rte_panic_halt>:
    asm volatile (
    12f8:	10500073          	wfi
    12fc:	ffdff06f          	j	12f8 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1300:	fff50537          	lui	a0,0xfff50
    1304:	534000ef          	jal	1838 <neorv32_uart_available>
    1308:	f4050ee3          	beqz	a0,1264 <__neorv32_rte_panic+0x254>
}
    130c:	03c12083          	lw	ra,60(sp)
    1310:	03412483          	lw	s1,52(sp)
    1314:	03012903          	lw	s2,48(sp)
    1318:	02c12983          	lw	s3,44(sp)
    131c:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1320:	000025b7          	lui	a1,0x2
    1324:	17858593          	addi	a1,a1,376 # 2178 <__fini_array_end+0x3c0>
    1328:	fff50537          	lui	a0,0xfff50
}
    132c:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1330:	5f00006f          	j	1920 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1334:	fff50537          	lui	a0,0xfff50
    1338:	500000ef          	jal	1838 <neorv32_uart_available>
    133c:	46051c63          	bnez	a0,17b4 <__neorv32_rte_panic_halt+0x4bc>
    1340:	000024b7          	lui	s1,0x2
    1344:	19448493          	addi	s1,s1,404 # 2194 <__fini_array_end+0x3dc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1348:	00100993          	li	s3,1
    134c:	e7dff06f          	j	11c8 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1350:	fff50537          	lui	a0,0xfff50
    1354:	4e4000ef          	jal	1838 <neorv32_uart_available>
    1358:	e60502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    135c:	000025b7          	lui	a1,0x2
    1360:	f4c58593          	addi	a1,a1,-180 # 1f4c <__fini_array_end+0x194>
    1364:	fff50537          	lui	a0,0xfff50
    1368:	5b8000ef          	jal	1920 <neorv32_uart_puts>
}
    136c:	e51ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1370:	fff50537          	lui	a0,0xfff50
    1374:	4c4000ef          	jal	1838 <neorv32_uart_available>
    1378:	e40502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    137c:	000025b7          	lui	a1,0x2
    1380:	f6858593          	addi	a1,a1,-152 # 1f68 <__fini_array_end+0x1b0>
    1384:	fff50537          	lui	a0,0xfff50
    1388:	598000ef          	jal	1920 <neorv32_uart_puts>
}
    138c:	e31ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1390:	fff50537          	lui	a0,0xfff50
    1394:	4a4000ef          	jal	1838 <neorv32_uart_available>
    1398:	e20502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    139c:	000025b7          	lui	a1,0x2
    13a0:	f7c58593          	addi	a1,a1,-132 # 1f7c <__fini_array_end+0x1c4>
    13a4:	fff50537          	lui	a0,0xfff50
    13a8:	578000ef          	jal	1920 <neorv32_uart_puts>
}
    13ac:	e11ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13b0:	fff50537          	lui	a0,0xfff50
    13b4:	484000ef          	jal	1838 <neorv32_uart_available>
    13b8:	e00502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    13bc:	000025b7          	lui	a1,0x2
    13c0:	f9c58593          	addi	a1,a1,-100 # 1f9c <__fini_array_end+0x1e4>
    13c4:	fff50537          	lui	a0,0xfff50
    13c8:	558000ef          	jal	1920 <neorv32_uart_puts>
}
    13cc:	df1ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13d0:	fff50537          	lui	a0,0xfff50
    13d4:	464000ef          	jal	1838 <neorv32_uart_available>
    13d8:	de0502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    13dc:	000025b7          	lui	a1,0x2
    13e0:	f2058593          	addi	a1,a1,-224 # 1f20 <__fini_array_end+0x168>
    13e4:	fff50537          	lui	a0,0xfff50
    13e8:	538000ef          	jal	1920 <neorv32_uart_puts>
}
    13ec:	dd1ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13f0:	fff50537          	lui	a0,0xfff50
    13f4:	444000ef          	jal	1838 <neorv32_uart_available>
    13f8:	dc0502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    13fc:	000025b7          	lui	a1,0x2
    1400:	f3858593          	addi	a1,a1,-200 # 1f38 <__fini_array_end+0x180>
    1404:	fff50537          	lui	a0,0xfff50
    1408:	518000ef          	jal	1920 <neorv32_uart_puts>
}
    140c:	db1ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1410:	fff50537          	lui	a0,0xfff50
    1414:	424000ef          	jal	1838 <neorv32_uart_available>
    1418:	da0502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    141c:	000025b7          	lui	a1,0x2
    1420:	f0858593          	addi	a1,a1,-248 # 1f08 <__fini_array_end+0x150>
    1424:	fff50537          	lui	a0,0xfff50
    1428:	4f8000ef          	jal	1920 <neorv32_uart_puts>
}
    142c:	d91ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1430:	fff50537          	lui	a0,0xfff50
    1434:	404000ef          	jal	1838 <neorv32_uart_available>
    1438:	d80502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    143c:	000025b7          	lui	a1,0x2
    1440:	fe858593          	addi	a1,a1,-24 # 1fe8 <__fini_array_end+0x230>
    1444:	fff50537          	lui	a0,0xfff50
    1448:	4d8000ef          	jal	1920 <neorv32_uart_puts>
}
    144c:	d71ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1450:	fff50537          	lui	a0,0xfff50
    1454:	3e4000ef          	jal	1838 <neorv32_uart_available>
    1458:	d60502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    145c:	000025b7          	lui	a1,0x2
    1460:	fd458593          	addi	a1,a1,-44 # 1fd4 <__fini_array_end+0x21c>
    1464:	fff50537          	lui	a0,0xfff50
    1468:	4b8000ef          	jal	1920 <neorv32_uart_puts>
}
    146c:	d51ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1470:	fff50537          	lui	a0,0xfff50
    1474:	3c4000ef          	jal	1838 <neorv32_uart_available>
    1478:	d40502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    147c:	000025b7          	lui	a1,0x2
    1480:	0fc58593          	addi	a1,a1,252 # 20fc <__fini_array_end+0x344>
    1484:	fff50537          	lui	a0,0xfff50
    1488:	498000ef          	jal	1920 <neorv32_uart_puts>
}
    148c:	d31ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1490:	fff50537          	lui	a0,0xfff50
    1494:	3a4000ef          	jal	1838 <neorv32_uart_available>
    1498:	d20502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    149c:	000025b7          	lui	a1,0x2
    14a0:	02458593          	addi	a1,a1,36 # 2024 <__fini_array_end+0x26c>
    14a4:	fff50537          	lui	a0,0xfff50
    14a8:	478000ef          	jal	1920 <neorv32_uart_puts>
}
    14ac:	d11ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14b0:	fff50537          	lui	a0,0xfff50
    14b4:	384000ef          	jal	1838 <neorv32_uart_available>
    14b8:	d00502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    14bc:	000025b7          	lui	a1,0x2
    14c0:	0ec58593          	addi	a1,a1,236 # 20ec <__fini_array_end+0x334>
    14c4:	fff50537          	lui	a0,0xfff50
    14c8:	458000ef          	jal	1920 <neorv32_uart_puts>
}
    14cc:	cf1ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14d0:	fff50537          	lui	a0,0xfff50
    14d4:	364000ef          	jal	1838 <neorv32_uart_available>
    14d8:	ce0502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    14dc:	000025b7          	lui	a1,0x2
    14e0:	01458593          	addi	a1,a1,20 # 2014 <__fini_array_end+0x25c>
    14e4:	fff50537          	lui	a0,0xfff50
    14e8:	438000ef          	jal	1920 <neorv32_uart_puts>
}
    14ec:	cd1ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14f0:	fff50537          	lui	a0,0xfff50
    14f4:	344000ef          	jal	1838 <neorv32_uart_available>
    14f8:	cc0502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    14fc:	000025b7          	lui	a1,0x2
    1500:	00058593          	mv	a1,a1
    1504:	fff50537          	lui	a0,0xfff50
    1508:	418000ef          	jal	1920 <neorv32_uart_puts>
}
    150c:	cb1ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1510:	fff50537          	lui	a0,0xfff50
    1514:	324000ef          	jal	1838 <neorv32_uart_available>
    1518:	ca0502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    151c:	000025b7          	lui	a1,0x2
    1520:	0d858593          	addi	a1,a1,216 # 20d8 <__fini_array_end+0x320>
    1524:	fff50537          	lui	a0,0xfff50
    1528:	3f8000ef          	jal	1920 <neorv32_uart_puts>
}
    152c:	c91ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1530:	fff50537          	lui	a0,0xfff50
    1534:	304000ef          	jal	1838 <neorv32_uart_available>
    1538:	c80502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    153c:	000025b7          	lui	a1,0x2
    1540:	0c858593          	addi	a1,a1,200 # 20c8 <__fini_array_end+0x310>
    1544:	fff50537          	lui	a0,0xfff50
    1548:	3d8000ef          	jal	1920 <neorv32_uart_puts>
}
    154c:	c71ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1550:	fff50537          	lui	a0,0xfff50
    1554:	2e4000ef          	jal	1838 <neorv32_uart_available>
    1558:	c60502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    155c:	000025b7          	lui	a1,0x2
    1560:	0b858593          	addi	a1,a1,184 # 20b8 <__fini_array_end+0x300>
    1564:	fff50537          	lui	a0,0xfff50
    1568:	3b8000ef          	jal	1920 <neorv32_uart_puts>
}
    156c:	c51ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1570:	fff50537          	lui	a0,0xfff50
    1574:	2c4000ef          	jal	1838 <neorv32_uart_available>
    1578:	c40502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    157c:	000025b7          	lui	a1,0x2
    1580:	0a858593          	addi	a1,a1,168 # 20a8 <__fini_array_end+0x2f0>
    1584:	fff50537          	lui	a0,0xfff50
    1588:	398000ef          	jal	1920 <neorv32_uart_puts>
}
    158c:	c31ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1590:	fff50537          	lui	a0,0xfff50
    1594:	2a4000ef          	jal	1838 <neorv32_uart_available>
    1598:	c20502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    159c:	000025b7          	lui	a1,0x2
    15a0:	09858593          	addi	a1,a1,152 # 2098 <__fini_array_end+0x2e0>
    15a4:	fff50537          	lui	a0,0xfff50
    15a8:	378000ef          	jal	1920 <neorv32_uart_puts>
}
    15ac:	c11ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15b0:	fff50537          	lui	a0,0xfff50
    15b4:	284000ef          	jal	1838 <neorv32_uart_available>
    15b8:	c00502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    15bc:	000025b7          	lui	a1,0x2
    15c0:	08858593          	addi	a1,a1,136 # 2088 <__fini_array_end+0x2d0>
    15c4:	fff50537          	lui	a0,0xfff50
    15c8:	358000ef          	jal	1920 <neorv32_uart_puts>
}
    15cc:	bf1ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15d0:	fff50537          	lui	a0,0xfff50
    15d4:	264000ef          	jal	1838 <neorv32_uart_available>
    15d8:	be0502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    15dc:	000025b7          	lui	a1,0x2
    15e0:	07858593          	addi	a1,a1,120 # 2078 <__fini_array_end+0x2c0>
    15e4:	fff50537          	lui	a0,0xfff50
    15e8:	338000ef          	jal	1920 <neorv32_uart_puts>
}
    15ec:	bd1ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15f0:	fff50537          	lui	a0,0xfff50
    15f4:	244000ef          	jal	1838 <neorv32_uart_available>
    15f8:	bc0502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    15fc:	000025b7          	lui	a1,0x2
    1600:	06858593          	addi	a1,a1,104 # 2068 <__fini_array_end+0x2b0>
    1604:	fff50537          	lui	a0,0xfff50
    1608:	318000ef          	jal	1920 <neorv32_uart_puts>
}
    160c:	bb1ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1610:	fff50537          	lui	a0,0xfff50
    1614:	224000ef          	jal	1838 <neorv32_uart_available>
    1618:	ba0502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    161c:	000025b7          	lui	a1,0x2
    1620:	05458593          	addi	a1,a1,84 # 2054 <__fini_array_end+0x29c>
    1624:	fff50537          	lui	a0,0xfff50
    1628:	2f8000ef          	jal	1920 <neorv32_uart_puts>
}
    162c:	b91ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1630:	fff50537          	lui	a0,0xfff50
    1634:	204000ef          	jal	1838 <neorv32_uart_available>
    1638:	b80502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    163c:	000025b7          	lui	a1,0x2
    1640:	04458593          	addi	a1,a1,68 # 2044 <__fini_array_end+0x28c>
    1644:	fff50537          	lui	a0,0xfff50
    1648:	2d8000ef          	jal	1920 <neorv32_uart_puts>
}
    164c:	b71ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1650:	fff50537          	lui	a0,0xfff50
    1654:	1e4000ef          	jal	1838 <neorv32_uart_available>
    1658:	b60502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    165c:	000025b7          	lui	a1,0x2
    1660:	03458593          	addi	a1,a1,52 # 2034 <__fini_array_end+0x27c>
    1664:	fff50537          	lui	a0,0xfff50
    1668:	2b8000ef          	jal	1920 <neorv32_uart_puts>
}
    166c:	b51ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1670:	fff50537          	lui	a0,0xfff50
    1674:	1c4000ef          	jal	1838 <neorv32_uart_available>
    1678:	b40502e3          	beqz	a0,11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    167c:	000025b7          	lui	a1,0x2
    1680:	fbc58593          	addi	a1,a1,-68 # 1fbc <__fini_array_end+0x204>
    1684:	fff50537          	lui	a0,0xfff50
    1688:	298000ef          	jal	1920 <neorv32_uart_puts>
}
    168c:	b31ff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1690:	03000593          	li	a1,48
    1694:	fff50537          	lui	a0,0xfff50
    1698:	02812c23          	sw	s0,56(sp)
    169c:	270000ef          	jal	190c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    16a0:	07800593          	li	a1,120
    16a4:	fff50537          	lui	a0,0xfff50
    16a8:	264000ef          	jal	190c <neorv32_uart_putc>
    16ac:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    16b0:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    16b4:	008957b3          	srl	a5,s2,s0
    16b8:	00f7f793          	andi	a5,a5,15
    16bc:	02078793          	addi	a5,a5,32
    16c0:	002787b3          	add	a5,a5,sp
    16c4:	fec7c583          	lbu	a1,-20(a5)
    16c8:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    16cc:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    16d0:	23c000ef          	jal	190c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    16d4:	ff3410e3          	bne	s0,s3,16b4 <__neorv32_rte_panic_halt+0x3bc>
    16d8:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    16dc:	00100993          	li	s3,1
    16e0:	ae9ff06f          	j	11c8 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    16e4:	000025b7          	lui	a1,0x2
    16e8:	12858593          	addi	a1,a1,296 # 2128 <__fini_array_end+0x370>
    16ec:	fff50537          	lui	a0,0xfff50
    16f0:	230000ef          	jal	1920 <neorv32_uart_puts>
}
    16f4:	b25ff06f          	j	1218 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    16f8:	03000593          	li	a1,48
    16fc:	fff50537          	lui	a0,0xfff50
    1700:	02812c23          	sw	s0,56(sp)
    1704:	03512223          	sw	s5,36(sp)
    1708:	204000ef          	jal	190c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    170c:	07800593          	li	a1,120
    1710:	fff50537          	lui	a0,0xfff50
    1714:	1f8000ef          	jal	190c <neorv32_uart_putc>
    1718:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    171c:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1720:	008a57b3          	srl	a5,s4,s0
    1724:	00f7f793          	andi	a5,a5,15
    1728:	02078793          	addi	a5,a5,32
    172c:	002787b3          	add	a5,a5,sp
    1730:	fec7c583          	lbu	a1,-20(a5)
    1734:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1738:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    173c:	1d0000ef          	jal	190c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1740:	ff5410e3          	bne	s0,s5,1720 <__neorv32_rte_panic_halt+0x428>
    1744:	03812403          	lw	s0,56(sp)
    1748:	02412a83          	lw	s5,36(sp)
    174c:	ac1ff06f          	j	120c <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1750:	000025b7          	lui	a1,0x2
    1754:	12058593          	addi	a1,a1,288 # 2120 <__fini_array_end+0x368>
    1758:	fff50537          	lui	a0,0xfff50
    175c:	1c4000ef          	jal	1920 <neorv32_uart_puts>
}
    1760:	a75ff06f          	j	11d4 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1764:	000025b7          	lui	a1,0x2
    1768:	14858593          	addi	a1,a1,328 # 2148 <__fini_array_end+0x390>
    176c:	fff50537          	lui	a0,0xfff50
    1770:	1b0000ef          	jal	1920 <neorv32_uart_puts>
}
    1774:	b85ff06f          	j	12f8 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1778:	000025b7          	lui	a1,0x2
    177c:	13058593          	addi	a1,a1,304 # 2130 <__fini_array_end+0x378>
    1780:	fff50537          	lui	a0,0xfff50
    1784:	19c000ef          	jal	1920 <neorv32_uart_puts>
}
    1788:	b55ff06f          	j	12dc <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    178c:	000025b7          	lui	a1,0x2
    1790:	10c58593          	addi	a1,a1,268 # 210c <__fini_array_end+0x354>
    1794:	fff50537          	lui	a0,0xfff50
    1798:	188000ef          	jal	1920 <neorv32_uart_puts>
}
    179c:	9a5ff06f          	j	1140 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    17a0:	000025b7          	lui	a1,0x2
    17a4:	ed458593          	addi	a1,a1,-300 # 1ed4 <__fini_array_end+0x11c>
    17a8:	fff50537          	lui	a0,0xfff50
    17ac:	174000ef          	jal	1920 <neorv32_uart_puts>
}
    17b0:	a0dff06f          	j	11bc <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17b4:	000025b7          	lui	a1,0x2
    17b8:	eb858593          	addi	a1,a1,-328 # 1eb8 <__fini_array_end+0x100>
    17bc:	fff50537          	lui	a0,0xfff50
    17c0:	160000ef          	jal	1920 <neorv32_uart_puts>
    17c4:	b7dff06f          	j	1340 <__neorv32_rte_panic_halt+0x48>

000017c8 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    17c8:	000027b7          	lui	a5,0x2
    17cc:	80078793          	addi	a5,a5,-2048 # 1800 <neorv32_rte_setup+0x38>
    17d0:	30079073          	csrw	mstatus,a5
    17d4:	00000793          	li	a5,0
    17d8:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    17dc:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    17e0:	04079063          	bnez	a5,1820 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    17e4:	000015b7          	lui	a1,0x1
    17e8:	80004637          	lui	a2,0x80004
    17ec:	01058593          	addi	a1,a1,16 # 1010 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    17f0:	00000713          	li	a4,0
    17f4:	03460613          	addi	a2,a2,52 # 80004034 <__neorv32_rte_vector_lut>
    17f8:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    17fc:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1800:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1804:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1808:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    180c:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1810:	00f607b3          	add	a5,a2,a5
    1814:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1818:	00170713          	addi	a4,a4,1
    181c:	fea710e3          	bne	a4,a0,17fc <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1820:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1824:	000017b7          	lui	a5,0x1
    1828:	ec478793          	addi	a5,a5,-316 # ec4 <__neorv32_rte_core>
    182c:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1830:	30579073          	csrw	mtvec,a5
}
    1834:	00008067          	ret

00001838 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1838:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    183c:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1840:	02e50463          	beq	a0,a4,1868 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1844:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1848:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    184c:	00e78463          	beq	a5,a4,1854 <neorv32_uart_available+0x1c>
  }
}
    1850:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1854:	fffe07b7          	lui	a5,0xfffe0
    1858:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    185c:	020007b7          	lui	a5,0x2000
    1860:	00f57533          	and	a0,a0,a5
}
    1864:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1868:	fffe07b7          	lui	a5,0xfffe0
    186c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1870:	000207b7          	lui	a5,0x20
    1874:	00f57533          	and	a0,a0,a5
    1878:	00008067          	ret

0000187c <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    187c:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1880:	fffe07b7          	lui	a5,0xfffe0
    1884:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1888:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    188c:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    1890:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1894:	00000693          	li	a3,0
    1898:	02f77c63          	bgeu	a4,a5,18d0 <neorv32_uart_setup+0x54>
    189c:	3ff00593          	li	a1,1023
    18a0:	0100006f          	j	18b0 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    18a4:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    18a8:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    18ac:	00f5fe63          	bgeu	a1,a5,18c8 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    18b0:	ffe68713          	addi	a4,a3,-2
    18b4:	ffd77713          	andi	a4,a4,-3
    18b8:	fe0716e3          	bnez	a4,18a4 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    18bc:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    18c0:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    18c4:	fef5e6e3          	bltu	a1,a5,18b0 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    18c8:	00369693          	slli	a3,a3,0x3
    18cc:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    18d0:	fff78793          	addi	a5,a5,-1
    18d4:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    18d8:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    18dc:	00679793          	slli	a5,a5,0x6
    18e0:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xdaa8>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    18e4:	00e67733          	and	a4,a2,a4
    18e8:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    18ec:	00b7f7b3          	and	a5,a5,a1
    18f0:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    18f4:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    18f8:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    18fc:	00d50463          	beq	a0,a3,1904 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1900:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1904:	00e52023          	sw	a4,0(a0)
}
    1908:	00008067          	ret

0000190c <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    190c:	00052783          	lw	a5,0(a0)
    1910:	00c79713          	slli	a4,a5,0xc
    1914:	fe075ce3          	bgez	a4,190c <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1918:	00b52223          	sw	a1,4(a0)
}
    191c:	00008067          	ret

00001920 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1920:	0005c683          	lbu	a3,0(a1)
    1924:	00158613          	addi	a2,a1,1
    1928:	02068663          	beqz	a3,1954 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    192c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1930:	00d00813          	li	a6,13
    if (c == '\n') {
    1934:	02b68263          	beq	a3,a1,1958 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1938:	00052783          	lw	a5,0(a0)
    193c:	00c79713          	slli	a4,a5,0xc
    1940:	fe075ce3          	bgez	a4,1938 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1944:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1948:	00064683          	lbu	a3,0(a2)
    194c:	00160613          	addi	a2,a2,1
    1950:	fe0692e3          	bnez	a3,1934 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1954:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1958:	00052783          	lw	a5,0(a0)
    195c:	00c79713          	slli	a4,a5,0xc
    1960:	fe075ce3          	bgez	a4,1958 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1964:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1968:	fd1ff06f          	j	1938 <neorv32_uart_puts+0x18>

0000196c <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    196c:	fa010113          	addi	sp,sp,-96
    1970:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1974:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1978:	00012623          	sw	zero,12(sp)
    197c:	00012823          	sw	zero,16(sp)
    1980:	00012a23          	sw	zero,20(sp)
    1984:	00012c23          	sw	zero,24(sp)
    1988:	00012e23          	sw	zero,28(sp)
    198c:	02012023          	sw	zero,32(sp)
    1990:	02012223          	sw	zero,36(sp)
    1994:	02012423          	sw	zero,40(sp)
    1998:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    199c:	0c070663          	beqz	a4,1a68 <neorv32_uart_vprintf+0xfc>
    19a0:	05212823          	sw	s2,80(sp)
    19a4:	05312623          	sw	s3,76(sp)
    19a8:	00002937          	lui	s2,0x2
    19ac:	000029b7          	lui	s3,0x2
    19b0:	04812c23          	sw	s0,88(sp)
    19b4:	04912a23          	sw	s1,84(sp)
    19b8:	05412423          	sw	s4,72(sp)
    19bc:	05512223          	sw	s5,68(sp)
    19c0:	00060813          	mv	a6,a2
    19c4:	05612023          	sw	s6,64(sp)
    19c8:	03712e23          	sw	s7,60(sp)
    19cc:	00050413          	mv	s0,a0
    19d0:	00158613          	addi	a2,a1,1
    19d4:	02500493          	li	s1,37
    19d8:	00a00a93          	li	s5,10
    19dc:	41590913          	addi	s2,s2,1045 # 2415 <_ctype_+0x1>
    19e0:	00100a13          	li	s4,1
    19e4:	3bc98993          	addi	s3,s3,956 # 23bc <res_shapes.1+0x164>
    if (c == '%') {
    19e8:	2a971c63          	bne	a4,s1,1ca0 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    19ec:	0015c783          	lbu	a5,1(a1)
    19f0:	00258b13          	addi	s6,a1,2
    19f4:	01278733          	add	a4,a5,s2
    19f8:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    19fc:	00377713          	andi	a4,a4,3
    1a00:	09470c63          	beq	a4,s4,1a98 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    1a04:	02978063          	beq	a5,s1,1a24 <neorv32_uart_vprintf+0xb8>
    1a08:	f9d78713          	addi	a4,a5,-99
    1a0c:	01500693          	li	a3,21
    1a10:	06e6e263          	bltu	a3,a4,1a74 <neorv32_uart_vprintf+0x108>
    1a14:	00271713          	slli	a4,a4,0x2
    1a18:	01370733          	add	a4,a4,s3
    1a1c:	00072703          	lw	a4,0(a4)
    1a20:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a24:	00042783          	lw	a5,0(s0)
    1a28:	00c79713          	slli	a4,a5,0xc
    1a2c:	fe075ce3          	bgez	a4,1a24 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a30:	02500793          	li	a5,37
    1a34:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1a38:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    1a3c:	0005c703          	lbu	a4,0(a1)
    1a40:	00158613          	addi	a2,a1,1
    1a44:	fa0712e3          	bnez	a4,19e8 <neorv32_uart_vprintf+0x7c>
    1a48:	05812403          	lw	s0,88(sp)
    1a4c:	05412483          	lw	s1,84(sp)
    1a50:	05012903          	lw	s2,80(sp)
    1a54:	04c12983          	lw	s3,76(sp)
    1a58:	04812a03          	lw	s4,72(sp)
    1a5c:	04412a83          	lw	s5,68(sp)
    1a60:	04012b03          	lw	s6,64(sp)
    1a64:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1a68:	05c12083          	lw	ra,92(sp)
    1a6c:	06010113          	addi	sp,sp,96
    1a70:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a74:	00042703          	lw	a4,0(s0)
    1a78:	00c71693          	slli	a3,a4,0xc
    1a7c:	fe06dce3          	bgez	a3,1a74 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a80:	02500713          	li	a4,37
    1a84:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a88:	00042703          	lw	a4,0(s0)
    1a8c:	00c71693          	slli	a3,a4,0xc
    1a90:	fe06dce3          	bgez	a3,1a88 <neorv32_uart_vprintf+0x11c>
    1a94:	fa1ff06f          	j	1a34 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    1a98:	02078793          	addi	a5,a5,32
    1a9c:	0ff7f793          	zext.b	a5,a5
    1aa0:	f65ff06f          	j	1a04 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1aa4:	00082583          	lw	a1,0(a6)
    1aa8:	01000613          	li	a2,16
    1aac:	00c10513          	addi	a0,sp,12
    1ab0:	00480b93          	addi	s7,a6,4
    1ab4:	b60ff0ef          	jal	e14 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1ab8:	00c10513          	addi	a0,sp,12
    1abc:	270000ef          	jal	1d2c <strlen>
          while (i--) { // add leading zeros
    1ac0:	00700693          	li	a3,7
    1ac4:	00800793          	li	a5,8
    1ac8:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1acc:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1ad0:	fff00613          	li	a2,-1
    1ad4:	00f50e63          	beq	a0,a5,1af0 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ad8:	00042783          	lw	a5,0(s0)
    1adc:	00c79713          	slli	a4,a5,0xc
    1ae0:	fe075ce3          	bgez	a4,1ad8 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ae4:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1ae8:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    1aec:	fec696e3          	bne	a3,a2,1ad8 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    1af0:	00c14683          	lbu	a3,12(sp)
    1af4:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    1af8:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1afc:	00d00513          	li	a0,13
  while ((c = *s++)) {
    1b00:	02068263          	beqz	a3,1b24 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1b04:	02b68663          	beq	a3,a1,1b30 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b08:	00042783          	lw	a5,0(s0)
    1b0c:	00c79713          	slli	a4,a5,0xc
    1b10:	fe075ce3          	bgez	a4,1b08 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    1b14:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b18:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1b1c:	fff64683          	lbu	a3,-1(a2)
    1b20:	fe0692e3          	bnez	a3,1b04 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1b24:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1b28:	000b0593          	mv	a1,s6
    1b2c:	f11ff06f          	j	1a3c <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b30:	00042783          	lw	a5,0(s0)
    1b34:	00c79713          	slli	a4,a5,0xc
    1b38:	fe075ce3          	bgez	a4,1b30 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b3c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b40:	fc9ff06f          	j	1b08 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    1b44:	00082583          	lw	a1,0(a6)
    1b48:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    1b4c:	1805c463          	bltz	a1,1cd4 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1b50:	00a00613          	li	a2,10
    1b54:	00c10513          	addi	a0,sp,12
    1b58:	abcff0ef          	jal	e14 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1b5c:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    1b60:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1b64:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1b68:	ec068ae3          	beqz	a3,1a3c <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1b6c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1b70:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b74:	00d00513          	li	a0,13
    if (c == '\n') {
    1b78:	02b68263          	beq	a3,a1,1b9c <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b7c:	00042783          	lw	a5,0(s0)
    1b80:	00c79713          	slli	a4,a5,0xc
    1b84:	fe075ce3          	bgez	a4,1b7c <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    1b88:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b8c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1b90:	fff64683          	lbu	a3,-1(a2)
    1b94:	f80688e3          	beqz	a3,1b24 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1b98:	feb692e3          	bne	a3,a1,1b7c <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b9c:	00042783          	lw	a5,0(s0)
    1ba0:	00c79713          	slli	a4,a5,0xc
    1ba4:	fe075ce3          	bgez	a4,1b9c <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ba8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bac:	fd1ff06f          	j	1b7c <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1bb0:	00082683          	lw	a3,0(a6)
    1bb4:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bb8:	00042783          	lw	a5,0(s0)
    1bbc:	00c79713          	slli	a4,a5,0xc
    1bc0:	fe075ce3          	bgez	a4,1bb8 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bc4:	0ff6f793          	zext.b	a5,a3
    1bc8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1bcc:	000b0593          	mv	a1,s6
}
    1bd0:	e6dff06f          	j	1a3c <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1bd4:	00082583          	lw	a1,0(a6)
    1bd8:	00a00613          	li	a2,10
    1bdc:	00c10513          	addi	a0,sp,12
    1be0:	00480b93          	addi	s7,a6,4
    1be4:	a30ff0ef          	jal	e14 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1be8:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1bec:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1bf0:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1bf4:	e40684e3          	beqz	a3,1a3c <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1bf8:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1bfc:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c00:	00d00513          	li	a0,13
    if (c == '\n') {
    1c04:	02b68263          	beq	a3,a1,1c28 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c08:	00042783          	lw	a5,0(s0)
    1c0c:	00c79713          	slli	a4,a5,0xc
    1c10:	fe075ce3          	bgez	a4,1c08 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    1c14:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c18:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1c1c:	fff64683          	lbu	a3,-1(a2)
    1c20:	f00682e3          	beqz	a3,1b24 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1c24:	feb692e3          	bne	a3,a1,1c08 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c28:	00042783          	lw	a5,0(s0)
    1c2c:	00c79713          	slli	a4,a5,0xc
    1c30:	fe075ce3          	bgez	a4,1c28 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c34:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c38:	fd1ff06f          	j	1c08 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1c3c:	00082503          	lw	a0,0(a6)
    1c40:	00480893          	addi	a7,a6,4
    1c44:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1c48:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    1c4c:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1c50:	00150513          	addi	a0,a0,1
    1c54:	de0684e3          	beqz	a3,1a3c <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1c58:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c5c:	00d00593          	li	a1,13
    if (c == '\n') {
    1c60:	02c68663          	beq	a3,a2,1c8c <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c64:	00042783          	lw	a5,0(s0)
    1c68:	00c79713          	slli	a4,a5,0xc
    1c6c:	fe075ce3          	bgez	a4,1c64 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c70:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1c74:	00054683          	lbu	a3,0(a0)
    1c78:	00150513          	addi	a0,a0,1
    1c7c:	fe0692e3          	bnez	a3,1c60 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1c80:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1c84:	000b0593          	mv	a1,s6
    1c88:	db5ff06f          	j	1a3c <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c8c:	00042783          	lw	a5,0(s0)
    1c90:	00c79713          	slli	a4,a5,0xc
    1c94:	fe075ce3          	bgez	a4,1c8c <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c98:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c9c:	fc9ff06f          	j	1c64 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    1ca0:	01570e63          	beq	a4,s5,1cbc <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ca4:	00042783          	lw	a5,0(s0)
    1ca8:	00c79693          	slli	a3,a5,0xc
    1cac:	fe06dce3          	bgez	a3,1ca4 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cb0:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1cb4:	00060593          	mv	a1,a2
}
    1cb8:	d85ff06f          	j	1a3c <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cbc:	00042783          	lw	a5,0(s0)
    1cc0:	00c79693          	slli	a3,a5,0xc
    1cc4:	fe06dce3          	bgez	a3,1cbc <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cc8:	00d00793          	li	a5,13
    1ccc:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cd0:	fd5ff06f          	j	1ca4 <neorv32_uart_vprintf+0x338>
            n = -n;
    1cd4:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cd8:	00042783          	lw	a5,0(s0)
    1cdc:	00c79713          	slli	a4,a5,0xc
    1ce0:	fe075ce3          	bgez	a4,1cd8 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ce4:	02d00793          	li	a5,45
    1ce8:	00f42223          	sw	a5,4(s0)
}
    1cec:	e65ff06f          	j	1b50 <neorv32_uart_vprintf+0x1e4>

00001cf0 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1cf0:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1cf4:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1cf8:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1cfc:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1d00:	00112e23          	sw	ra,28(sp)
    1d04:	02d12623          	sw	a3,44(sp)
    1d08:	02e12823          	sw	a4,48(sp)
    1d0c:	02f12a23          	sw	a5,52(sp)
    1d10:	03012c23          	sw	a6,56(sp)
    1d14:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1d18:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1d1c:	c51ff0ef          	jal	196c <neorv32_uart_vprintf>
  va_end(args);
}
    1d20:	01c12083          	lw	ra,28(sp)
    1d24:	04010113          	addi	sp,sp,64
    1d28:	00008067          	ret

00001d2c <strlen>:
    1d2c:	00357793          	andi	a5,a0,3
    1d30:	00050713          	mv	a4,a0
    1d34:	04079c63          	bnez	a5,1d8c <strlen+0x60>
    1d38:	7f7f86b7          	lui	a3,0x7f7f8
    1d3c:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    1d40:	fff00593          	li	a1,-1
    1d44:	00072603          	lw	a2,0(a4)
    1d48:	00470713          	addi	a4,a4,4
    1d4c:	00d677b3          	and	a5,a2,a3
    1d50:	00d787b3          	add	a5,a5,a3
    1d54:	00c7e7b3          	or	a5,a5,a2
    1d58:	00d7e7b3          	or	a5,a5,a3
    1d5c:	feb784e3          	beq	a5,a1,1d44 <strlen+0x18>
    1d60:	ffc74683          	lbu	a3,-4(a4)
    1d64:	40a707b3          	sub	a5,a4,a0
    1d68:	04068463          	beqz	a3,1db0 <strlen+0x84>
    1d6c:	ffd74683          	lbu	a3,-3(a4)
    1d70:	02068c63          	beqz	a3,1da8 <strlen+0x7c>
    1d74:	ffe74503          	lbu	a0,-2(a4)
    1d78:	00a03533          	snez	a0,a0
    1d7c:	00f50533          	add	a0,a0,a5
    1d80:	ffe50513          	addi	a0,a0,-2
    1d84:	00008067          	ret
    1d88:	fa0688e3          	beqz	a3,1d38 <strlen+0xc>
    1d8c:	00074783          	lbu	a5,0(a4)
    1d90:	00170713          	addi	a4,a4,1
    1d94:	00377693          	andi	a3,a4,3
    1d98:	fe0798e3          	bnez	a5,1d88 <strlen+0x5c>
    1d9c:	40a70733          	sub	a4,a4,a0
    1da0:	fff70513          	addi	a0,a4,-1
    1da4:	00008067          	ret
    1da8:	ffd78513          	addi	a0,a5,-3
    1dac:	00008067          	ret
    1db0:	ffc78513          	addi	a0,a5,-4
    1db4:	00008067          	ret
