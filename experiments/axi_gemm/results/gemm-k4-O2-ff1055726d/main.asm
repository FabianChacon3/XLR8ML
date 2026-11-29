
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__fini_array_end+0x2ac>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	ad438393          	addi	t2,t2,-1324 # 1b08 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <output_hw>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <output_hw>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <output_hw>
      54:	80000597          	auipc	a1,0x80000
      58:	14c58593          	addi	a1,a1,332 # 800001a0 <__crt0_bss_end>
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
     120:	00001417          	auipc	s0,0x1
     124:	43440413          	addi	s0,s0,1076 # 1554 <__fini_array_end>
  la    x9, __init_array_end
     128:	00001497          	auipc	s1,0x1
     12c:	42c48493          	addi	s1,s1,1068 # 1554 <__fini_array_end>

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
     148:	1a460613          	addi	a2,a2,420 # 2e8 <main>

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
     184:	3d440413          	addi	s0,s0,980 # 1554 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00001497          	auipc	s1,0x1
     18c:	3cc48493          	addi	s1,s1,972 # 1554 <__fini_array_end>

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

000001c0 <gemm_axi.constprop.0>:
           ((uint32_t)(uint8_t)values[1] << 8) |
           ((uint32_t)(uint8_t)values[2] << 16) |
           ((uint32_t)(uint8_t)values[3] << 24);
}

static __attribute__((noinline)) uint32_t gemm_axi(const int8_t a[MATRIX_ELEMENTS],
     1c0:	f00007b7          	lui	a5,0xf0000
           ((uint32_t)(uint8_t)values[2] << 16) |
     1c4:	100005b7          	lui	a1,0x10000
                                                    const int8_t b[MATRIX_ELEMENTS],
                                                    uint32_t c[MATRIX_ELEMENTS]) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)AXI_GEMM_BASE;
    for (uint32_t i = 0; i < DIMENSION; ++i) {
     1c8:	f0000637          	lui	a2,0xf0000
static __attribute__((noinline)) uint32_t gemm_axi(const int8_t a[MATRIX_ELEMENTS],
     1cc:	01078793          	addi	a5,a5,16 # f0000010 <__crt0_stack_top+0x6fffe010>
     1d0:	89018813          	addi	a6,gp,-1904 # 80000090 <matrix_a>
     1d4:	88018513          	addi	a0,gp,-1920 # 80000080 <matrix_b>
           ((uint32_t)(uint8_t)values[2] << 16) |
     1d8:	ff058593          	addi	a1,a1,-16 # ffffff0 <__neorv32_rom_size+0xfffbff0>
    for (uint32_t i = 0; i < DIMENSION; ++i) {
     1dc:	02060613          	addi	a2,a2,32 # f0000020 <__crt0_stack_top+0x6fffe020>
     1e0:	f00008b7          	lui	a7,0xf0000
           ((uint32_t)(uint8_t)values[2] << 16) |
     1e4:	00b78733          	add	a4,a5,a1
     1e8:	00e806b3          	add	a3,a6,a4
     1ec:	0006a683          	lw	a3,0(a3)
     1f0:	00e50733          	add	a4,a0,a4
    for (uint32_t i = 0; i < DIMENSION; ++i) {
     1f4:	00478793          	addi	a5,a5,4
        regs[A_FIRST_WORD + i] = pack4(&a[DIMENSION * i]);
     1f8:	fed7ae23          	sw	a3,-4(a5)
           ((uint32_t)(uint8_t)values[2] << 16) |
     1fc:	00072703          	lw	a4,0(a4)
        regs[B_FIRST_WORD + i] = pack4(&b[DIMENSION * i]);
     200:	00e7a623          	sw	a4,12(a5)
    for (uint32_t i = 0; i < DIMENSION; ++i) {
     204:	fec790e3          	bne	a5,a2,1e4 <gemm_axi.constprop.0+0x24>
    }
    regs[START_WORD] = START_COMMAND;
     208:	00100793          	li	a5,1

    uint32_t polls = 0;
    do {
        ++polls;
        if ((regs[STATUS_WORD] & STATUS_DONE) != 0U) {
     20c:	f0000737          	lui	a4,0xf0000
    regs[START_WORD] = START_COMMAND;
     210:	00f8a023          	sw	a5,0(a7) # f0000000 <__crt0_stack_top+0x6fffe000>
        if ((regs[STATUS_WORD] & STATUS_DONE) != 0U) {
     214:	00470713          	addi	a4,a4,4 # f0000004 <__crt0_stack_top+0x6fffe004>
    uint32_t polls = 0;
     218:	00000513          	li	a0,0
            for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
                c[i] = regs[C_FIRST_WORD + i];
            }
            return polls;
        }
    } while (polls < POLL_LIMIT);
     21c:	20000693          	li	a3,512
     220:	0080006f          	j	228 <gemm_axi.constprop.0+0x68>
     224:	04d50463          	beq	a0,a3,26c <gemm_axi.constprop.0+0xac>
        if ((regs[STATUS_WORD] & STATUS_DONE) != 0U) {
     228:	00072783          	lw	a5,0(a4)
        ++polls;
     22c:	00150513          	addi	a0,a0,1
        if ((regs[STATUS_WORD] & STATUS_DONE) != 0U) {
     230:	0017f793          	andi	a5,a5,1
     234:	fe0788e3          	beqz	a5,224 <gemm_axi.constprop.0+0x64>
     238:	800006b7          	lui	a3,0x80000
     23c:	00068693          	mv	a3,a3
                c[i] = regs[C_FIRST_WORD + i];
     240:	f0000637          	lui	a2,0xf0000
        if ((regs[STATUS_WORD] & STATUS_DONE) != 0U) {
     244:	00068793          	mv	a5,a3
                c[i] = regs[C_FIRST_WORD + i];
     248:	04060613          	addi	a2,a2,64 # f0000040 <__crt0_stack_top+0x6fffe040>
     24c:	04068693          	addi	a3,a3,64 # 80000040 <output_sw>
     250:	40f60633          	sub	a2,a2,a5
     254:	00f60733          	add	a4,a2,a5
     258:	00072703          	lw	a4,0(a4)
            for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
     25c:	00478793          	addi	a5,a5,4
                c[i] = regs[C_FIRST_WORD + i];
     260:	fee7ae23          	sw	a4,-4(a5)
            for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
     264:	fed798e3          	bne	a5,a3,254 <gemm_axi.constprop.0+0x94>
     268:	00008067          	ret

    return 0;
     26c:	00000513          	li	a0,0
}
     270:	00008067          	ret

00000274 <gemm_sw.constprop.0>:
    for (uint32_t row = 0; row < DIMENSION; ++row) {
     274:	80000eb7          	lui	t4,0x80000
     278:	89018313          	addi	t1,gp,-1904 # 80000090 <matrix_a>
     27c:	040e8e93          	addi	t4,t4,64 # 80000040 <output_sw>
        for (uint32_t col = 0; col < DIMENSION; ++col) {
     280:	00000f13          	li	t5,0
     284:	00400e13          	li	t3,4
    for (uint32_t row = 0; row < DIMENSION; ++row) {
     288:	01000f93          	li	t6,16
        for (uint32_t col = 0; col < DIMENSION; ++col) {
     28c:	89018513          	addi	a0,gp,-1904 # 80000090 <matrix_a>
            int32_t sum = 0;
     290:	000e8893          	mv	a7,t4
        for (uint32_t col = 0; col < DIMENSION; ++col) {
     294:	00000813          	li	a6,0
            for (uint32_t k = 0; k < DIMENSION; ++k) {
     298:	ff050793          	addi	a5,a0,-16
static __attribute__((noinline)) void gemm_sw(const int8_t a[MATRIX_ELEMENTS],
     29c:	00030693          	mv	a3,t1
            int32_t sum = 0;
     2a0:	00000613          	li	a2,0
                sum += (int32_t)a[row * DIMENSION + k] *
     2a4:	00068703          	lb	a4,0(a3)
                       (int32_t)b[k * DIMENSION + col];
     2a8:	00078583          	lb	a1,0(a5)
            for (uint32_t k = 0; k < DIMENSION; ++k) {
     2ac:	00478793          	addi	a5,a5,4
     2b0:	00168693          	addi	a3,a3,1
                sum += (int32_t)a[row * DIMENSION + k] *
     2b4:	02b70733          	mul	a4,a4,a1
     2b8:	00e60633          	add	a2,a2,a4
            for (uint32_t k = 0; k < DIMENSION; ++k) {
     2bc:	fef514e3          	bne	a0,a5,2a4 <gemm_sw.constprop.0+0x30>
            c[row * DIMENSION + col] = sum;
     2c0:	00c8a023          	sw	a2,0(a7)
        for (uint32_t col = 0; col < DIMENSION; ++col) {
     2c4:	00180813          	addi	a6,a6,1
     2c8:	00488893          	addi	a7,a7,4
     2cc:	00150513          	addi	a0,a0,1
     2d0:	fdc814e3          	bne	a6,t3,298 <gemm_sw.constprop.0+0x24>
    for (uint32_t row = 0; row < DIMENSION; ++row) {
     2d4:	004f0f13          	addi	t5,t5,4
     2d8:	00430313          	addi	t1,t1,4
     2dc:	010e8e93          	addi	t4,t4,16
     2e0:	fbff16e3          	bne	t5,t6,28c <gemm_sw.constprop.0+0x18>
}
     2e4:	00008067          	ret

000002e8 <main>:

int main(void) {
     2e8:	f9010113          	addi	sp,sp,-112
     2ec:	06112623          	sw	ra,108(sp)
     2f0:	06812423          	sw	s0,104(sp)
     2f4:	06912223          	sw	s1,100(sp)
     2f8:	07212023          	sw	s2,96(sp)
     2fc:	05312e23          	sw	s3,92(sp)
     300:	05412c23          	sw	s4,88(sp)
     304:	05512a23          	sw	s5,84(sp)
     308:	05612823          	sw	s6,80(sp)
     30c:	05712623          	sw	s7,76(sp)
     310:	05812423          	sw	s8,72(sp)
     314:	05912223          	sw	s9,68(sp)
     318:	05a12023          	sw	s10,64(sp)
     31c:	03b12e23          	sw	s11,60(sp)
    neorv32_rte_setup();
     320:	431000ef          	jal	f50 <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     324:	000055b7          	lui	a1,0x5
     328:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     32c:	00000613          	li	a2,0
     330:	fff50537          	lui	a0,0xfff50
     334:	4cd000ef          	jal	1000 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     338:	00100793          	li	a5,1
     33c:	3207b073          	csrc	mcountinhibit,a5
    uint32_t seed = UINT32_C(0x6432a567) + test;
     340:	6432a7b7          	lui	a5,0x6432a
     344:	56778793          	addi	a5,a5,1383 # 6432a567 <__neorv32_rom_size+0x64326567>
            matrix_b[i] = i % (DIMENSION + 1U) == 0U;
     348:	ccccda37          	lui	s4,0xccccd
     34c:	33333cb7          	lui	s9,0x33333
    uint32_t seed = UINT32_C(0x6432a567) + test;
     350:	02f12623          	sw	a5,44(sp)
            matrix_b[i] = i % (DIMENSION + 1U) == 0U;
     354:	ccda0a13          	addi	s4,s4,-819 # cccccccd <__crt0_stack_top+0x4cccaccd>
     358:	334c8c93          	addi	s9,s9,820 # 33333334 <__neorv32_rom_size+0x3332f334>
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);

    volatile const uint32_t *const regs = (volatile const uint32_t *)(uintptr_t)AXI_GEMM_BASE;
    uint32_t failures = 0;
    for (uint32_t test = 0; test < TEST_CASES; ++test) {
     35c:	00000d13          	li	s10,0
    uint32_t failures = 0;
     360:	00000a93          	li	s5,0
        switch (test) {
     364:	00200d93          	li	s11,2
    uint32_t seed = UINT32_C(0x6432a567) + test;
     368:	02c12783          	lw	a5,44(sp)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     36c:	001963b7          	lui	t2,0x196
     370:	3c6ef2b7          	lui	t0,0x3c6ef
    uint32_t seed = UINT32_C(0x6432a567) + test;
     374:	00fd0533          	add	a0,s10,a5
    for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
     378:	88018693          	addi	a3,gp,-1920 # 80000080 <matrix_b>
     37c:	000027b7          	lui	a5,0x2
     380:	8f878893          	addi	a7,a5,-1800 # 18f8 <mixed_a.1>
     384:	89018593          	addi	a1,gp,-1904 # 80000090 <matrix_a>
     388:	000027b7          	lui	a5,0x2
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     38c:	60d38393          	addi	t2,t2,1549 # 19660d <__neorv32_rom_size+0x19260d>
     390:	35f28293          	addi	t0,t0,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
     394:	8e878813          	addi	a6,a5,-1816 # 18e8 <mixed_b.0>
    for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
     398:	00000713          	li	a4,0
        switch (test) {
     39c:	00100f93          	li	t6,1
    for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
     3a0:	01000f13          	li	t5,16
        switch (test) {
     3a4:	1ffd0c63          	beq	s10,t6,59c <main+0x2b4>
     3a8:	1fbd0063          	beq	s10,s11,588 <main+0x2a0>
     3ac:	1a0d1663          	bnez	s10,558 <main+0x270>
            matrix_a[i] = mixed_a[i];
     3b0:	0008c403          	lbu	s0,0(a7)
            matrix_b[i] = mixed_b[i];
     3b4:	00080783          	lb	a5,0(a6)
            matrix_a[i] = mixed_a[i];
     3b8:	00858023          	sb	s0,0(a1)
            matrix_b[i] = mixed_b[i];
     3bc:	00f68023          	sb	a5,0(a3)
    for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
     3c0:	00170713          	addi	a4,a4,1
     3c4:	00188893          	addi	a7,a7,1
     3c8:	00158593          	addi	a1,a1,1
     3cc:	00168693          	addi	a3,a3,1
     3d0:	00180813          	addi	a6,a6,1
     3d4:	fde718e3          	bne	a4,t5,3a4 <main+0xbc>
    const uint64_t value = neorv32_cpu_get_cycle();
     3d8:	2d4000ef          	jal	6ac <neorv32_cpu_get_cycle>
     3dc:	02a12023          	sw	a0,32(sp)
     3e0:	00058b93          	mv	s7,a1
     3e4:	2c8000ef          	jal	6ac <neorv32_cpu_get_cycle>
     3e8:	00050913          	mv	s2,a0
     3ec:	00058493          	mv	s1,a1
     3f0:	2bc000ef          	jal	6ac <neorv32_cpu_get_cycle>
     3f4:	00050993          	mv	s3,a0
     3f8:	00058b13          	mv	s6,a1

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        gemm_sw(matrix_a, matrix_b, output_sw);
     3fc:	e79ff0ef          	jal	274 <gemm_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
     400:	2ac000ef          	jal	6ac <neorv32_cpu_get_cycle>
     404:	00050c13          	mv	s8,a0
     408:	00058413          	mv	s0,a1
     40c:	2a0000ef          	jal	6ac <neorv32_cpu_get_cycle>
     410:	02a12223          	sw	a0,36(sp)
     414:	02b12423          	sw	a1,40(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t hw_start = read_cycles();
        const uint32_t polls = gemm_axi(matrix_a, matrix_b, output_hw);
     418:	da9ff0ef          	jal	1c0 <gemm_axi.constprop.0>
     41c:	00a12e23          	sw	a0,28(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
     420:	28c000ef          	jal	6ac <neorv32_cpu_get_cycle>
        const uint64_t hw_cycles = read_cycles() - hw_start;

        if (polls == 0U) {
     424:	01c12883          	lw	a7,28(sp)
     428:	1a088863          	beqz	a7,5d8 <main+0x2f0>
        const uint64_t empty_cycles = read_cycles() - empty_start;
     42c:	02012783          	lw	a5,32(sp)
     430:	417484b3          	sub	s1,s1,s7
        const uint64_t sw_cycles = read_cycles() - sw_start;
     434:	413c06b3          	sub	a3,s8,s3
        const uint64_t empty_cycles = read_cycles() - empty_start;
     438:	40f90833          	sub	a6,s2,a5
     43c:	01093733          	sltu	a4,s2,a6
     440:	40e484b3          	sub	s1,s1,a4
        const uint64_t sw_cycles = read_cycles() - sw_start;
     444:	00dc37b3          	sltu	a5,s8,a3
     448:	41640433          	sub	s0,s0,s6
     44c:	40f40433          	sub	s0,s0,a5
            neorv32_uart0_printf("ERROR,TIMEOUT,%u\n", test);
            ++failures;
            break;
        }
        if (empty_cycles == 0U || sw_cycles <= empty_cycles || hw_cycles <= empty_cycles ||
     450:	009867b3          	or	a5,a6,s1
     454:	0017b793          	seqz	a5,a5
     458:	00100713          	li	a4,1
     45c:	1484e863          	bltu	s1,s0,5ac <main+0x2c4>
     460:	14940463          	beq	s0,s1,5a8 <main+0x2c0>
     464:	00e7e7b3          	or	a5,a5,a4
     468:	0ff7f793          	zext.b	a5,a5
     46c:	14079863          	bnez	a5,5bc <main+0x2d4>
        const uint64_t hw_cycles = read_cycles() - hw_start;
     470:	02412783          	lw	a5,36(sp)
     474:	40f50733          	sub	a4,a0,a5
     478:	02812783          	lw	a5,40(sp)
     47c:	00e53533          	sltu	a0,a0,a4
     480:	40f585b3          	sub	a1,a1,a5
     484:	40a585b3          	sub	a1,a1,a0
        if (empty_cycles == 0U || sw_cycles <= empty_cycles || hw_cycles <= empty_cycles ||
     488:	16b4f663          	bgeu	s1,a1,5f4 <main+0x30c>
            sw_cycles > UINT32_MAX || hw_cycles > UINT32_MAX) {
     48c:	00b46433          	or	s0,s0,a1
     490:	12041663          	bnez	s0,5bc <main+0x2d4>
            neorv32_uart0_printf("ERROR,CYCLE_RANGE,%u\n", test);
            ++failures;
            break;
        }

        const uint32_t core_cycles = regs[CORE_CYCLES_WORD];
     494:	f00007b7          	lui	a5,0xf0000
     498:	00878793          	addi	a5,a5,8 # f0000008 <__crt0_stack_top+0x6fffe008>
     49c:	80000537          	lui	a0,0x80000
     4a0:	0007a783          	lw	a5,0(a5)
        uint32_t mismatches = 0;
        for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
     4a4:	00050513          	mv	a0,a0
     4a8:	80000f37          	lui	t5,0x80000
     4ac:	04050393          	addi	t2,a0,64 # 80000040 <output_sw>
     4b0:	040f0f13          	addi	t5,t5,64 # 80000040 <output_sw>
        uint32_t mismatches = 0;
     4b4:	00000f93          	li	t6,0
            mismatches += output_hw[i] != (uint32_t)output_sw[i];
     4b8:	00052583          	lw	a1,0(a0)
     4bc:	000f2283          	lw	t0,0(t5)
        for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
     4c0:	00450513          	addi	a0,a0,4
     4c4:	004f0f13          	addi	t5,t5,4
            mismatches += output_hw[i] != (uint32_t)output_sw[i];
     4c8:	405585b3          	sub	a1,a1,t0
     4cc:	00b035b3          	snez	a1,a1
     4d0:	00bf8fb3          	add	t6,t6,a1
        for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
     4d4:	fe7512e3          	bne	a0,t2,4b8 <main+0x1d0>
        }
        failures += mismatches;

        neorv32_uart0_printf("RESULT,%u,%u,%u,%u,%u,%u,%u\n",
     4d8:	000015b7          	lui	a1,0x1
     4dc:	000d0613          	mv	a2,s10
     4e0:	01f12023          	sw	t6,0(sp)
     4e4:	58058593          	addi	a1,a1,1408 # 1580 <__fini_array_end+0x2c>
     4e8:	fff50537          	lui	a0,0xfff50
        failures += mismatches;
     4ec:	01fa8ab3          	add	s5,s5,t6
        neorv32_uart0_printf("RESULT,%u,%u,%u,%u,%u,%u,%u\n",
     4f0:	79d000ef          	jal	148c <neorv32_uart_printf>
    for (uint32_t test = 0; test < TEST_CASES; ++test) {
     4f4:	001d0d13          	addi	s10,s10,1
     4f8:	00900793          	li	a5,9
     4fc:	e6fd16e3          	bne	s10,a5,368 <main+0x80>
                             test, (uint32_t)sw_cycles, (uint32_t)hw_cycles,
                             core_cycles, (uint32_t)empty_cycles, polls, mismatches);
    }

    neorv32_uart0_puts("END_AXI_GEMM\n");
     500:	000015b7          	lui	a1,0x1
     504:	5a058593          	addi	a1,a1,1440 # 15a0 <__fini_array_end+0x4c>
     508:	fff50537          	lui	a0,0xfff50
     50c:	38d000ef          	jal	1098 <neorv32_uart_puts>
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
     510:	80000537          	lui	a0,0x80000
     514:	1ac000ef          	jal	6c0 <neorv32_gpio_port_set>
#endif
    return failures != 0U;
}
     518:	06c12083          	lw	ra,108(sp)
     51c:	06812403          	lw	s0,104(sp)
     520:	06412483          	lw	s1,100(sp)
     524:	06012903          	lw	s2,96(sp)
     528:	05c12983          	lw	s3,92(sp)
     52c:	05812a03          	lw	s4,88(sp)
     530:	05012b03          	lw	s6,80(sp)
     534:	04c12b83          	lw	s7,76(sp)
     538:	04812c03          	lw	s8,72(sp)
     53c:	04412c83          	lw	s9,68(sp)
     540:	04012d03          	lw	s10,64(sp)
     544:	03c12d83          	lw	s11,60(sp)
     548:	01503533          	snez	a0,s5
     54c:	05412a83          	lw	s5,84(sp)
     550:	07010113          	addi	sp,sp,112
     554:	00008067          	ret
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     558:	02750533          	mul	a0,a0,t2
     55c:	00550533          	add	a0,a0,t0
     560:	027507b3          	mul	a5,a0,t2
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     564:	01855513          	srli	a0,a0,0x18
     568:	f8050513          	addi	a0,a0,-128 # 7fffff80 <__neorv32_rom_size+0x7fffbf80>
            matrix_a[i] = next_int8(&seed);
     56c:	00a58023          	sb	a0,0(a1)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     570:	00578533          	add	a0,a5,t0
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     574:	01855793          	srli	a5,a0,0x18
     578:	f8078793          	addi	a5,a5,-128
     57c:	01879793          	slli	a5,a5,0x18
     580:	4187d793          	srai	a5,a5,0x18
            break;
     584:	e39ff06f          	j	3bc <main+0xd4>
            matrix_b[i] = i % (DIMENSION + 1U) == 0U;
     588:	034707b3          	mul	a5,a4,s4
            matrix_a[i] = mixed_a[i];
     58c:	0008c403          	lbu	s0,0(a7)
     590:	00858023          	sb	s0,0(a1)
            matrix_b[i] = i % (DIMENSION + 1U) == 0U;
     594:	0197b7b3          	sltu	a5,a5,s9
            break;
     598:	e25ff06f          	j	3bc <main+0xd4>
            matrix_b[i] = mixed_b[i];
     59c:	00080783          	lb	a5,0(a6)
            matrix_a[i] = 0;
     5a0:	00058023          	sb	zero,0(a1)
            break;
     5a4:	e19ff06f          	j	3bc <main+0xd4>
        if (empty_cycles == 0U || sw_cycles <= empty_cycles || hw_cycles <= empty_cycles ||
     5a8:	ead87ee3          	bgeu	a6,a3,464 <main+0x17c>
     5ac:	00000713          	li	a4,0
     5b0:	00e7e7b3          	or	a5,a5,a4
     5b4:	0ff7f793          	zext.b	a5,a5
     5b8:	ea078ce3          	beqz	a5,470 <main+0x188>
            neorv32_uart0_printf("ERROR,CYCLE_RANGE,%u\n", test);
     5bc:	000015b7          	lui	a1,0x1
     5c0:	000d0613          	mv	a2,s10
     5c4:	56858593          	addi	a1,a1,1384 # 1568 <__fini_array_end+0x14>
     5c8:	fff50537          	lui	a0,0xfff50
     5cc:	6c1000ef          	jal	148c <neorv32_uart_printf>
            ++failures;
     5d0:	001a8a93          	addi	s5,s5,1
            break;
     5d4:	f2dff06f          	j	500 <main+0x218>
            neorv32_uart0_printf("ERROR,TIMEOUT,%u\n", test);
     5d8:	000015b7          	lui	a1,0x1
     5dc:	000d0613          	mv	a2,s10
     5e0:	55458593          	addi	a1,a1,1364 # 1554 <__fini_array_end>
     5e4:	fff50537          	lui	a0,0xfff50
     5e8:	6a5000ef          	jal	148c <neorv32_uart_printf>
            ++failures;
     5ec:	001a8a93          	addi	s5,s5,1
            break;
     5f0:	f11ff06f          	j	500 <main+0x218>
        if (empty_cycles == 0U || sw_cycles <= empty_cycles || hw_cycles <= empty_cycles ||
     5f4:	fc9594e3          	bne	a1,s1,5bc <main+0x2d4>
     5f8:	e8e86ae3          	bltu	a6,a4,48c <main+0x1a4>
     5fc:	fc1ff06f          	j	5bc <main+0x2d4>

00000600 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     600:	000017b7          	lui	a5,0x1
     604:	5b078793          	addi	a5,a5,1456 # 15b0 <__fini_array_end+0x5c>
     608:	0047a683          	lw	a3,4(a5)
     60c:	0087a703          	lw	a4,8(a5)
     610:	0007a803          	lw	a6,0(a5)
     614:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     618:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     61c:	00d12823          	sw	a3,16(sp)
     620:	00e12a23          	sw	a4,20(sp)
     624:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     628:	00012e23          	sw	zero,28(sp)
     62c:	02012023          	sw	zero,32(sp)
     630:	02012223          	sw	zero,36(sp)
     634:	02012423          	sw	zero,40(sp)
     638:	02012623          	sw	zero,44(sp)
     63c:	02012823          	sw	zero,48(sp)
     640:	02012a23          	sw	zero,52(sp)
     644:	02012c23          	sw	zero,56(sp)
     648:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     64c:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     650:	ffe60693          	addi	a3,a2,-2
     654:	00e00793          	li	a5,14
     658:	03f10713          	addi	a4,sp,63
     65c:	04d7e263          	bltu	a5,a3,6a0 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     660:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     664:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     668:	00058693          	mv	a3,a1
    num /= base;
     66c:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     670:	00f107b3          	add	a5,sp,a5
     674:	00c7c783          	lbu	a5,12(a5)
     678:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     67c:	fec6f2e3          	bgeu	a3,a2,660 <neorv32_aux_itoa+0x60>
     680:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     684:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     688:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     68c:	00070663          	beqz	a4,698 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
     690:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
     694:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     698:	04010713          	addi	a4,sp,64
     69c:	fef714e3          	bne	a4,a5,684 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
     6a0:	00050023          	sb	zero,0(a0)
}
     6a4:	04010113          	addi	sp,sp,64
     6a8:	00008067          	ret

000006ac <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
     6ac:	c80027f3          	rdcycleh	a5
     6b0:	c0002573          	rdcycle	a0
     6b4:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
     6b8:	fef59ae3          	bne	a1,a5,6ac <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
     6bc:	00008067          	ret

000006c0 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
     6c0:	fffc07b7          	lui	a5,0xfffc0
     6c4:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
     6c8:	00008067          	ret

000006cc <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     6cc:	34011073          	csrw	mscratch,sp
     6d0:	f8010113          	addi	sp,sp,-128
     6d4:	00112223          	sw	ra,4(sp)
     6d8:	340110f3          	csrrw	ra,mscratch,sp
     6dc:	00112423          	sw	ra,8(sp)
     6e0:	00312623          	sw	gp,12(sp)
     6e4:	00412823          	sw	tp,16(sp)
     6e8:	00512a23          	sw	t0,20(sp)
     6ec:	00612c23          	sw	t1,24(sp)
     6f0:	00712e23          	sw	t2,28(sp)
     6f4:	02812023          	sw	s0,32(sp)
     6f8:	02912223          	sw	s1,36(sp)
     6fc:	02a12423          	sw	a0,40(sp)
     700:	02b12623          	sw	a1,44(sp)
     704:	02c12823          	sw	a2,48(sp)
     708:	02d12a23          	sw	a3,52(sp)
     70c:	02e12c23          	sw	a4,56(sp)
     710:	02f12e23          	sw	a5,60(sp)
     714:	05012023          	sw	a6,64(sp)
     718:	05112223          	sw	a7,68(sp)
     71c:	05212423          	sw	s2,72(sp)
     720:	05312623          	sw	s3,76(sp)
     724:	05412823          	sw	s4,80(sp)
     728:	05512a23          	sw	s5,84(sp)
     72c:	05612c23          	sw	s6,88(sp)
     730:	05712e23          	sw	s7,92(sp)
     734:	07812023          	sw	s8,96(sp)
     738:	07912223          	sw	s9,100(sp)
     73c:	07a12423          	sw	s10,104(sp)
     740:	07b12623          	sw	s11,108(sp)
     744:	07c12823          	sw	t3,112(sp)
     748:	07d12a23          	sw	t4,116(sp)
     74c:	07e12c23          	sw	t5,120(sp)
     750:	07f12e23          	sw	t6,124(sp)
     754:	34202573          	csrr	a0,mcause
     758:	01855593          	srli	a1,a0,0x18
     75c:	01f57613          	andi	a2,a0,31
     760:	00261613          	slli	a2,a2,0x2
     764:	00b60633          	add	a2,a2,a1
     768:	80000517          	auipc	a0,0x80000
     76c:	93850513          	addi	a0,a0,-1736 # 800000a0 <__neorv32_rte_vector_lut>
     770:	00a60633          	add	a2,a2,a0
     774:	00062603          	lw	a2,0(a2)
     778:	000600e7          	jalr	a2
     77c:	34202573          	csrr	a0,mcause
     780:	00054c63          	bltz	a0,798 <__neorv32_rte_core+0xcc>
     784:	00100593          	li	a1,1
     788:	00b50863          	beq	a0,a1,798 <__neorv32_rte_core+0xcc>
     78c:	341025f3          	csrr	a1,mepc
     790:	00458513          	addi	a0,a1,4
     794:	34151073          	csrw	mepc,a0
     798:	00412083          	lw	ra,4(sp)
     79c:	00c12183          	lw	gp,12(sp)
     7a0:	01012203          	lw	tp,16(sp)
     7a4:	01412283          	lw	t0,20(sp)
     7a8:	01812303          	lw	t1,24(sp)
     7ac:	01c12383          	lw	t2,28(sp)
     7b0:	02012403          	lw	s0,32(sp)
     7b4:	02412483          	lw	s1,36(sp)
     7b8:	02812503          	lw	a0,40(sp)
     7bc:	02c12583          	lw	a1,44(sp)
     7c0:	03012603          	lw	a2,48(sp)
     7c4:	03412683          	lw	a3,52(sp)
     7c8:	03812703          	lw	a4,56(sp)
     7cc:	03c12783          	lw	a5,60(sp)
     7d0:	04012803          	lw	a6,64(sp)
     7d4:	04412883          	lw	a7,68(sp)
     7d8:	04812903          	lw	s2,72(sp)
     7dc:	04c12983          	lw	s3,76(sp)
     7e0:	05012a03          	lw	s4,80(sp)
     7e4:	05412a83          	lw	s5,84(sp)
     7e8:	05812b03          	lw	s6,88(sp)
     7ec:	05c12b83          	lw	s7,92(sp)
     7f0:	06012c03          	lw	s8,96(sp)
     7f4:	06412c83          	lw	s9,100(sp)
     7f8:	06812d03          	lw	s10,104(sp)
     7fc:	06c12d83          	lw	s11,108(sp)
     800:	07012e03          	lw	t3,112(sp)
     804:	07412e83          	lw	t4,116(sp)
     808:	07812f03          	lw	t5,120(sp)
     80c:	07c12f83          	lw	t6,124(sp)
     810:	00812103          	lw	sp,8(sp)
     814:	30200073          	mret

00000818 <__neorv32_rte_puth>:
  const char hex[] = "0123456789ABCDEF";
     818:	000017b7          	lui	a5,0x1
     81c:	5c478793          	addi	a5,a5,1476 # 15c4 <__fini_array_end+0x70>
     820:	0007a583          	lw	a1,0(a5)
     824:	0047a603          	lw	a2,4(a5)
     828:	0087a683          	lw	a3,8(a5)
     82c:	00c7a703          	lw	a4,12(a5)
     830:	0107c783          	lbu	a5,16(a5)
static void __neorv32_rte_puth(uint32_t num) {
     834:	fd010113          	addi	sp,sp,-48
     838:	02912223          	sw	s1,36(sp)
     83c:	00050493          	mv	s1,a0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     840:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_puth(uint32_t num) {
     844:	02112623          	sw	ra,44(sp)
  const char hex[] = "0123456789ABCDEF";
     848:	00b12623          	sw	a1,12(sp)
     84c:	00c12823          	sw	a2,16(sp)
     850:	00d12a23          	sw	a3,20(sp)
     854:	00e12c23          	sw	a4,24(sp)
     858:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     85c:	760000ef          	jal	fbc <neorv32_uart_available>
     860:	00051a63          	bnez	a0,874 <__neorv32_rte_puth+0x5c>
}
     864:	02c12083          	lw	ra,44(sp)
     868:	02412483          	lw	s1,36(sp)
     86c:	03010113          	addi	sp,sp,48
     870:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
     874:	03000593          	li	a1,48
     878:	fff50537          	lui	a0,0xfff50
     87c:	02812423          	sw	s0,40(sp)
     880:	03212023          	sw	s2,32(sp)
     884:	001000ef          	jal	1084 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     888:	07800593          	li	a1,120
     88c:	fff50537          	lui	a0,0xfff50
     890:	7f4000ef          	jal	1084 <neorv32_uart_putc>
     894:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
     898:	ffc00913          	li	s2,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     89c:	0084d7b3          	srl	a5,s1,s0
     8a0:	00f7f793          	andi	a5,a5,15
     8a4:	00f107b3          	add	a5,sp,a5
     8a8:	00c7c583          	lbu	a1,12(a5)
     8ac:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     8b0:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     8b4:	7d0000ef          	jal	1084 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     8b8:	ff2412e3          	bne	s0,s2,89c <__neorv32_rte_puth+0x84>
     8bc:	02812403          	lw	s0,40(sp)
}
     8c0:	02c12083          	lw	ra,44(sp)
     8c4:	02012903          	lw	s2,32(sp)
     8c8:	02412483          	lw	s1,36(sp)
     8cc:	03010113          	addi	sp,sp,48
     8d0:	00008067          	ret

000008d4 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
     8d4:	ff010113          	addi	sp,sp,-16
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8d8:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
     8dc:	00112623          	sw	ra,12(sp)
     8e0:	00812423          	sw	s0,8(sp)
     8e4:	00912223          	sw	s1,4(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8e8:	6d4000ef          	jal	fbc <neorv32_uart_available>
     8ec:	0c051463          	bnez	a0,9b4 <__neorv32_rte_panic+0xe0>
     8f0:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
     8f4:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8f8:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
     8fc:	08078e63          	beqz	a5,998 <__neorv32_rte_panic+0xc4>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     900:	6bc000ef          	jal	fbc <neorv32_uart_available>
     904:	0c051263          	bnez	a0,9c8 <__neorv32_rte_panic+0xf4>
     908:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
     90c:	00b7d713          	srli	a4,a5,0xb
     910:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     914:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
     918:	04070263          	beqz	a4,95c <__neorv32_rte_panic+0x88>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     91c:	6a0000ef          	jal	fbc <neorv32_uart_available>
     920:	0a051e63          	bnez	a0,9dc <__neorv32_rte_panic+0x108>
     924:	34202473          	csrr	s0,mcause
  switch (cause) {
     928:	00b00793          	li	a5,11
     92c:	0487fa63          	bgeu	a5,s0,980 <__neorv32_rte_panic+0xac>
     930:	800007b7          	lui	a5,0x80000
     934:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
     938:	00f407b3          	add	a5,s0,a5
     93c:	01c00713          	li	a4,28
     940:	0af76863          	bltu	a4,a5,9f0 <__neorv32_rte_panic+0x11c>
     944:	00002737          	lui	a4,0x2
     948:	00279793          	slli	a5,a5,0x2
     94c:	90870713          	addi	a4,a4,-1784 # 1908 <mixed_a.1+0x10>
     950:	00e787b3          	add	a5,a5,a4
     954:	0007a783          	lw	a5,0(a5)
     958:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     95c:	660000ef          	jal	fbc <neorv32_uart_available>
     960:	fc0502e3          	beqz	a0,924 <__neorv32_rte_panic+0x50>
    neorv32_uart_puts(NEORV32_UART0, s);
     964:	000015b7          	lui	a1,0x1
     968:	60858593          	addi	a1,a1,1544 # 1608 <__fini_array_end+0xb4>
     96c:	fff50537          	lui	a0,0xfff50
     970:	728000ef          	jal	1098 <neorv32_uart_puts>
     974:	34202473          	csrr	s0,mcause
  switch (cause) {
     978:	00b00793          	li	a5,11
     97c:	fa87eae3          	bltu	a5,s0,930 <__neorv32_rte_panic+0x5c>
     980:	00002737          	lui	a4,0x2
     984:	97c70713          	addi	a4,a4,-1668 # 197c <mixed_a.1+0x84>
     988:	00241793          	slli	a5,s0,0x2
     98c:	00e787b3          	add	a5,a5,a4
     990:	0007a783          	lw	a5,0(a5)
     994:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     998:	624000ef          	jal	fbc <neorv32_uart_available>
     99c:	f60506e3          	beqz	a0,908 <__neorv32_rte_panic+0x34>
    neorv32_uart_puts(NEORV32_UART0, s);
     9a0:	000015b7          	lui	a1,0x1
     9a4:	5fc58593          	addi	a1,a1,1532 # 15fc <__fini_array_end+0xa8>
     9a8:	fff50537          	lui	a0,0xfff50
     9ac:	6ec000ef          	jal	1098 <neorv32_uart_puts>
     9b0:	f59ff06f          	j	908 <__neorv32_rte_panic+0x34>
     9b4:	000015b7          	lui	a1,0x1
     9b8:	5d858593          	addi	a1,a1,1496 # 15d8 <__fini_array_end+0x84>
     9bc:	fff50537          	lui	a0,0xfff50
     9c0:	6d8000ef          	jal	1098 <neorv32_uart_puts>
     9c4:	f2dff06f          	j	8f0 <__neorv32_rte_panic+0x1c>
     9c8:	000015b7          	lui	a1,0x1
     9cc:	5f458593          	addi	a1,a1,1524 # 15f4 <__fini_array_end+0xa0>
     9d0:	fff50537          	lui	a0,0xfff50
     9d4:	6c4000ef          	jal	1098 <neorv32_uart_puts>
     9d8:	f31ff06f          	j	908 <__neorv32_rte_panic+0x34>
     9dc:	000015b7          	lui	a1,0x1
     9e0:	60458593          	addi	a1,a1,1540 # 1604 <__fini_array_end+0xb0>
     9e4:	fff50537          	lui	a0,0xfff50
     9e8:	6b0000ef          	jal	1098 <neorv32_uart_puts>
     9ec:	f39ff06f          	j	924 <__neorv32_rte_panic+0x50>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9f0:	fff50537          	lui	a0,0xfff50
     9f4:	5c8000ef          	jal	fbc <neorv32_uart_available>
     9f8:	54051263          	bnez	a0,f3c <__neorv32_rte_panic_halt+0x4bc>
    default:                     __neorv32_rte_puts("Unknown trap cause "); __neorv32_rte_puth(cause); fatal = 1; break;
     9fc:	00040513          	mv	a0,s0
     a00:	e19ff0ef          	jal	818 <__neorv32_rte_puth>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     a04:	00100493          	li	s1,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a08:	fff50537          	lui	a0,0xfff50
     a0c:	5b0000ef          	jal	fbc <neorv32_uart_available>
     a10:	0e051063          	bnez	a0,af0 <__neorv32_rte_panic_halt+0x70>
     a14:	34102573          	csrr	a0,mepc
  __neorv32_rte_puth(neorv32_cpu_csr_read(CSR_MEPC));
     a18:	e01ff0ef          	jal	818 <__neorv32_rte_puth>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a1c:	fff50537          	lui	a0,0xfff50
     a20:	59c000ef          	jal	fbc <neorv32_uart_available>
     a24:	0e051863          	bnez	a0,b14 <__neorv32_rte_panic_halt+0x94>
     a28:	34302573          	csrr	a0,mtval
  __neorv32_rte_puth(neorv32_cpu_csr_read(CSR_MTVAL));
     a2c:	dedff0ef          	jal	818 <__neorv32_rte_puth>
  if (((int32_t)cause) < 0) { // is interrupt
     a30:	02044463          	bltz	s0,a58 <__neorv32_rte_panic+0x184>
  if (fatal) {
     a34:	04049063          	bnez	s1,a74 <__neorv32_rte_panic+0x1a0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a38:	fff50537          	lui	a0,0xfff50
     a3c:	580000ef          	jal	fbc <neorv32_uart_available>
     a40:	04051a63          	bnez	a0,a94 <__neorv32_rte_panic_halt+0x14>
}
     a44:	00c12083          	lw	ra,12(sp)
     a48:	00812403          	lw	s0,8(sp)
     a4c:	00412483          	lw	s1,4(sp)
     a50:	01010113          	addi	sp,sp,16
     a54:	00008067          	ret
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a58:	fff50537          	lui	a0,0xfff50
     a5c:	560000ef          	jal	fbc <neorv32_uart_available>
     a60:	4c051463          	bnez	a0,f28 <__neorv32_rte_panic_halt+0x4a8>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
     a64:	00100793          	li	a5,1
     a68:	008797b3          	sll	a5,a5,s0
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     a6c:	3047b073          	csrc	mie,a5
  if (fatal) {
     a70:	fc0484e3          	beqz	s1,a38 <__neorv32_rte_panic+0x164>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a74:	fff50537          	lui	a0,0xfff50
     a78:	544000ef          	jal	fbc <neorv32_uart_available>
     a7c:	48051c63          	bnez	a0,f14 <__neorv32_rte_panic_halt+0x494>

00000a80 <__neorv32_rte_panic_halt>:
    asm volatile (
     a80:	10500073          	wfi
     a84:	ffdff06f          	j	a80 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a88:	fff50537          	lui	a0,0xfff50
     a8c:	530000ef          	jal	fbc <neorv32_uart_available>
     a90:	fa050ae3          	beqz	a0,a44 <__neorv32_rte_panic+0x170>
}
     a94:	00812403          	lw	s0,8(sp)
     a98:	00c12083          	lw	ra,12(sp)
     a9c:	00412483          	lw	s1,4(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
     aa0:	000025b7          	lui	a1,0x2
     aa4:	8cc58593          	addi	a1,a1,-1844 # 18cc <__fini_array_end+0x378>
     aa8:	fff50537          	lui	a0,0xfff50
}
     aac:	01010113          	addi	sp,sp,16
    neorv32_uart_puts(NEORV32_UART0, s);
     ab0:	5e80006f          	j	1098 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ab4:	fff50537          	lui	a0,0xfff50
     ab8:	504000ef          	jal	fbc <neorv32_uart_available>
     abc:	f40504e3          	beqz	a0,a04 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
     ac0:	000015b7          	lui	a1,0x1
     ac4:	63c58593          	addi	a1,a1,1596 # 163c <__fini_array_end+0xe8>
     ac8:	fff50537          	lui	a0,0xfff50
     acc:	5cc000ef          	jal	1098 <neorv32_uart_puts>
     ad0:	f35ff06f          	j	a04 <__neorv32_rte_panic+0x130>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ad4:	fff50537          	lui	a0,0xfff50
     ad8:	4e4000ef          	jal	fbc <neorv32_uart_available>
     adc:	42051063          	bnez	a0,efc <__neorv32_rte_panic_halt+0x47c>
  uint32_t fatal = 0;
     ae0:	00000493          	li	s1,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ae4:	fff50537          	lui	a0,0xfff50
     ae8:	4d4000ef          	jal	fbc <neorv32_uart_available>
     aec:	f20504e3          	beqz	a0,a14 <__neorv32_rte_panic+0x140>
    neorv32_uart_puts(NEORV32_UART0, s);
     af0:	000025b7          	lui	a1,0x2
     af4:	87458593          	addi	a1,a1,-1932 # 1874 <__fini_array_end+0x320>
     af8:	fff50537          	lui	a0,0xfff50
     afc:	59c000ef          	jal	1098 <neorv32_uart_puts>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
     b00:	34102573          	csrr	a0,mepc
  __neorv32_rte_puth(neorv32_cpu_csr_read(CSR_MEPC));
     b04:	d15ff0ef          	jal	818 <__neorv32_rte_puth>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b08:	fff50537          	lui	a0,0xfff50
     b0c:	4b0000ef          	jal	fbc <neorv32_uart_available>
     b10:	f0050ce3          	beqz	a0,a28 <__neorv32_rte_panic+0x154>
    neorv32_uart_puts(NEORV32_UART0, s);
     b14:	000025b7          	lui	a1,0x2
     b18:	87c58593          	addi	a1,a1,-1924 # 187c <__fini_array_end+0x328>
     b1c:	fff50537          	lui	a0,0xfff50
     b20:	578000ef          	jal	1098 <neorv32_uart_puts>
     b24:	f05ff06f          	j	a28 <__neorv32_rte_panic+0x154>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b28:	fff50537          	lui	a0,0xfff50
     b2c:	490000ef          	jal	fbc <neorv32_uart_available>
     b30:	fa0508e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     b34:	000015b7          	lui	a1,0x1
     b38:	65c58593          	addi	a1,a1,1628 # 165c <__fini_array_end+0x108>
     b3c:	fff50537          	lui	a0,0xfff50
     b40:	558000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     b44:	00000493          	li	s1,0
     b48:	f9dff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b4c:	fff50537          	lui	a0,0xfff50
     b50:	46c000ef          	jal	fbc <neorv32_uart_available>
     b54:	f80506e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     b58:	000015b7          	lui	a1,0x1
     b5c:	67458593          	addi	a1,a1,1652 # 1674 <__fini_array_end+0x120>
     b60:	fff50537          	lui	a0,0xfff50
     b64:	534000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     b68:	00000493          	li	s1,0
     b6c:	f79ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b70:	fff50537          	lui	a0,0xfff50
     b74:	448000ef          	jal	fbc <neorv32_uart_available>
     b78:	f60504e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     b7c:	000015b7          	lui	a1,0x1
     b80:	68c58593          	addi	a1,a1,1676 # 168c <__fini_array_end+0x138>
     b84:	fff50537          	lui	a0,0xfff50
     b88:	510000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     b8c:	00000493          	li	s1,0
     b90:	f55ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b94:	fff50537          	lui	a0,0xfff50
     b98:	424000ef          	jal	fbc <neorv32_uart_available>
     b9c:	f40502e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     ba0:	000015b7          	lui	a1,0x1
     ba4:	6a058593          	addi	a1,a1,1696 # 16a0 <__fini_array_end+0x14c>
     ba8:	fff50537          	lui	a0,0xfff50
     bac:	4ec000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     bb0:	00000493          	li	s1,0
     bb4:	f31ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     bb8:	fff50537          	lui	a0,0xfff50
     bbc:	400000ef          	jal	fbc <neorv32_uart_available>
     bc0:	f20500e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     bc4:	000015b7          	lui	a1,0x1
     bc8:	6bc58593          	addi	a1,a1,1724 # 16bc <__fini_array_end+0x168>
     bcc:	fff50537          	lui	a0,0xfff50
     bd0:	4c8000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     bd4:	00000493          	li	s1,0
     bd8:	f0dff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     bdc:	fff50537          	lui	a0,0xfff50
     be0:	3dc000ef          	jal	fbc <neorv32_uart_available>
     be4:	ee050ee3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     be8:	000015b7          	lui	a1,0x1
     bec:	6d058593          	addi	a1,a1,1744 # 16d0 <__fini_array_end+0x17c>
     bf0:	fff50537          	lui	a0,0xfff50
     bf4:	4a4000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     bf8:	00000493          	li	s1,0
     bfc:	ee9ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c00:	fff50537          	lui	a0,0xfff50
     c04:	3b8000ef          	jal	fbc <neorv32_uart_available>
     c08:	ec050ce3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     c0c:	000015b7          	lui	a1,0x1
     c10:	6f058593          	addi	a1,a1,1776 # 16f0 <__fini_array_end+0x19c>
     c14:	fff50537          	lui	a0,0xfff50
     c18:	480000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     c1c:	00000493          	li	s1,0
     c20:	ec5ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c24:	fff50537          	lui	a0,0xfff50
     c28:	394000ef          	jal	fbc <neorv32_uart_available>
     c2c:	2a051c63          	bnez	a0,ee4 <__neorv32_rte_panic_halt+0x464>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     c30:	00040493          	mv	s1,s0
     c34:	dd5ff06f          	j	a08 <__neorv32_rte_panic+0x134>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c38:	fff50537          	lui	a0,0xfff50
     c3c:	380000ef          	jal	fbc <neorv32_uart_available>
     c40:	ea0500e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     c44:	000015b7          	lui	a1,0x1
     c48:	76858593          	addi	a1,a1,1896 # 1768 <__fini_array_end+0x214>
     c4c:	fff50537          	lui	a0,0xfff50
     c50:	448000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     c54:	00000493          	li	s1,0
     c58:	e8dff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c5c:	fff50537          	lui	a0,0xfff50
     c60:	35c000ef          	jal	fbc <neorv32_uart_available>
     c64:	e6050ee3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     c68:	000015b7          	lui	a1,0x1
     c6c:	75458593          	addi	a1,a1,1876 # 1754 <__fini_array_end+0x200>
     c70:	fff50537          	lui	a0,0xfff50
     c74:	424000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     c78:	00000493          	li	s1,0
     c7c:	e69ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c80:	fff50537          	lui	a0,0xfff50
     c84:	338000ef          	jal	fbc <neorv32_uart_available>
     c88:	e4050ce3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     c8c:	000015b7          	lui	a1,0x1
     c90:	73c58593          	addi	a1,a1,1852 # 173c <__fini_array_end+0x1e8>
     c94:	fff50537          	lui	a0,0xfff50
     c98:	400000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     c9c:	00000493          	li	s1,0
     ca0:	e45ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ca4:	fff50537          	lui	a0,0xfff50
     ca8:	314000ef          	jal	fbc <neorv32_uart_available>
     cac:	e2050ae3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     cb0:	000015b7          	lui	a1,0x1
     cb4:	72858593          	addi	a1,a1,1832 # 1728 <__fini_array_end+0x1d4>
     cb8:	fff50537          	lui	a0,0xfff50
     cbc:	3dc000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     cc0:	00000493          	li	s1,0
     cc4:	e21ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     cc8:	fff50537          	lui	a0,0xfff50
     ccc:	2f0000ef          	jal	fbc <neorv32_uart_available>
     cd0:	e00508e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     cd4:	000025b7          	lui	a1,0x2
     cd8:	85058593          	addi	a1,a1,-1968 # 1850 <__fini_array_end+0x2fc>
     cdc:	fff50537          	lui	a0,0xfff50
     ce0:	3b8000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     ce4:	00000493          	li	s1,0
     ce8:	dfdff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     cec:	fff50537          	lui	a0,0xfff50
     cf0:	2cc000ef          	jal	fbc <neorv32_uart_available>
     cf4:	de0506e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     cf8:	000015b7          	lui	a1,0x1
     cfc:	77858593          	addi	a1,a1,1912 # 1778 <__fini_array_end+0x224>
     d00:	fff50537          	lui	a0,0xfff50
     d04:	394000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     d08:	00000493          	li	s1,0
     d0c:	dd9ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d10:	fff50537          	lui	a0,0xfff50
     d14:	2a8000ef          	jal	fbc <neorv32_uart_available>
     d18:	dc0504e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     d1c:	000025b7          	lui	a1,0x2
     d20:	84058593          	addi	a1,a1,-1984 # 1840 <__fini_array_end+0x2ec>
     d24:	fff50537          	lui	a0,0xfff50
     d28:	370000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     d2c:	00000493          	li	s1,0
     d30:	db5ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d34:	fff50537          	lui	a0,0xfff50
     d38:	284000ef          	jal	fbc <neorv32_uart_available>
     d3c:	da0502e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     d40:	000025b7          	lui	a1,0x2
     d44:	82c58593          	addi	a1,a1,-2004 # 182c <__fini_array_end+0x2d8>
     d48:	fff50537          	lui	a0,0xfff50
     d4c:	34c000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     d50:	00000493          	li	s1,0
     d54:	d91ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d58:	fff50537          	lui	a0,0xfff50
     d5c:	260000ef          	jal	fbc <neorv32_uart_available>
     d60:	d80500e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     d64:	000025b7          	lui	a1,0x2
     d68:	81c58593          	addi	a1,a1,-2020 # 181c <__fini_array_end+0x2c8>
     d6c:	fff50537          	lui	a0,0xfff50
     d70:	328000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     d74:	00000493          	li	s1,0
     d78:	d6dff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d7c:	fff50537          	lui	a0,0xfff50
     d80:	23c000ef          	jal	fbc <neorv32_uart_available>
     d84:	d4050ee3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     d88:	000025b7          	lui	a1,0x2
     d8c:	80c58593          	addi	a1,a1,-2036 # 180c <__fini_array_end+0x2b8>
     d90:	fff50537          	lui	a0,0xfff50
     d94:	304000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     d98:	00000493          	li	s1,0
     d9c:	d49ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     da0:	fff50537          	lui	a0,0xfff50
     da4:	218000ef          	jal	fbc <neorv32_uart_available>
     da8:	d2050ce3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     dac:	000015b7          	lui	a1,0x1
     db0:	7fc58593          	addi	a1,a1,2044 # 17fc <__fini_array_end+0x2a8>
     db4:	fff50537          	lui	a0,0xfff50
     db8:	2e0000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     dbc:	00000493          	li	s1,0
     dc0:	d25ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     dc4:	fff50537          	lui	a0,0xfff50
     dc8:	1f4000ef          	jal	fbc <neorv32_uart_available>
     dcc:	d0050ae3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     dd0:	000015b7          	lui	a1,0x1
     dd4:	7ec58593          	addi	a1,a1,2028 # 17ec <__fini_array_end+0x298>
     dd8:	fff50537          	lui	a0,0xfff50
     ddc:	2bc000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     de0:	00000493          	li	s1,0
     de4:	d01ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     de8:	fff50537          	lui	a0,0xfff50
     dec:	1d0000ef          	jal	fbc <neorv32_uart_available>
     df0:	ce0508e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     df4:	000015b7          	lui	a1,0x1
     df8:	7dc58593          	addi	a1,a1,2012 # 17dc <__fini_array_end+0x288>
     dfc:	fff50537          	lui	a0,0xfff50
     e00:	298000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     e04:	00000493          	li	s1,0
     e08:	cddff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e0c:	fff50537          	lui	a0,0xfff50
     e10:	1ac000ef          	jal	fbc <neorv32_uart_available>
     e14:	cc0506e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     e18:	000015b7          	lui	a1,0x1
     e1c:	7cc58593          	addi	a1,a1,1996 # 17cc <__fini_array_end+0x278>
     e20:	fff50537          	lui	a0,0xfff50
     e24:	274000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     e28:	00000493          	li	s1,0
     e2c:	cb9ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e30:	fff50537          	lui	a0,0xfff50
     e34:	188000ef          	jal	fbc <neorv32_uart_available>
     e38:	ca0504e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     e3c:	000015b7          	lui	a1,0x1
     e40:	7bc58593          	addi	a1,a1,1980 # 17bc <__fini_array_end+0x268>
     e44:	fff50537          	lui	a0,0xfff50
     e48:	250000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     e4c:	00000493          	li	s1,0
     e50:	c95ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e54:	fff50537          	lui	a0,0xfff50
     e58:	164000ef          	jal	fbc <neorv32_uart_available>
     e5c:	c80502e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     e60:	000015b7          	lui	a1,0x1
     e64:	7a858593          	addi	a1,a1,1960 # 17a8 <__fini_array_end+0x254>
     e68:	fff50537          	lui	a0,0xfff50
     e6c:	22c000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     e70:	00000493          	li	s1,0
     e74:	c71ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e78:	fff50537          	lui	a0,0xfff50
     e7c:	140000ef          	jal	fbc <neorv32_uart_available>
     e80:	c60500e3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     e84:	000015b7          	lui	a1,0x1
     e88:	79858593          	addi	a1,a1,1944 # 1798 <__fini_array_end+0x244>
     e8c:	fff50537          	lui	a0,0xfff50
     e90:	208000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     e94:	00000493          	li	s1,0
     e98:	c4dff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e9c:	fff50537          	lui	a0,0xfff50
     ea0:	11c000ef          	jal	fbc <neorv32_uart_available>
     ea4:	c2050ee3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     ea8:	000015b7          	lui	a1,0x1
     eac:	78858593          	addi	a1,a1,1928 # 1788 <__fini_array_end+0x234>
     eb0:	fff50537          	lui	a0,0xfff50
     eb4:	1e4000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     eb8:	00000493          	li	s1,0
     ebc:	c29ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ec0:	fff50537          	lui	a0,0xfff50
     ec4:	0f8000ef          	jal	fbc <neorv32_uart_available>
     ec8:	c0050ce3          	beqz	a0,ae0 <__neorv32_rte_panic_halt+0x60>
    neorv32_uart_puts(NEORV32_UART0, s);
     ecc:	000015b7          	lui	a1,0x1
     ed0:	71058593          	addi	a1,a1,1808 # 1710 <__fini_array_end+0x1bc>
     ed4:	fff50537          	lui	a0,0xfff50
     ed8:	1c0000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     edc:	00000493          	li	s1,0
     ee0:	c05ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
    neorv32_uart_puts(NEORV32_UART0, s);
     ee4:	000015b7          	lui	a1,0x1
     ee8:	60c58593          	addi	a1,a1,1548 # 160c <__fini_array_end+0xb8>
     eec:	fff50537          	lui	a0,0xfff50
     ef0:	1a8000ef          	jal	1098 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     ef4:	00040493          	mv	s1,s0
     ef8:	b11ff06f          	j	a08 <__neorv32_rte_panic+0x134>
    neorv32_uart_puts(NEORV32_UART0, s);
     efc:	000015b7          	lui	a1,0x1
     f00:	62858593          	addi	a1,a1,1576 # 1628 <__fini_array_end+0xd4>
     f04:	fff50537          	lui	a0,0xfff50
     f08:	190000ef          	jal	1098 <neorv32_uart_puts>
  uint32_t fatal = 0;
     f0c:	00000493          	li	s1,0
     f10:	bd5ff06f          	j	ae4 <__neorv32_rte_panic_halt+0x64>
    neorv32_uart_puts(NEORV32_UART0, s);
     f14:	000025b7          	lui	a1,0x2
     f18:	89c58593          	addi	a1,a1,-1892 # 189c <__fini_array_end+0x348>
     f1c:	fff50537          	lui	a0,0xfff50
     f20:	178000ef          	jal	1098 <neorv32_uart_puts>
     f24:	b5dff06f          	j	a80 <__neorv32_rte_panic_halt>
     f28:	000025b7          	lui	a1,0x2
     f2c:	88458593          	addi	a1,a1,-1916 # 1884 <__fini_array_end+0x330>
     f30:	fff50537          	lui	a0,0xfff50
     f34:	164000ef          	jal	1098 <neorv32_uart_puts>
     f38:	b2dff06f          	j	a64 <__neorv32_rte_panic+0x190>
     f3c:	000025b7          	lui	a1,0x2
     f40:	86058593          	addi	a1,a1,-1952 # 1860 <__fini_array_end+0x30c>
     f44:	fff50537          	lui	a0,0xfff50
     f48:	150000ef          	jal	1098 <neorv32_uart_puts>
     f4c:	ab1ff06f          	j	9fc <__neorv32_rte_panic+0x128>

00000f50 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     f50:	000027b7          	lui	a5,0x2
     f54:	80078793          	addi	a5,a5,-2048 # 1800 <__fini_array_end+0x2ac>
     f58:	30079073          	csrw	mstatus,a5
     f5c:	00000793          	li	a5,0
     f60:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
     f64:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
     f68:	04079063          	bnez	a5,fa8 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
     f6c:	000015b7          	lui	a1,0x1
     f70:	80000637          	lui	a2,0x80000
     f74:	8d458593          	addi	a1,a1,-1836 # 8d4 <__neorv32_rte_panic>
     f78:	0a060613          	addi	a2,a2,160 # 800000a0 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
     f7c:	00000713          	li	a4,0
     f80:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
     f84:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
     f88:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
     f8c:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
     f90:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
     f94:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
     f98:	00f607b3          	add	a5,a2,a5
     f9c:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
     fa0:	00170713          	addi	a4,a4,1
     fa4:	fea710e3          	bne	a4,a0,f84 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
     fa8:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
     fac:	6cc00793          	li	a5,1740
     fb0:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     fb4:	30579073          	csrw	mtvec,a5
}
     fb8:	00008067          	ret

00000fbc <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
     fbc:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
     fc0:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
     fc4:	02e50463          	beq	a0,a4,fec <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
     fc8:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
     fcc:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
     fd0:	00e78463          	beq	a5,a4,fd8 <neorv32_uart_available+0x1c>
  }
}
     fd4:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
     fd8:	fffe07b7          	lui	a5,0xfffe0
     fdc:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
     fe0:	020007b7          	lui	a5,0x2000
     fe4:	00f57533          	and	a0,a0,a5
}
     fe8:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
     fec:	fffe07b7          	lui	a5,0xfffe0
     ff0:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
     ff4:	000207b7          	lui	a5,0x20
     ff8:	00f57533          	and	a0,a0,a5
     ffc:	00008067          	ret

00001000 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1000:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1004:	fffe07b7          	lui	a5,0xfffe0
    1008:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    100c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1010:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1014:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1018:	3ff00593          	li	a1,1023
    101c:	00f5ea63          	bltu	a1,a5,1030 <neorv32_uart_setup+0x30>
    1020:	0300006f          	j	1050 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1024:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1028:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    102c:	00f5fe63          	bgeu	a1,a5,1048 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1030:	ffe68713          	addi	a4,a3,-2
    1034:	ffd77713          	andi	a4,a4,-3
    1038:	fe0706e3          	beqz	a4,1024 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    103c:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1040:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1044:	fef5e6e3          	bltu	a1,a5,1030 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1048:	00369693          	slli	a3,a3,0x3
    104c:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1050:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1054:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1058:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    105c:	3ff7f793          	andi	a5,a5,1023
    1060:	00d66633          	or	a2,a2,a3
    1064:	00679793          	slli	a5,a5,0x6
    1068:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    106c:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1070:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1074:	00d50463          	beq	a0,a3,107c <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1078:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    107c:	00e52023          	sw	a4,0(a0)
}
    1080:	00008067          	ret

00001084 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1084:	00052783          	lw	a5,0(a0)
    1088:	00c79713          	slli	a4,a5,0xc
    108c:	fe075ce3          	bgez	a4,1084 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1090:	00b52223          	sw	a1,4(a0)
}
    1094:	00008067          	ret

00001098 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1098:	0005c683          	lbu	a3,0(a1)
    109c:	02068863          	beqz	a3,10cc <neorv32_uart_puts+0x34>
    10a0:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    10a4:	00d00813          	li	a6,13
    if (c == '\n') {
    10a8:	00a00593          	li	a1,10
    10ac:	02b68263          	beq	a3,a1,10d0 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    10b0:	00052783          	lw	a5,0(a0)
    10b4:	00c79713          	slli	a4,a5,0xc
    10b8:	fe075ce3          	bgez	a4,10b0 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    10bc:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    10c0:	00064683          	lbu	a3,0(a2)
    10c4:	00160613          	addi	a2,a2,1
    10c8:	fe0692e3          	bnez	a3,10ac <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    10cc:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    10d0:	00052783          	lw	a5,0(a0)
    10d4:	00c79713          	slli	a4,a5,0xc
    10d8:	fe075ce3          	bgez	a4,10d0 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    10dc:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    10e0:	fd1ff06f          	j	10b0 <neorv32_uart_puts+0x18>

000010e4 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    10e4:	fa010113          	addi	sp,sp,-96
    10e8:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    10ec:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    10f0:	00012e23          	sw	zero,28(sp)
    10f4:	02012023          	sw	zero,32(sp)
    10f8:	02012223          	sw	zero,36(sp)
    10fc:	02012423          	sw	zero,40(sp)
    1100:	02012623          	sw	zero,44(sp)
    1104:	02012823          	sw	zero,48(sp)
    1108:	02012a23          	sw	zero,52(sp)
    110c:	02012c23          	sw	zero,56(sp)
    1110:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1114:	0a070e63          	beqz	a4,11d0 <neorv32_uart_vprintf+0xec>
    1118:	05212823          	sw	s2,80(sp)
    111c:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1120:	00002937          	lui	s2,0x2
      switch (c) {
    1124:	000029b7          	lui	s3,0x2
    1128:	04812c23          	sw	s0,88(sp)
    112c:	04912a23          	sw	s1,84(sp)
    1130:	05412423          	sw	s4,72(sp)
    1134:	00060813          	mv	a6,a2
    1138:	05512223          	sw	s5,68(sp)
    113c:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1140:	a0590913          	addi	s2,s2,-1531 # 1a05 <_ctype_+0x1>
      switch (c) {
    1144:	9ac98993          	addi	s3,s3,-1620 # 19ac <mixed_a.1+0xb4>
  while ((c = *format++)) {
    1148:	00158613          	addi	a2,a1,1
    if (c == '%') {
    114c:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1150:	00a00a13          	li	s4,10
    if (c == '%') {
    1154:	0c971063          	bne	a4,s1,1214 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1158:	0015c783          	lbu	a5,1(a1)
    115c:	00100693          	li	a3,1
    1160:	00258a93          	addi	s5,a1,2
    1164:	01278733          	add	a4,a5,s2
    1168:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    116c:	00377713          	andi	a4,a4,3
    1170:	0cd70063          	beq	a4,a3,1230 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1174:	02978063          	beq	a5,s1,1194 <neorv32_uart_vprintf+0xb0>
    1178:	f9d78713          	addi	a4,a5,-99
    117c:	01500693          	li	a3,21
    1180:	04e6ee63          	bltu	a3,a4,11dc <neorv32_uart_vprintf+0xf8>
    1184:	00271713          	slli	a4,a4,0x2
    1188:	01370733          	add	a4,a4,s3
    118c:	00072703          	lw	a4,0(a4)
    1190:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1194:	00042783          	lw	a5,0(s0)
    1198:	00c79713          	slli	a4,a5,0xc
    119c:	fe075ce3          	bgez	a4,1194 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    11a0:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    11a4:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    11a8:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    11ac:	0005c703          	lbu	a4,0(a1)
    11b0:	00158613          	addi	a2,a1,1
    11b4:	fa0710e3          	bnez	a4,1154 <neorv32_uart_vprintf+0x70>
    11b8:	05812403          	lw	s0,88(sp)
    11bc:	05412483          	lw	s1,84(sp)
    11c0:	05012903          	lw	s2,80(sp)
    11c4:	04c12983          	lw	s3,76(sp)
    11c8:	04812a03          	lw	s4,72(sp)
    11cc:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    11d0:	05c12083          	lw	ra,92(sp)
    11d4:	06010113          	addi	sp,sp,96
    11d8:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    11dc:	00042703          	lw	a4,0(s0)
    11e0:	00c71693          	slli	a3,a4,0xc
    11e4:	fe06dce3          	bgez	a3,11dc <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    11e8:	02500713          	li	a4,37
    11ec:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    11f0:	00042703          	lw	a4,0(s0)
    11f4:	00c71693          	slli	a3,a4,0xc
    11f8:	fe06dce3          	bgez	a3,11f0 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    11fc:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1200:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1204:	0005c703          	lbu	a4,0(a1)
    1208:	00158613          	addi	a2,a1,1
    120c:	fa0706e3          	beqz	a4,11b8 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1210:	f49704e3          	beq	a4,s1,1158 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1214:	25470263          	beq	a4,s4,1458 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1218:	00042783          	lw	a5,0(s0)
    121c:	00c79693          	slli	a3,a5,0xc
    1220:	fe06dce3          	bgez	a3,1218 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1224:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1228:	00060593          	mv	a1,a2
    122c:	fd9ff06f          	j	1204 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1230:	02078793          	addi	a5,a5,32
      switch (c) {
    1234:	0ff7f793          	zext.b	a5,a5
    1238:	f3dff06f          	j	1174 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    123c:	00082583          	lw	a1,0(a6)
    1240:	00480893          	addi	a7,a6,4
    1244:	01000613          	li	a2,16
    1248:	01c10513          	addi	a0,sp,28
    124c:	01112623          	sw	a7,12(sp)
    1250:	bb0ff0ef          	jal	600 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1254:	01c10513          	addi	a0,sp,28
    1258:	270000ef          	jal	14c8 <strlen>
          while (i--) { // add leading zeros
    125c:	00800793          	li	a5,8
    1260:	00c12883          	lw	a7,12(sp)
    1264:	02f50663          	beq	a0,a5,1290 <neorv32_uart_vprintf+0x1ac>
    1268:	00700693          	li	a3,7
    126c:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1270:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1274:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1278:	00042783          	lw	a5,0(s0)
    127c:	00c79713          	slli	a4,a5,0xc
    1280:	fe075ce3          	bgez	a4,1278 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1284:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1288:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    128c:	fec696e3          	bne	a3,a2,1278 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1290:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1294:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1298:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    129c:	f60684e3          	beqz	a3,1204 <neorv32_uart_vprintf+0x120>
    12a0:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    12a4:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12a8:	00d00513          	li	a0,13
    if (c == '\n') {
    12ac:	02b68663          	beq	a3,a1,12d8 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12b0:	00042783          	lw	a5,0(s0)
    12b4:	00c79713          	slli	a4,a5,0xc
    12b8:	fe075ce3          	bgez	a4,12b0 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    12bc:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12c0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    12c4:	fff64683          	lbu	a3,-1(a2)
    12c8:	fe0692e3          	bnez	a3,12ac <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    12cc:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    12d0:	000a8593          	mv	a1,s5
    12d4:	f31ff06f          	j	1204 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12d8:	00042783          	lw	a5,0(s0)
    12dc:	00c79713          	slli	a4,a5,0xc
    12e0:	fe075ce3          	bgez	a4,12d8 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12e4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12e8:	fc9ff06f          	j	12b0 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    12ec:	00082583          	lw	a1,0(a6)
    12f0:	00480893          	addi	a7,a6,4
          if (n < 0) {
    12f4:	1605ce63          	bltz	a1,1470 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    12f8:	00a00613          	li	a2,10
    12fc:	01c10513          	addi	a0,sp,28
    1300:	01112623          	sw	a7,12(sp)
    1304:	afcff0ef          	jal	600 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1308:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    130c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1310:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1314:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1318:	ee0686e3          	beqz	a3,1204 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    131c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1320:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1324:	00d00513          	li	a0,13
    if (c == '\n') {
    1328:	02b68263          	beq	a3,a1,134c <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    132c:	00042783          	lw	a5,0(s0)
    1330:	00c79713          	slli	a4,a5,0xc
    1334:	fe075ce3          	bgez	a4,132c <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1338:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    133c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1340:	fff64683          	lbu	a3,-1(a2)
    1344:	f80684e3          	beqz	a3,12cc <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1348:	feb692e3          	bne	a3,a1,132c <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    134c:	00042783          	lw	a5,0(s0)
    1350:	00c79713          	slli	a4,a5,0xc
    1354:	fe075ce3          	bgez	a4,134c <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1358:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    135c:	fd1ff06f          	j	132c <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1360:	00082683          	lw	a3,0(a6)
    1364:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1368:	00042783          	lw	a5,0(s0)
    136c:	00c79713          	slli	a4,a5,0xc
    1370:	fe075ce3          	bgez	a4,1368 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1374:	0ff6f793          	zext.b	a5,a3
    1378:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    137c:	000a8593          	mv	a1,s5
          break;
    1380:	e85ff06f          	j	1204 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1384:	00082583          	lw	a1,0(a6)
    1388:	00480893          	addi	a7,a6,4
    138c:	00a00613          	li	a2,10
    1390:	01c10513          	addi	a0,sp,28
    1394:	01112623          	sw	a7,12(sp)
    1398:	a68ff0ef          	jal	600 <neorv32_aux_itoa>
    139c:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    13a0:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    13a4:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    13a8:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    13ac:	e4068ce3          	beqz	a3,1204 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    13b0:	00a00593          	li	a1,10
  while ((c = *s++)) {
    13b4:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13b8:	00d00513          	li	a0,13
    if (c == '\n') {
    13bc:	02b68263          	beq	a3,a1,13e0 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13c0:	00042783          	lw	a5,0(s0)
    13c4:	00c79713          	slli	a4,a5,0xc
    13c8:	fe075ce3          	bgez	a4,13c0 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    13cc:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13d0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    13d4:	fff64683          	lbu	a3,-1(a2)
    13d8:	ee068ae3          	beqz	a3,12cc <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    13dc:	feb692e3          	bne	a3,a1,13c0 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13e0:	00042783          	lw	a5,0(s0)
    13e4:	00c79713          	slli	a4,a5,0xc
    13e8:	fe075ce3          	bgez	a4,13e0 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13ec:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13f0:	fd1ff06f          	j	13c0 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    13f4:	00082783          	lw	a5,0(a6)
    13f8:	00480513          	addi	a0,a6,4
    13fc:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    1400:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    1404:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1408:	de068ee3          	beqz	a3,1204 <neorv32_uart_vprintf+0x120>
    140c:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    1410:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1414:	00d00813          	li	a6,13
    if (c == '\n') {
    1418:	02b68663          	beq	a3,a1,1444 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    141c:	00042783          	lw	a5,0(s0)
    1420:	00c79713          	slli	a4,a5,0xc
    1424:	fe075ce3          	bgez	a4,141c <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1428:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    142c:	00064683          	lbu	a3,0(a2)
    1430:	00160613          	addi	a2,a2,1
    1434:	fe0692e3          	bnez	a3,1418 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1438:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    143c:	000a8593          	mv	a1,s5
    1440:	dc5ff06f          	j	1204 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1444:	00042783          	lw	a5,0(s0)
    1448:	00c79713          	slli	a4,a5,0xc
    144c:	fe075ce3          	bgez	a4,1444 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1450:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1454:	fc9ff06f          	j	141c <neorv32_uart_vprintf+0x338>
    1458:	00042783          	lw	a5,0(s0)
    145c:	00c79693          	slli	a3,a5,0xc
    1460:	fe06dce3          	bgez	a3,1458 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1464:	00d00793          	li	a5,13
    1468:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    146c:	dadff06f          	j	1218 <neorv32_uart_vprintf+0x134>
            n = -n;
    1470:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1474:	00042783          	lw	a5,0(s0)
    1478:	00c79713          	slli	a4,a5,0xc
    147c:	fe075ce3          	bgez	a4,1474 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1480:	02d00793          	li	a5,45
    1484:	00f42223          	sw	a5,4(s0)
    1488:	e71ff06f          	j	12f8 <neorv32_uart_vprintf+0x214>

0000148c <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    148c:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1490:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1494:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1498:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    149c:	00112e23          	sw	ra,28(sp)
    14a0:	02d12623          	sw	a3,44(sp)
    14a4:	02e12823          	sw	a4,48(sp)
    14a8:	02f12a23          	sw	a5,52(sp)
    14ac:	03012c23          	sw	a6,56(sp)
    14b0:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    14b4:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    14b8:	c2dff0ef          	jal	10e4 <neorv32_uart_vprintf>
  va_end(args);
}
    14bc:	01c12083          	lw	ra,28(sp)
    14c0:	04010113          	addi	sp,sp,64
    14c4:	00008067          	ret

000014c8 <strlen>:
    14c8:	00357793          	andi	a5,a0,3
    14cc:	00050713          	mv	a4,a0
    14d0:	04079c63          	bnez	a5,1528 <strlen+0x60>
    14d4:	7f7f86b7          	lui	a3,0x7f7f8
    14d8:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    14dc:	fff00593          	li	a1,-1
    14e0:	00072603          	lw	a2,0(a4)
    14e4:	00470713          	addi	a4,a4,4
    14e8:	00d677b3          	and	a5,a2,a3
    14ec:	00d787b3          	add	a5,a5,a3
    14f0:	00c7e7b3          	or	a5,a5,a2
    14f4:	00d7e7b3          	or	a5,a5,a3
    14f8:	feb784e3          	beq	a5,a1,14e0 <strlen+0x18>
    14fc:	ffc74683          	lbu	a3,-4(a4)
    1500:	40a707b3          	sub	a5,a4,a0
    1504:	04068463          	beqz	a3,154c <strlen+0x84>
    1508:	ffd74683          	lbu	a3,-3(a4)
    150c:	02068c63          	beqz	a3,1544 <strlen+0x7c>
    1510:	ffe74503          	lbu	a0,-2(a4)
    1514:	00a03533          	snez	a0,a0
    1518:	00f50533          	add	a0,a0,a5
    151c:	ffe50513          	addi	a0,a0,-2
    1520:	00008067          	ret
    1524:	fa0688e3          	beqz	a3,14d4 <strlen+0xc>
    1528:	00074783          	lbu	a5,0(a4)
    152c:	00170713          	addi	a4,a4,1
    1530:	00377693          	andi	a3,a4,3
    1534:	fe0798e3          	bnez	a5,1524 <strlen+0x5c>
    1538:	40a70733          	sub	a4,a4,a0
    153c:	fff70513          	addi	a0,a4,-1
    1540:	00008067          	ret
    1544:	ffd78513          	addi	a0,a5,-3
    1548:	00008067          	ret
    154c:	ffc78513          	addi	a0,a5,-4
    1550:	00008067          	ret
