
main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80002217          	auipc	tp,0x80002
       8:	ffc20213          	addi	tp,tp,-4 # 80002000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__neorv32_rte_vector_lut>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <block_bytes+0x3c>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	9a838393          	addi	t2,t2,-1624 # 19dc <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <incoming>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <incoming>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <incoming>
      54:	80001597          	auipc	a1,0x80001
      58:	8ac58593          	addi	a1,a1,-1876 # 80000900 <__crt0_bss_end>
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
     124:	32440413          	addi	s0,s0,804 # 1444 <__fini_array_end>
  la    x9, __init_array_end
     128:	00001497          	auipc	s1,0x1
     12c:	31c48493          	addi	s1,s1,796 # 1444 <__fini_array_end>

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
     184:	2c440413          	addi	s0,s0,708 # 1444 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00001497          	auipc	s1,0x1
     18c:	2bc48493          	addi	s1,s1,700 # 1444 <__fini_array_end>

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
        state = state * UINT32_C(1664525) + UINT32_C(1013904223);
        outgoing[i] = state;
    }
}

int main(void) {
     1c0:	f9010113          	addi	sp,sp,-112
     1c4:	06112623          	sw	ra,108(sp)
     1c8:	06812423          	sw	s0,104(sp)
     1cc:	06912223          	sw	s1,100(sp)
     1d0:	07212023          	sw	s2,96(sp)
     1d4:	05312e23          	sw	s3,92(sp)
     1d8:	05412c23          	sw	s4,88(sp)
     1dc:	05512a23          	sw	s5,84(sp)
     1e0:	05612823          	sw	s6,80(sp)
     1e4:	05712623          	sw	s7,76(sp)
     1e8:	05812423          	sw	s8,72(sp)
     1ec:	05912223          	sw	s9,68(sp)
     1f0:	05a12023          	sw	s10,64(sp)
     1f4:	03b12e23          	sw	s11,60(sp)
    neorv32_rte_setup();
     1f8:	45d000ef          	jal	e54 <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     1fc:	000055b7          	lui	a1,0x5
     200:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     204:	00000613          	li	a2,0
     208:	fff50537          	lui	a0,0xfff50
     20c:	4f1000ef          	jal	efc <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     210:	00100793          	li	a5,1
     214:	3207b073          	csrc	mcountinhibit,a5
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);

    volatile uint32_t *const window = (volatile uint32_t *)(uintptr_t)AXI_ECHO_BASE;
    uint32_t failures = 0;
    for (uint32_t block = 0; block < sizeof(block_bytes) / sizeof(block_bytes[0]); ++block) {
     218:	800007b7          	lui	a5,0x80000
     21c:	40078793          	addi	a5,a5,1024 # 80000400 <outgoing>
     220:	00f12823          	sw	a5,16(sp)
            const uint64_t empty_start = read_cycles();
            const uint64_t empty_cycles = read_cycles() - empty_start;

            const uint64_t write_start = read_cycles();
            for (uint32_t i = 0; i < words; ++i) {
                window[i] = outgoing[i];
     224:	01012503          	lw	a0,16(sp)

            failures += mismatches;
            if (empty_cycles == 0 || write_cycles < empty_cycles ||
                read_cycles_total < empty_cycles || write_cycles > UINT32_MAX ||
                read_cycles_total > UINT32_MAX || empty_cycles > UINT32_MAX) {
                neorv32_uart0_printf("ERROR,CYCLE_RANGE,%u,%u\n", bytes, repeat);
     228:	000017b7          	lui	a5,0x1
     22c:	fc0005b7          	lui	a1,0xfc000
    uint32_t state = UINT32_C(0x36e4b0ed) ^ (size << 8) ^ repeat;
     230:	36e4b637          	lui	a2,0x36e4b
     234:	00001ab7          	lui	s5,0x1
                window[i] = outgoing[i];
     238:	f0001a37          	lui	s4,0xf0001
     23c:	80000437          	lui	s0,0x80000
     240:	40058593          	addi	a1,a1,1024 # fc000400 <__crt0_stack_top+0x7bffe400>
    uint32_t state = UINT32_C(0x36e4b0ed) ^ (size << 8) ^ repeat;
     244:	0ed60613          	addi	a2,a2,237 # 36e4b0ed <__neorv32_rom_size+0x36e470ed>
        state = state * UINT32_C(1664525) + UINT32_C(1013904223);
     248:	00196c37          	lui	s8,0x196
     24c:	3c6efdb7          	lui	s11,0x3c6ef
                neorv32_uart0_printf("ERROR,CYCLE_RANGE,%u,%u\n", bytes, repeat);
     250:	44478793          	addi	a5,a5,1092 # 1444 <__fini_array_end>
                window[i] = outgoing[i];
     254:	40aa0a33          	sub	s4,s4,a0
     258:	00040413          	mv	s0,s0
     25c:	02b12623          	sw	a1,44(sp)
    uint32_t state = UINT32_C(0x36e4b0ed) ^ (size << 8) ^ repeat;
     260:	02c12023          	sw	a2,32(sp)
        state = state * UINT32_C(1664525) + UINT32_C(1013904223);
     264:	60dc0c13          	addi	s8,s8,1549 # 19660d <__neorv32_rom_size+0x19260d>
     268:	35fd8d93          	addi	s11,s11,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
                neorv32_uart0_printf("ERROR,CYCLE_RANGE,%u,%u\n", bytes, repeat);
     26c:	02f12223          	sw	a5,36(sp)
    uint32_t failures = 0;
     270:	00012423          	sw	zero,8(sp)
     274:	7c4a8993          	addi	s3,s5,1988 # 17c4 <block_bytes>
        const uint32_t bytes = block_bytes[block];
     278:	0009a603          	lw	a2,0(s3)
        const uint32_t words = bytes / sizeof(uint32_t);
     27c:	02c12783          	lw	a5,44(sp)
        for (uint32_t repeat = 0; repeat < REPETITIONS; ++repeat) {
     280:	00000b13          	li	s6,0
        const uint32_t words = bytes / sizeof(uint32_t);
     284:	00265493          	srli	s1,a2,0x2
        for (uint32_t repeat = 0; repeat < REPETITIONS; ++repeat) {
     288:	00f484b3          	add	s1,s1,a5
     28c:	01012783          	lw	a5,16(sp)
     290:	ffc67913          	andi	s2,a2,-4
     294:	00249493          	slli	s1,s1,0x2
    uint32_t state = UINT32_C(0x36e4b0ed) ^ (size << 8) ^ repeat;
     298:	01278d33          	add	s10,a5,s2
     29c:	00861793          	slli	a5,a2,0x8
     2a0:	01240933          	add	s2,s0,s2
     2a4:	00f12e23          	sw	a5,28(sp)
     2a8:	00c12c23          	sw	a2,24(sp)
     2ac:	03312423          	sw	s3,40(sp)
     2b0:	01c12783          	lw	a5,28(sp)
     2b4:	02012703          	lw	a4,32(sp)
     2b8:	0167c7b3          	xor	a5,a5,s6
     2bc:	00e7c7b3          	xor	a5,a5,a4
     2c0:	01012703          	lw	a4,16(sp)
        state = state * UINT32_C(1664525) + UINT32_C(1013904223);
     2c4:	038787b3          	mul	a5,a5,s8
    for (uint32_t i = 0; i < words; ++i) {
     2c8:	00470713          	addi	a4,a4,4
        state = state * UINT32_C(1664525) + UINT32_C(1013904223);
     2cc:	01b787b3          	add	a5,a5,s11
        outgoing[i] = state;
     2d0:	fef72e23          	sw	a5,-4(a4)
    for (uint32_t i = 0; i < words; ++i) {
     2d4:	ffa718e3          	bne	a4,s10,2c4 <main+0x104>
    const uint64_t value = neorv32_cpu_get_cycle();
     2d8:	280000ef          	jal	558 <neorv32_cpu_get_cycle>
     2dc:	00050a93          	mv	s5,a0
     2e0:	00058993          	mv	s3,a1
     2e4:	274000ef          	jal	558 <neorv32_cpu_get_cycle>
            const uint64_t empty_cycles = read_cycles() - empty_start;
     2e8:	41550ab3          	sub	s5,a0,s5
     2ec:	413589b3          	sub	s3,a1,s3
     2f0:	01553533          	sltu	a0,a0,s5
     2f4:	40a989b3          	sub	s3,s3,a0
    const uint64_t value = neorv32_cpu_get_cycle();
     2f8:	260000ef          	jal	558 <neorv32_cpu_get_cycle>
     2fc:	00050b93          	mv	s7,a0
     300:	00058c93          	mv	s9,a1
    __asm__ volatile ("" ::: "memory");
     304:	01012783          	lw	a5,16(sp)
                window[i] = outgoing[i];
     308:	0007a683          	lw	a3,0(a5)
     30c:	00fa0733          	add	a4,s4,a5
            for (uint32_t i = 0; i < words; ++i) {
     310:	00478793          	addi	a5,a5,4
                window[i] = outgoing[i];
     314:	00d72023          	sw	a3,0(a4)
            for (uint32_t i = 0; i < words; ++i) {
     318:	ffa798e3          	bne	a5,s10,308 <main+0x148>
    const uint64_t value = neorv32_cpu_get_cycle();
     31c:	23c000ef          	jal	558 <neorv32_cpu_get_cycle>
            const uint64_t write_cycles = read_cycles() - write_start;
     320:	417507b3          	sub	a5,a0,s7
     324:	419585b3          	sub	a1,a1,s9
     328:	00f53533          	sltu	a0,a0,a5
     32c:	00f12623          	sw	a5,12(sp)
     330:	40a587b3          	sub	a5,a1,a0
     334:	00f12a23          	sw	a5,20(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
     338:	220000ef          	jal	558 <neorv32_cpu_get_cycle>
     33c:	00050b93          	mv	s7,a0
     340:	00058c93          	mv	s9,a1
    __asm__ volatile ("" ::: "memory");
     344:	f00017b7          	lui	a5,0xf0001
                incoming[i] = window[i];
     348:	0ffff637          	lui	a2,0xffff
     34c:	0007a683          	lw	a3,0(a5) # f0001000 <__crt0_stack_top+0x6ffff000>
     350:	00c78733          	add	a4,a5,a2
     354:	00e40733          	add	a4,s0,a4
     358:	00d72023          	sw	a3,0(a4)
            for (uint32_t i = 0; i < words; ++i) {
     35c:	00478793          	addi	a5,a5,4
     360:	fef496e3          	bne	s1,a5,34c <main+0x18c>
    const uint64_t value = neorv32_cpu_get_cycle();
     364:	1f4000ef          	jal	558 <neorv32_cpu_get_cycle>
            const uint64_t read_cycles_total = read_cycles() - read_start;
     368:	41750bb3          	sub	s7,a0,s7
     36c:	01012603          	lw	a2,16(sp)
     370:	419585b3          	sub	a1,a1,s9
     374:	01753533          	sltu	a0,a0,s7
     378:	40a585b3          	sub	a1,a1,a0
     37c:	00040693          	mv	a3,s0
            uint32_t mismatches = 0;
     380:	00000c93          	li	s9,0
                mismatches += incoming[i] != outgoing[i];
     384:	0006a783          	lw	a5,0(a3)
     388:	00062703          	lw	a4,0(a2) # ffff000 <__neorv32_rom_size+0xfffb000>
            for (uint32_t i = 0; i < words; ++i) {
     38c:	00468693          	addi	a3,a3,4
     390:	00460613          	addi	a2,a2,4
                mismatches += incoming[i] != outgoing[i];
     394:	40e787b3          	sub	a5,a5,a4
     398:	00f037b3          	snez	a5,a5
     39c:	00fc8cb3          	add	s9,s9,a5
            for (uint32_t i = 0; i < words; ++i) {
     3a0:	fed912e3          	bne	s2,a3,384 <main+0x1c4>
            failures += mismatches;
     3a4:	00812703          	lw	a4,8(sp)
            if (empty_cycles == 0 || write_cycles < empty_cycles ||
     3a8:	01412683          	lw	a3,20(sp)
     3ac:	001ab793          	seqz	a5,s5
            failures += mismatches;
     3b0:	01970733          	add	a4,a4,s9
     3b4:	00e12423          	sw	a4,8(sp)
            if (empty_cycles == 0 || write_cycles < empty_cycles ||
     3b8:	40f987b3          	sub	a5,s3,a5
     3bc:	fffa8713          	addi	a4,s5,-1
     3c0:	0cd7fe63          	bgeu	a5,a3,49c <main+0x2dc>
                read_cycles_total < empty_cycles || write_cycles > UINT32_MAX ||
     3c4:	0135ee63          	bltu	a1,s3,3e0 <main+0x220>
     3c8:	00b99463          	bne	s3,a1,3d0 <main+0x210>
     3cc:	015bea63          	bltu	s7,s5,3e0 <main+0x220>
                read_cycles_total > UINT32_MAX || empty_cycles > UINT32_MAX) {
     3d0:	01412783          	lw	a5,20(sp)
     3d4:	00f9e9b3          	or	s3,s3,a5
     3d8:	00b9e9b3          	or	s3,s3,a1
     3dc:	02098263          	beqz	s3,400 <main+0x240>
                neorv32_uart0_printf("ERROR,CYCLE_RANGE,%u,%u\n", bytes, repeat);
     3e0:	01812603          	lw	a2,24(sp)
     3e4:	02412583          	lw	a1,36(sp)
     3e8:	000b0693          	mv	a3,s6
     3ec:	fff50537          	lui	a0,0xfff50
     3f0:	78d000ef          	jal	137c <neorv32_uart_printf>
                ++failures;
     3f4:	00812783          	lw	a5,8(sp)
     3f8:	00178793          	addi	a5,a5,1
     3fc:	00f12423          	sw	a5,8(sp)
            }
            neorv32_uart0_printf("RESULT,%u,%u,%u,%u,%u,%u\n", bytes, repeat,
     400:	00c12703          	lw	a4,12(sp)
     404:	01812603          	lw	a2,24(sp)
     408:	000015b7          	lui	a1,0x1
     40c:	000b8793          	mv	a5,s7
     410:	000b0693          	mv	a3,s6
     414:	000c8893          	mv	a7,s9
     418:	000a8813          	mv	a6,s5
     41c:	46058593          	addi	a1,a1,1120 # 1460 <__fini_array_end+0x1c>
     420:	fff50537          	lui	a0,0xfff50
     424:	759000ef          	jal	137c <neorv32_uart_printf>
        for (uint32_t repeat = 0; repeat < REPETITIONS; ++repeat) {
     428:	001b0b13          	addi	s6,s6,1
     42c:	00700793          	li	a5,7
     430:	e8fb10e3          	bne	s6,a5,2b0 <main+0xf0>
    for (uint32_t block = 0; block < sizeof(block_bytes) / sizeof(block_bytes[0]); ++block) {
     434:	02812983          	lw	s3,40(sp)
     438:	000017b7          	lui	a5,0x1
     43c:	7dc78793          	addi	a5,a5,2012 # 17dc <block_bytes+0x18>
     440:	00498993          	addi	s3,s3,4
     444:	e2f99ae3          	bne	s3,a5,278 <main+0xb8>
                                 (uint32_t)write_cycles, (uint32_t)read_cycles_total,
                                 (uint32_t)empty_cycles, mismatches);
        }
    }

    neorv32_uart0_puts("END_AXI_ECHO\n");
     448:	000015b7          	lui	a1,0x1
     44c:	fff50537          	lui	a0,0xfff50
     450:	47c58593          	addi	a1,a1,1148 # 147c <__fini_array_end+0x38>
     454:	335000ef          	jal	f88 <neorv32_uart_puts>
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
#endif
    return failures != 0;
}
     458:	00812783          	lw	a5,8(sp)
     45c:	06c12083          	lw	ra,108(sp)
     460:	06812403          	lw	s0,104(sp)
     464:	06412483          	lw	s1,100(sp)
     468:	06012903          	lw	s2,96(sp)
     46c:	05c12983          	lw	s3,92(sp)
     470:	05812a03          	lw	s4,88(sp)
     474:	05412a83          	lw	s5,84(sp)
     478:	05012b03          	lw	s6,80(sp)
     47c:	04c12b83          	lw	s7,76(sp)
     480:	04812c03          	lw	s8,72(sp)
     484:	04412c83          	lw	s9,68(sp)
     488:	04012d03          	lw	s10,64(sp)
     48c:	03c12d83          	lw	s11,60(sp)
     490:	00f03533          	snez	a0,a5
     494:	07010113          	addi	sp,sp,112
     498:	00008067          	ret
            if (empty_cycles == 0 || write_cycles < empty_cycles ||
     49c:	f4f692e3          	bne	a3,a5,3e0 <main+0x220>
     4a0:	00c12783          	lw	a5,12(sp)
     4a4:	f2f760e3          	bltu	a4,a5,3c4 <main+0x204>
     4a8:	f39ff06f          	j	3e0 <main+0x220>

000004ac <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     4ac:	000017b7          	lui	a5,0x1
     4b0:	48c78793          	addi	a5,a5,1164 # 148c <__fini_array_end+0x48>
     4b4:	0047a683          	lw	a3,4(a5)
     4b8:	0087a703          	lw	a4,8(a5)
     4bc:	0007a803          	lw	a6,0(a5)
     4c0:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     4c4:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     4c8:	00d12823          	sw	a3,16(sp)
     4cc:	00e12a23          	sw	a4,20(sp)
     4d0:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     4d4:	00012e23          	sw	zero,28(sp)
     4d8:	02012023          	sw	zero,32(sp)
     4dc:	02012223          	sw	zero,36(sp)
     4e0:	02012423          	sw	zero,40(sp)
     4e4:	02012623          	sw	zero,44(sp)
     4e8:	02012823          	sw	zero,48(sp)
     4ec:	02012a23          	sw	zero,52(sp)
     4f0:	02012c23          	sw	zero,56(sp)
     4f4:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     4f8:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     4fc:	ffe60693          	addi	a3,a2,-2
     500:	00e00793          	li	a5,14
     504:	03f10713          	addi	a4,sp,63
     508:	04d7e263          	bltu	a5,a3,54c <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     50c:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     510:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     514:	00058693          	mv	a3,a1
    num /= base;
     518:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     51c:	00f107b3          	add	a5,sp,a5
     520:	00c7c783          	lbu	a5,12(a5)
     524:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     528:	fec6f2e3          	bgeu	a3,a2,50c <neorv32_aux_itoa+0x60>
     52c:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     530:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     534:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     538:	00070663          	beqz	a4,544 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
     53c:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
     540:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     544:	04010713          	addi	a4,sp,64
     548:	fef714e3          	bne	a4,a5,530 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
     54c:	00050023          	sb	zero,0(a0)
}
     550:	04010113          	addi	sp,sp,64
     554:	00008067          	ret

00000558 <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
     558:	c80027f3          	rdcycleh	a5
     55c:	c0002573          	rdcycle	a0
     560:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
     564:	fef59ae3          	bne	a1,a5,558 <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
     568:	00008067          	ret

0000056c <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     56c:	34011073          	csrw	mscratch,sp
     570:	f8010113          	addi	sp,sp,-128
     574:	00112223          	sw	ra,4(sp)
     578:	340110f3          	csrrw	ra,mscratch,sp
     57c:	00112423          	sw	ra,8(sp)
     580:	00312623          	sw	gp,12(sp)
     584:	00412823          	sw	tp,16(sp)
     588:	00512a23          	sw	t0,20(sp)
     58c:	00612c23          	sw	t1,24(sp)
     590:	00712e23          	sw	t2,28(sp)
     594:	02812023          	sw	s0,32(sp)
     598:	02912223          	sw	s1,36(sp)
     59c:	02a12423          	sw	a0,40(sp)
     5a0:	02b12623          	sw	a1,44(sp)
     5a4:	02c12823          	sw	a2,48(sp)
     5a8:	02d12a23          	sw	a3,52(sp)
     5ac:	02e12c23          	sw	a4,56(sp)
     5b0:	02f12e23          	sw	a5,60(sp)
     5b4:	05012023          	sw	a6,64(sp)
     5b8:	05112223          	sw	a7,68(sp)
     5bc:	05212423          	sw	s2,72(sp)
     5c0:	05312623          	sw	s3,76(sp)
     5c4:	05412823          	sw	s4,80(sp)
     5c8:	05512a23          	sw	s5,84(sp)
     5cc:	05612c23          	sw	s6,88(sp)
     5d0:	05712e23          	sw	s7,92(sp)
     5d4:	07812023          	sw	s8,96(sp)
     5d8:	07912223          	sw	s9,100(sp)
     5dc:	07a12423          	sw	s10,104(sp)
     5e0:	07b12623          	sw	s11,108(sp)
     5e4:	07c12823          	sw	t3,112(sp)
     5e8:	07d12a23          	sw	t4,116(sp)
     5ec:	07e12c23          	sw	t5,120(sp)
     5f0:	07f12e23          	sw	t6,124(sp)
     5f4:	34202573          	csrr	a0,mcause
     5f8:	01855593          	srli	a1,a0,0x18
     5fc:	01f57613          	andi	a2,a0,31
     600:	00261613          	slli	a2,a2,0x2
     604:	00b60633          	add	a2,a2,a1
     608:	00018513          	mv	a0,gp
     60c:	00a60633          	add	a2,a2,a0
     610:	00062603          	lw	a2,0(a2)
     614:	000600e7          	jalr	a2
     618:	34202573          	csrr	a0,mcause
     61c:	00054c63          	bltz	a0,634 <__neorv32_rte_core+0xc8>
     620:	00100593          	li	a1,1
     624:	00b50863          	beq	a0,a1,634 <__neorv32_rte_core+0xc8>
     628:	341025f3          	csrr	a1,mepc
     62c:	00458513          	addi	a0,a1,4
     630:	34151073          	csrw	mepc,a0
     634:	00412083          	lw	ra,4(sp)
     638:	00c12183          	lw	gp,12(sp)
     63c:	01012203          	lw	tp,16(sp)
     640:	01412283          	lw	t0,20(sp)
     644:	01812303          	lw	t1,24(sp)
     648:	01c12383          	lw	t2,28(sp)
     64c:	02012403          	lw	s0,32(sp)
     650:	02412483          	lw	s1,36(sp)
     654:	02812503          	lw	a0,40(sp)
     658:	02c12583          	lw	a1,44(sp)
     65c:	03012603          	lw	a2,48(sp)
     660:	03412683          	lw	a3,52(sp)
     664:	03812703          	lw	a4,56(sp)
     668:	03c12783          	lw	a5,60(sp)
     66c:	04012803          	lw	a6,64(sp)
     670:	04412883          	lw	a7,68(sp)
     674:	04812903          	lw	s2,72(sp)
     678:	04c12983          	lw	s3,76(sp)
     67c:	05012a03          	lw	s4,80(sp)
     680:	05412a83          	lw	s5,84(sp)
     684:	05812b03          	lw	s6,88(sp)
     688:	05c12b83          	lw	s7,92(sp)
     68c:	06012c03          	lw	s8,96(sp)
     690:	06412c83          	lw	s9,100(sp)
     694:	06812d03          	lw	s10,104(sp)
     698:	06c12d83          	lw	s11,108(sp)
     69c:	07012e03          	lw	t3,112(sp)
     6a0:	07412e83          	lw	t4,116(sp)
     6a4:	07812f03          	lw	t5,120(sp)
     6a8:	07c12f83          	lw	t6,124(sp)
     6ac:	00812103          	lw	sp,8(sp)
     6b0:	30200073          	mret

000006b4 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
     6b4:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     6b8:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
     6bc:	02112e23          	sw	ra,60(sp)
     6c0:	02812c23          	sw	s0,56(sp)
     6c4:	02912a23          	sw	s1,52(sp)
     6c8:	03212823          	sw	s2,48(sp)
     6cc:	03312623          	sw	s3,44(sp)
     6d0:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     6d4:	7e4000ef          	jal	eb8 <neorv32_uart_available>
     6d8:	0c051463          	bnez	a0,7a0 <__neorv32_rte_panic+0xec>
     6dc:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
     6e0:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     6e4:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
     6e8:	08078e63          	beqz	a5,784 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     6ec:	7cc000ef          	jal	eb8 <neorv32_uart_available>
     6f0:	0c051263          	bnez	a0,7b4 <__neorv32_rte_panic+0x100>
     6f4:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
     6f8:	00b7d713          	srli	a4,a5,0xb
     6fc:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     700:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
     704:	04070263          	beqz	a4,748 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     708:	7b0000ef          	jal	eb8 <neorv32_uart_available>
     70c:	0a051e63          	bnez	a0,7c8 <__neorv32_rte_panic+0x114>
     710:	34202973          	csrr	s2,mcause
  switch (cause) {
     714:	00b00793          	li	a5,11
     718:	0527fa63          	bgeu	a5,s2,76c <__neorv32_rte_panic+0xb8>
     71c:	800007b7          	lui	a5,0x80000
     720:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
     724:	00f907b3          	add	a5,s2,a5
     728:	01c00713          	li	a4,28
     72c:	0af76863          	bltu	a4,a5,7dc <__neorv32_rte_panic+0x128>
     730:	00001737          	lui	a4,0x1
     734:	00279793          	slli	a5,a5,0x2
     738:	7dc70713          	addi	a4,a4,2012 # 17dc <block_bytes+0x18>
     73c:	00e787b3          	add	a5,a5,a4
     740:	0007a783          	lw	a5,0(a5)
     744:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     748:	770000ef          	jal	eb8 <neorv32_uart_available>
     74c:	fc0502e3          	beqz	a0,710 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
     750:	000015b7          	lui	a1,0x1
     754:	4d058593          	addi	a1,a1,1232 # 14d0 <__fini_array_end+0x8c>
     758:	fff50537          	lui	a0,0xfff50
     75c:	02d000ef          	jal	f88 <neorv32_uart_puts>
     760:	34202973          	csrr	s2,mcause
  switch (cause) {
     764:	00b00793          	li	a5,11
     768:	fb27eae3          	bltu	a5,s2,71c <__neorv32_rte_panic+0x68>
     76c:	00002737          	lui	a4,0x2
     770:	85070713          	addi	a4,a4,-1968 # 1850 <block_bytes+0x8c>
     774:	00291793          	slli	a5,s2,0x2
     778:	00e787b3          	add	a5,a5,a4
     77c:	0007a783          	lw	a5,0(a5)
     780:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     784:	734000ef          	jal	eb8 <neorv32_uart_available>
     788:	f60506e3          	beqz	a0,6f4 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
     78c:	000015b7          	lui	a1,0x1
     790:	4c458593          	addi	a1,a1,1220 # 14c4 <__fini_array_end+0x80>
     794:	fff50537          	lui	a0,0xfff50
     798:	7f0000ef          	jal	f88 <neorv32_uart_puts>
     79c:	f59ff06f          	j	6f4 <__neorv32_rte_panic+0x40>
     7a0:	000015b7          	lui	a1,0x1
     7a4:	4a058593          	addi	a1,a1,1184 # 14a0 <__fini_array_end+0x5c>
     7a8:	fff50537          	lui	a0,0xfff50
     7ac:	7dc000ef          	jal	f88 <neorv32_uart_puts>
     7b0:	f2dff06f          	j	6dc <__neorv32_rte_panic+0x28>
     7b4:	000015b7          	lui	a1,0x1
     7b8:	4bc58593          	addi	a1,a1,1212 # 14bc <__fini_array_end+0x78>
     7bc:	fff50537          	lui	a0,0xfff50
     7c0:	7c8000ef          	jal	f88 <neorv32_uart_puts>
     7c4:	f31ff06f          	j	6f4 <__neorv32_rte_panic+0x40>
     7c8:	000015b7          	lui	a1,0x1
     7cc:	4cc58593          	addi	a1,a1,1228 # 14cc <__fini_array_end+0x88>
     7d0:	fff50537          	lui	a0,0xfff50
     7d4:	7b4000ef          	jal	f88 <neorv32_uart_puts>
     7d8:	f39ff06f          	j	710 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     7dc:	fff50537          	lui	a0,0xfff50
     7e0:	6d8000ef          	jal	eb8 <neorv32_uart_available>
     7e4:	62051a63          	bnez	a0,e18 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
     7e8:	00001437          	lui	s0,0x1
     7ec:	7b040413          	addi	s0,s0,1968 # 17b0 <__fini_array_end+0x36c>
     7f0:	00042583          	lw	a1,0(s0)
     7f4:	00442603          	lw	a2,4(s0)
     7f8:	00842683          	lw	a3,8(s0)
     7fc:	00c42703          	lw	a4,12(s0)
     800:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     804:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     808:	00b12623          	sw	a1,12(sp)
     80c:	00c12823          	sw	a2,16(sp)
     810:	00d12a23          	sw	a3,20(sp)
     814:	00e12c23          	sw	a4,24(sp)
     818:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     81c:	69c000ef          	jal	eb8 <neorv32_uart_available>
     820:	50051a63          	bnez	a0,d34 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     824:	00100993          	li	s3,1
     828:	0480006f          	j	870 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     82c:	fff50537          	lui	a0,0xfff50
     830:	00001437          	lui	s0,0x1
     834:	684000ef          	jal	eb8 <neorv32_uart_available>
     838:	7b040413          	addi	s0,s0,1968 # 17b0 <__fini_array_end+0x36c>
     83c:	fe0504e3          	beqz	a0,824 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
     840:	000015b7          	lui	a1,0x1
     844:	50458593          	addi	a1,a1,1284 # 1504 <__fini_array_end+0xc0>
     848:	fff50537          	lui	a0,0xfff50
     84c:	73c000ef          	jal	f88 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     850:	00100993          	li	s3,1
     854:	01c0006f          	j	870 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     858:	fff50537          	lui	a0,0xfff50
     85c:	65c000ef          	jal	eb8 <neorv32_uart_available>
     860:	5e051063          	bnez	a0,e40 <__neorv32_rte_panic_halt+0x4a8>
     864:	00001437          	lui	s0,0x1
     868:	7b040413          	addi	s0,s0,1968 # 17b0 <__fini_array_end+0x36c>
  uint32_t fatal = 0;
     86c:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     870:	fff50537          	lui	a0,0xfff50
     874:	644000ef          	jal	eb8 <neorv32_uart_available>
     878:	56051263          	bnez	a0,ddc <__neorv32_rte_panic_halt+0x444>
     87c:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
     880:	00042583          	lw	a1,0(s0)
     884:	00442603          	lw	a2,4(s0)
     888:	00842683          	lw	a3,8(s0)
     88c:	00c42703          	lw	a4,12(s0)
     890:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     894:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     898:	00b12623          	sw	a1,12(sp)
     89c:	00c12823          	sw	a2,16(sp)
     8a0:	00d12a23          	sw	a3,20(sp)
     8a4:	00e12c23          	sw	a4,24(sp)
     8a8:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8ac:	60c000ef          	jal	eb8 <neorv32_uart_available>
     8b0:	4e051063          	bnez	a0,d90 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8b4:	fff50537          	lui	a0,0xfff50
     8b8:	600000ef          	jal	eb8 <neorv32_uart_available>
     8bc:	4c051063          	bnez	a0,d7c <__neorv32_rte_panic_halt+0x3e4>
     8c0:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
     8c4:	00042583          	lw	a1,0(s0)
     8c8:	00442603          	lw	a2,4(s0)
     8cc:	00842683          	lw	a3,8(s0)
     8d0:	00c42703          	lw	a4,12(s0)
     8d4:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8d8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     8dc:	00b12623          	sw	a1,12(sp)
     8e0:	00c12823          	sw	a2,16(sp)
     8e4:	00d12a23          	sw	a3,20(sp)
     8e8:	00e12c23          	sw	a4,24(sp)
     8ec:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8f0:	5c8000ef          	jal	eb8 <neorv32_uart_available>
     8f4:	02051c63          	bnez	a0,92c <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
     8f8:	06094c63          	bltz	s2,970 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
     8fc:	08099863          	bnez	s3,98c <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     900:	fff50537          	lui	a0,0xfff50
     904:	5b4000ef          	jal	eb8 <neorv32_uart_available>
     908:	0a051263          	bnez	a0,9ac <__neorv32_rte_panic_halt+0x14>
}
     90c:	03c12083          	lw	ra,60(sp)
     910:	03812403          	lw	s0,56(sp)
     914:	03412483          	lw	s1,52(sp)
     918:	03012903          	lw	s2,48(sp)
     91c:	02c12983          	lw	s3,44(sp)
     920:	02812a03          	lw	s4,40(sp)
     924:	04010113          	addi	sp,sp,64
     928:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
     92c:	03000593          	li	a1,48
     930:	fff50537          	lui	a0,0xfff50
     934:	640000ef          	jal	f74 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     938:	07800593          	li	a1,120
     93c:	fff50537          	lui	a0,0xfff50
     940:	634000ef          	jal	f74 <neorv32_uart_putc>
     944:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
     948:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     94c:	0084d7b3          	srl	a5,s1,s0
     950:	00f7f793          	andi	a5,a5,15
     954:	00f107b3          	add	a5,sp,a5
     958:	00c7c583          	lbu	a1,12(a5)
     95c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     960:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     964:	610000ef          	jal	f74 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     968:	ff4412e3          	bne	s0,s4,94c <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
     96c:	f80958e3          	bgez	s2,8fc <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     970:	fff50537          	lui	a0,0xfff50
     974:	544000ef          	jal	eb8 <neorv32_uart_available>
     978:	48051663          	bnez	a0,e04 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
     97c:	00100793          	li	a5,1
     980:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     984:	3047b073          	csrc	mie,a5
  if (fatal) {
     988:	f6098ce3          	beqz	s3,900 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     98c:	fff50537          	lui	a0,0xfff50
     990:	528000ef          	jal	eb8 <neorv32_uart_available>
     994:	44051e63          	bnez	a0,df0 <__neorv32_rte_panic_halt+0x458>

00000998 <__neorv32_rte_panic_halt>:
    asm volatile (
     998:	10500073          	wfi
     99c:	ffdff06f          	j	998 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9a0:	fff50537          	lui	a0,0xfff50
     9a4:	514000ef          	jal	eb8 <neorv32_uart_available>
     9a8:	f60502e3          	beqz	a0,90c <__neorv32_rte_panic+0x258>
}
     9ac:	03812403          	lw	s0,56(sp)
     9b0:	03c12083          	lw	ra,60(sp)
     9b4:	03412483          	lw	s1,52(sp)
     9b8:	03012903          	lw	s2,48(sp)
     9bc:	02c12983          	lw	s3,44(sp)
     9c0:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
     9c4:	000015b7          	lui	a1,0x1
     9c8:	79458593          	addi	a1,a1,1940 # 1794 <__fini_array_end+0x350>
     9cc:	fff50537          	lui	a0,0xfff50
}
     9d0:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
     9d4:	5b40006f          	j	f88 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9d8:	fff50537          	lui	a0,0xfff50
     9dc:	4dc000ef          	jal	eb8 <neorv32_uart_available>
     9e0:	44051663          	bnez	a0,e2c <__neorv32_rte_panic_halt+0x494>
     9e4:	00001437          	lui	s0,0x1
     9e8:	7b040413          	addi	s0,s0,1968 # 17b0 <__fini_array_end+0x36c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     9ec:	00090993          	mv	s3,s2
     9f0:	e81ff06f          	j	870 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9f4:	fff50537          	lui	a0,0xfff50
     9f8:	4c0000ef          	jal	eb8 <neorv32_uart_available>
     9fc:	e60504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     a00:	000015b7          	lui	a1,0x1
     a04:	56858593          	addi	a1,a1,1384 # 1568 <__fini_array_end+0x124>
     a08:	fff50537          	lui	a0,0xfff50
     a0c:	57c000ef          	jal	f88 <neorv32_uart_puts>
     a10:	e55ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a14:	fff50537          	lui	a0,0xfff50
     a18:	4a0000ef          	jal	eb8 <neorv32_uart_available>
     a1c:	e40504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     a20:	000015b7          	lui	a1,0x1
     a24:	53c58593          	addi	a1,a1,1340 # 153c <__fini_array_end+0xf8>
     a28:	fff50537          	lui	a0,0xfff50
     a2c:	55c000ef          	jal	f88 <neorv32_uart_puts>
     a30:	e35ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a34:	fff50537          	lui	a0,0xfff50
     a38:	480000ef          	jal	eb8 <neorv32_uart_available>
     a3c:	e20504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     a40:	000015b7          	lui	a1,0x1
     a44:	55458593          	addi	a1,a1,1364 # 1554 <__fini_array_end+0x110>
     a48:	fff50537          	lui	a0,0xfff50
     a4c:	53c000ef          	jal	f88 <neorv32_uart_puts>
     a50:	e15ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a54:	fff50537          	lui	a0,0xfff50
     a58:	460000ef          	jal	eb8 <neorv32_uart_available>
     a5c:	e00504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     a60:	000015b7          	lui	a1,0x1
     a64:	52458593          	addi	a1,a1,1316 # 1524 <__fini_array_end+0xe0>
     a68:	fff50537          	lui	a0,0xfff50
     a6c:	51c000ef          	jal	f88 <neorv32_uart_puts>
     a70:	df5ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a74:	fff50537          	lui	a0,0xfff50
     a78:	440000ef          	jal	eb8 <neorv32_uart_available>
     a7c:	de0504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     a80:	000015b7          	lui	a1,0x1
     a84:	59858593          	addi	a1,a1,1432 # 1598 <__fini_array_end+0x154>
     a88:	fff50537          	lui	a0,0xfff50
     a8c:	4fc000ef          	jal	f88 <neorv32_uart_puts>
     a90:	dd5ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a94:	fff50537          	lui	a0,0xfff50
     a98:	420000ef          	jal	eb8 <neorv32_uart_available>
     a9c:	dc0504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     aa0:	000015b7          	lui	a1,0x1
     aa4:	5b858593          	addi	a1,a1,1464 # 15b8 <__fini_array_end+0x174>
     aa8:	fff50537          	lui	a0,0xfff50
     aac:	4dc000ef          	jal	f88 <neorv32_uart_puts>
     ab0:	db5ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ab4:	fff50537          	lui	a0,0xfff50
     ab8:	400000ef          	jal	eb8 <neorv32_uart_available>
     abc:	da0504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     ac0:	000015b7          	lui	a1,0x1
     ac4:	58458593          	addi	a1,a1,1412 # 1584 <__fini_array_end+0x140>
     ac8:	fff50537          	lui	a0,0xfff50
     acc:	4bc000ef          	jal	f88 <neorv32_uart_puts>
     ad0:	d95ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ad4:	fff50537          	lui	a0,0xfff50
     ad8:	3e0000ef          	jal	eb8 <neorv32_uart_available>
     adc:	d80504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     ae0:	000015b7          	lui	a1,0x1
     ae4:	60458593          	addi	a1,a1,1540 # 1604 <__fini_array_end+0x1c0>
     ae8:	fff50537          	lui	a0,0xfff50
     aec:	49c000ef          	jal	f88 <neorv32_uart_puts>
     af0:	d75ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     af4:	fff50537          	lui	a0,0xfff50
     af8:	3c0000ef          	jal	eb8 <neorv32_uart_available>
     afc:	d60504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     b00:	000015b7          	lui	a1,0x1
     b04:	5f058593          	addi	a1,a1,1520 # 15f0 <__fini_array_end+0x1ac>
     b08:	fff50537          	lui	a0,0xfff50
     b0c:	47c000ef          	jal	f88 <neorv32_uart_puts>
     b10:	d55ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b14:	fff50537          	lui	a0,0xfff50
     b18:	3a0000ef          	jal	eb8 <neorv32_uart_available>
     b1c:	d40504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     b20:	000015b7          	lui	a1,0x1
     b24:	71858593          	addi	a1,a1,1816 # 1718 <__fini_array_end+0x2d4>
     b28:	fff50537          	lui	a0,0xfff50
     b2c:	45c000ef          	jal	f88 <neorv32_uart_puts>
     b30:	d35ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b34:	fff50537          	lui	a0,0xfff50
     b38:	380000ef          	jal	eb8 <neorv32_uart_available>
     b3c:	d20504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     b40:	000015b7          	lui	a1,0x1
     b44:	64058593          	addi	a1,a1,1600 # 1640 <__fini_array_end+0x1fc>
     b48:	fff50537          	lui	a0,0xfff50
     b4c:	43c000ef          	jal	f88 <neorv32_uart_puts>
     b50:	d15ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b54:	fff50537          	lui	a0,0xfff50
     b58:	360000ef          	jal	eb8 <neorv32_uart_available>
     b5c:	d00504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     b60:	000015b7          	lui	a1,0x1
     b64:	70858593          	addi	a1,a1,1800 # 1708 <__fini_array_end+0x2c4>
     b68:	fff50537          	lui	a0,0xfff50
     b6c:	41c000ef          	jal	f88 <neorv32_uart_puts>
     b70:	cf5ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b74:	fff50537          	lui	a0,0xfff50
     b78:	340000ef          	jal	eb8 <neorv32_uart_available>
     b7c:	ce0504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     b80:	000015b7          	lui	a1,0x1
     b84:	63058593          	addi	a1,a1,1584 # 1630 <__fini_array_end+0x1ec>
     b88:	fff50537          	lui	a0,0xfff50
     b8c:	3fc000ef          	jal	f88 <neorv32_uart_puts>
     b90:	cd5ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b94:	fff50537          	lui	a0,0xfff50
     b98:	320000ef          	jal	eb8 <neorv32_uart_available>
     b9c:	cc0504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     ba0:	000015b7          	lui	a1,0x1
     ba4:	61c58593          	addi	a1,a1,1564 # 161c <__fini_array_end+0x1d8>
     ba8:	fff50537          	lui	a0,0xfff50
     bac:	3dc000ef          	jal	f88 <neorv32_uart_puts>
     bb0:	cb5ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     bb4:	fff50537          	lui	a0,0xfff50
     bb8:	300000ef          	jal	eb8 <neorv32_uart_available>
     bbc:	ca0504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     bc0:	000015b7          	lui	a1,0x1
     bc4:	6f458593          	addi	a1,a1,1780 # 16f4 <__fini_array_end+0x2b0>
     bc8:	fff50537          	lui	a0,0xfff50
     bcc:	3bc000ef          	jal	f88 <neorv32_uart_puts>
     bd0:	c95ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     bd4:	fff50537          	lui	a0,0xfff50
     bd8:	2e0000ef          	jal	eb8 <neorv32_uart_available>
     bdc:	c80504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     be0:	000015b7          	lui	a1,0x1
     be4:	6e458593          	addi	a1,a1,1764 # 16e4 <__fini_array_end+0x2a0>
     be8:	fff50537          	lui	a0,0xfff50
     bec:	39c000ef          	jal	f88 <neorv32_uart_puts>
     bf0:	c75ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     bf4:	fff50537          	lui	a0,0xfff50
     bf8:	2c0000ef          	jal	eb8 <neorv32_uart_available>
     bfc:	c60504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     c00:	000015b7          	lui	a1,0x1
     c04:	6d458593          	addi	a1,a1,1748 # 16d4 <__fini_array_end+0x290>
     c08:	fff50537          	lui	a0,0xfff50
     c0c:	37c000ef          	jal	f88 <neorv32_uart_puts>
     c10:	c55ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c14:	fff50537          	lui	a0,0xfff50
     c18:	2a0000ef          	jal	eb8 <neorv32_uart_available>
     c1c:	c40504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     c20:	000015b7          	lui	a1,0x1
     c24:	6c458593          	addi	a1,a1,1732 # 16c4 <__fini_array_end+0x280>
     c28:	fff50537          	lui	a0,0xfff50
     c2c:	35c000ef          	jal	f88 <neorv32_uart_puts>
     c30:	c35ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c34:	fff50537          	lui	a0,0xfff50
     c38:	280000ef          	jal	eb8 <neorv32_uart_available>
     c3c:	c20504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     c40:	000015b7          	lui	a1,0x1
     c44:	6b458593          	addi	a1,a1,1716 # 16b4 <__fini_array_end+0x270>
     c48:	fff50537          	lui	a0,0xfff50
     c4c:	33c000ef          	jal	f88 <neorv32_uart_puts>
     c50:	c15ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c54:	fff50537          	lui	a0,0xfff50
     c58:	260000ef          	jal	eb8 <neorv32_uart_available>
     c5c:	c00504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     c60:	000015b7          	lui	a1,0x1
     c64:	6a458593          	addi	a1,a1,1700 # 16a4 <__fini_array_end+0x260>
     c68:	fff50537          	lui	a0,0xfff50
     c6c:	31c000ef          	jal	f88 <neorv32_uart_puts>
     c70:	bf5ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c74:	fff50537          	lui	a0,0xfff50
     c78:	240000ef          	jal	eb8 <neorv32_uart_available>
     c7c:	be0504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     c80:	000015b7          	lui	a1,0x1
     c84:	69458593          	addi	a1,a1,1684 # 1694 <__fini_array_end+0x250>
     c88:	fff50537          	lui	a0,0xfff50
     c8c:	2fc000ef          	jal	f88 <neorv32_uart_puts>
     c90:	bd5ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c94:	fff50537          	lui	a0,0xfff50
     c98:	220000ef          	jal	eb8 <neorv32_uart_available>
     c9c:	bc0504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     ca0:	000015b7          	lui	a1,0x1
     ca4:	68458593          	addi	a1,a1,1668 # 1684 <__fini_array_end+0x240>
     ca8:	fff50537          	lui	a0,0xfff50
     cac:	2dc000ef          	jal	f88 <neorv32_uart_puts>
     cb0:	bb5ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     cb4:	fff50537          	lui	a0,0xfff50
     cb8:	200000ef          	jal	eb8 <neorv32_uart_available>
     cbc:	ba0504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     cc0:	000015b7          	lui	a1,0x1
     cc4:	67058593          	addi	a1,a1,1648 # 1670 <__fini_array_end+0x22c>
     cc8:	fff50537          	lui	a0,0xfff50
     ccc:	2bc000ef          	jal	f88 <neorv32_uart_puts>
     cd0:	b95ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     cd4:	fff50537          	lui	a0,0xfff50
     cd8:	1e0000ef          	jal	eb8 <neorv32_uart_available>
     cdc:	b80504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     ce0:	000015b7          	lui	a1,0x1
     ce4:	66058593          	addi	a1,a1,1632 # 1660 <__fini_array_end+0x21c>
     ce8:	fff50537          	lui	a0,0xfff50
     cec:	29c000ef          	jal	f88 <neorv32_uart_puts>
     cf0:	b75ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     cf4:	fff50537          	lui	a0,0xfff50
     cf8:	1c0000ef          	jal	eb8 <neorv32_uart_available>
     cfc:	b60504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     d00:	000015b7          	lui	a1,0x1
     d04:	65058593          	addi	a1,a1,1616 # 1650 <__fini_array_end+0x20c>
     d08:	fff50537          	lui	a0,0xfff50
     d0c:	27c000ef          	jal	f88 <neorv32_uart_puts>
     d10:	b55ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d14:	fff50537          	lui	a0,0xfff50
     d18:	1a0000ef          	jal	eb8 <neorv32_uart_available>
     d1c:	b40504e3          	beqz	a0,864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     d20:	000015b7          	lui	a1,0x1
     d24:	5d858593          	addi	a1,a1,1496 # 15d8 <__fini_array_end+0x194>
     d28:	fff50537          	lui	a0,0xfff50
     d2c:	25c000ef          	jal	f88 <neorv32_uart_puts>
     d30:	b35ff06f          	j	864 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
     d34:	03000593          	li	a1,48
     d38:	fff50537          	lui	a0,0xfff50
     d3c:	238000ef          	jal	f74 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     d40:	07800593          	li	a1,120
     d44:	fff50537          	lui	a0,0xfff50
     d48:	22c000ef          	jal	f74 <neorv32_uart_putc>
     d4c:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
     d50:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     d54:	009957b3          	srl	a5,s2,s1
     d58:	00f7f793          	andi	a5,a5,15
     d5c:	00f107b3          	add	a5,sp,a5
     d60:	00c7c583          	lbu	a1,12(a5)
     d64:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     d68:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     d6c:	208000ef          	jal	f74 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     d70:	ff3492e3          	bne	s1,s3,d54 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     d74:	00100993          	li	s3,1
     d78:	af9ff06f          	j	870 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
     d7c:	000015b7          	lui	a1,0x1
     d80:	74458593          	addi	a1,a1,1860 # 1744 <__fini_array_end+0x300>
     d84:	fff50537          	lui	a0,0xfff50
     d88:	200000ef          	jal	f88 <neorv32_uart_puts>
     d8c:	b35ff06f          	j	8c0 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
     d90:	03000593          	li	a1,48
     d94:	fff50537          	lui	a0,0xfff50
     d98:	03512223          	sw	s5,36(sp)
     d9c:	1d8000ef          	jal	f74 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     da0:	07800593          	li	a1,120
     da4:	fff50537          	lui	a0,0xfff50
     da8:	1cc000ef          	jal	f74 <neorv32_uart_putc>
     dac:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
     db0:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     db4:	009a57b3          	srl	a5,s4,s1
     db8:	00f7f793          	andi	a5,a5,15
     dbc:	00f107b3          	add	a5,sp,a5
     dc0:	00c7c583          	lbu	a1,12(a5)
     dc4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     dc8:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     dcc:	1a8000ef          	jal	f74 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     dd0:	ff5492e3          	bne	s1,s5,db4 <__neorv32_rte_panic_halt+0x41c>
     dd4:	02412a83          	lw	s5,36(sp)
     dd8:	addff06f          	j	8b4 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
     ddc:	000015b7          	lui	a1,0x1
     de0:	73c58593          	addi	a1,a1,1852 # 173c <__fini_array_end+0x2f8>
     de4:	fff50537          	lui	a0,0xfff50
     de8:	1a0000ef          	jal	f88 <neorv32_uart_puts>
     dec:	a91ff06f          	j	87c <__neorv32_rte_panic+0x1c8>
     df0:	000015b7          	lui	a1,0x1
     df4:	76458593          	addi	a1,a1,1892 # 1764 <__fini_array_end+0x320>
     df8:	fff50537          	lui	a0,0xfff50
     dfc:	18c000ef          	jal	f88 <neorv32_uart_puts>
     e00:	b99ff06f          	j	998 <__neorv32_rte_panic_halt>
     e04:	000015b7          	lui	a1,0x1
     e08:	74c58593          	addi	a1,a1,1868 # 174c <__fini_array_end+0x308>
     e0c:	fff50537          	lui	a0,0xfff50
     e10:	178000ef          	jal	f88 <neorv32_uart_puts>
     e14:	b69ff06f          	j	97c <__neorv32_rte_panic+0x2c8>
     e18:	000015b7          	lui	a1,0x1
     e1c:	72858593          	addi	a1,a1,1832 # 1728 <__fini_array_end+0x2e4>
     e20:	fff50537          	lui	a0,0xfff50
     e24:	164000ef          	jal	f88 <neorv32_uart_puts>
     e28:	9c1ff06f          	j	7e8 <__neorv32_rte_panic+0x134>
     e2c:	000015b7          	lui	a1,0x1
     e30:	4d458593          	addi	a1,a1,1236 # 14d4 <__fini_array_end+0x90>
     e34:	fff50537          	lui	a0,0xfff50
     e38:	150000ef          	jal	f88 <neorv32_uart_puts>
     e3c:	ba9ff06f          	j	9e4 <__neorv32_rte_panic_halt+0x4c>
     e40:	000015b7          	lui	a1,0x1
     e44:	4f058593          	addi	a1,a1,1264 # 14f0 <__fini_array_end+0xac>
     e48:	fff50537          	lui	a0,0xfff50
     e4c:	13c000ef          	jal	f88 <neorv32_uart_puts>
     e50:	a15ff06f          	j	864 <__neorv32_rte_panic+0x1b0>

00000e54 <neorv32_rte_setup>:
     e54:	000027b7          	lui	a5,0x2
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     e58:	80078793          	addi	a5,a5,-2048 # 1800 <block_bytes+0x3c>
     e5c:	30079073          	csrw	mstatus,a5
     e60:	00000793          	li	a5,0
     e64:	30479073          	csrw	mie,a5
     e68:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
     e6c:	02079c63          	bnez	a5,ea4 <neorv32_rte_setup+0x50>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
     e70:	6b400593          	li	a1,1716
     e74:	00018613          	mv	a2,gp
    for (i=0; i<32; i++) {
     e78:	00000713          	li	a4,0
     e7c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
     e80:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
     e84:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
     e88:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
     e8c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
     e90:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
     e94:	00f607b3          	add	a5,a2,a5
     e98:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
     e9c:	00170713          	addi	a4,a4,1
     ea0:	fea710e3          	bne	a4,a0,e80 <neorv32_rte_setup+0x2c>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
     ea4:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
     ea8:	56c00793          	li	a5,1388
     eac:	ffc7f793          	andi	a5,a5,-4
     eb0:	30579073          	csrw	mtvec,a5
}
     eb4:	00008067          	ret

00000eb8 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
     eb8:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
     ebc:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
     ec0:	02e50463          	beq	a0,a4,ee8 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
     ec4:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
     ec8:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
     ecc:	00e78463          	beq	a5,a4,ed4 <neorv32_uart_available+0x1c>
  }
}
     ed0:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
     ed4:	fffe07b7          	lui	a5,0xfffe0
     ed8:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
     edc:	020007b7          	lui	a5,0x2000
     ee0:	00f57533          	and	a0,a0,a5
}
     ee4:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
     ee8:	fffe07b7          	lui	a5,0xfffe0
     eec:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
     ef0:	000207b7          	lui	a5,0x20
     ef4:	00f57533          	and	a0,a0,a5
     ef8:	00008067          	ret

00000efc <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
     efc:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
     f00:	fffe07b7          	lui	a5,0xfffe0
     f04:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
     f08:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
     f0c:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
     f10:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
     f14:	3ff00593          	li	a1,1023
     f18:	00f5ea63          	bltu	a1,a5,f2c <neorv32_uart_setup+0x30>
     f1c:	0300006f          	j	f4c <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
     f20:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
     f24:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
     f28:	00f5fe63          	bgeu	a1,a5,f44 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
     f2c:	ffe68713          	addi	a4,a3,-2
     f30:	ffd77713          	andi	a4,a4,-3
     f34:	fe0706e3          	beqz	a4,f20 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
     f38:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
     f3c:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
     f40:	fef5e6e3          	bltu	a1,a5,f2c <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
     f44:	00369693          	slli	a3,a3,0x3
     f48:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
     f4c:	fff78793          	addi	a5,a5,-1
     f50:	3ff7f793          	andi	a5,a5,1023
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
     f54:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
     f58:	00679793          	slli	a5,a5,0x6
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
     f5c:	00e67633          	and	a2,a2,a4
     f60:	00c7e7b3          	or	a5,a5,a2
     f64:	00d7e7b3          	or	a5,a5,a3
     f68:	0017e793          	ori	a5,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
     f6c:	00f52023          	sw	a5,0(a0)
}
     f70:	00008067          	ret

00000f74 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
     f74:	00052783          	lw	a5,0(a0)
     f78:	00c79713          	slli	a4,a5,0xc
     f7c:	fe075ce3          	bgez	a4,f74 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
     f80:	00b52223          	sw	a1,4(a0)
}
     f84:	00008067          	ret

00000f88 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
     f88:	0005c683          	lbu	a3,0(a1)
     f8c:	02068863          	beqz	a3,fbc <neorv32_uart_puts+0x34>
     f90:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
     f94:	00d00813          	li	a6,13
    if (c == '\n') {
     f98:	00a00593          	li	a1,10
     f9c:	02b68263          	beq	a3,a1,fc0 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
     fa0:	00052783          	lw	a5,0(a0)
     fa4:	00c79713          	slli	a4,a5,0xc
     fa8:	fe075ce3          	bgez	a4,fa0 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
     fac:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
     fb0:	00064683          	lbu	a3,0(a2)
     fb4:	00160613          	addi	a2,a2,1
     fb8:	fe0692e3          	bnez	a3,f9c <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
     fbc:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
     fc0:	00052783          	lw	a5,0(a0)
     fc4:	00c79713          	slli	a4,a5,0xc
     fc8:	fe075ce3          	bgez	a4,fc0 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
     fcc:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
     fd0:	fd1ff06f          	j	fa0 <neorv32_uart_puts+0x18>

00000fd4 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
     fd4:	fa010113          	addi	sp,sp,-96
     fd8:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
     fdc:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
     fe0:	00012e23          	sw	zero,28(sp)
     fe4:	02012023          	sw	zero,32(sp)
     fe8:	02012223          	sw	zero,36(sp)
     fec:	02012423          	sw	zero,40(sp)
     ff0:	02012623          	sw	zero,44(sp)
     ff4:	02012823          	sw	zero,48(sp)
     ff8:	02012a23          	sw	zero,52(sp)
     ffc:	02012c23          	sw	zero,56(sp)
    1000:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1004:	0a070e63          	beqz	a4,10c0 <neorv32_uart_vprintf+0xec>
    1008:	05212823          	sw	s2,80(sp)
    100c:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1010:	00002937          	lui	s2,0x2
      switch (c) {
    1014:	000029b7          	lui	s3,0x2
    1018:	04812c23          	sw	s0,88(sp)
    101c:	04912a23          	sw	s1,84(sp)
    1020:	05412423          	sw	s4,72(sp)
    1024:	00060813          	mv	a6,a2
    1028:	05512223          	sw	s5,68(sp)
    102c:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1030:	8d990913          	addi	s2,s2,-1831 # 18d9 <_ctype_+0x1>
      switch (c) {
    1034:	88098993          	addi	s3,s3,-1920 # 1880 <block_bytes+0xbc>
  while ((c = *format++)) {
    1038:	00158613          	addi	a2,a1,1
    if (c == '%') {
    103c:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1040:	00a00a13          	li	s4,10
    if (c == '%') {
    1044:	0c971063          	bne	a4,s1,1104 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1048:	0015c783          	lbu	a5,1(a1)
    104c:	00100693          	li	a3,1
    1050:	00258a93          	addi	s5,a1,2
    1054:	01278733          	add	a4,a5,s2
    1058:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    105c:	00377713          	andi	a4,a4,3
    1060:	0cd70063          	beq	a4,a3,1120 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1064:	02978063          	beq	a5,s1,1084 <neorv32_uart_vprintf+0xb0>
    1068:	f9d78713          	addi	a4,a5,-99
    106c:	01500693          	li	a3,21
    1070:	04e6ee63          	bltu	a3,a4,10cc <neorv32_uart_vprintf+0xf8>
    1074:	00271713          	slli	a4,a4,0x2
    1078:	01370733          	add	a4,a4,s3
    107c:	00072703          	lw	a4,0(a4)
    1080:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1084:	00042783          	lw	a5,0(s0)
    1088:	00c79713          	slli	a4,a5,0xc
    108c:	fe075ce3          	bgez	a4,1084 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1090:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1094:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1098:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    109c:	0005c703          	lbu	a4,0(a1)
    10a0:	00158613          	addi	a2,a1,1
    10a4:	fa0710e3          	bnez	a4,1044 <neorv32_uart_vprintf+0x70>
    10a8:	05812403          	lw	s0,88(sp)
    10ac:	05412483          	lw	s1,84(sp)
    10b0:	05012903          	lw	s2,80(sp)
    10b4:	04c12983          	lw	s3,76(sp)
    10b8:	04812a03          	lw	s4,72(sp)
    10bc:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    10c0:	05c12083          	lw	ra,92(sp)
    10c4:	06010113          	addi	sp,sp,96
    10c8:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    10cc:	00042703          	lw	a4,0(s0)
    10d0:	00c71693          	slli	a3,a4,0xc
    10d4:	fe06dce3          	bgez	a3,10cc <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    10d8:	02500713          	li	a4,37
    10dc:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    10e0:	00042703          	lw	a4,0(s0)
    10e4:	00c71693          	slli	a3,a4,0xc
    10e8:	fe06dce3          	bgez	a3,10e0 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    10ec:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    10f0:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    10f4:	0005c703          	lbu	a4,0(a1)
    10f8:	00158613          	addi	a2,a1,1
    10fc:	fa0706e3          	beqz	a4,10a8 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1100:	f49704e3          	beq	a4,s1,1048 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1104:	25470263          	beq	a4,s4,1348 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1108:	00042783          	lw	a5,0(s0)
    110c:	00c79693          	slli	a3,a5,0xc
    1110:	fe06dce3          	bgez	a3,1108 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1114:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1118:	00060593          	mv	a1,a2
    111c:	fd9ff06f          	j	10f4 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1120:	02078793          	addi	a5,a5,32
      switch (c) {
    1124:	0ff7f793          	zext.b	a5,a5
    1128:	f3dff06f          	j	1064 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    112c:	00082583          	lw	a1,0(a6)
    1130:	00480893          	addi	a7,a6,4
    1134:	01000613          	li	a2,16
    1138:	01c10513          	addi	a0,sp,28
    113c:	01112623          	sw	a7,12(sp)
    1140:	b6cff0ef          	jal	4ac <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1144:	01c10513          	addi	a0,sp,28
    1148:	270000ef          	jal	13b8 <strlen>
          while (i--) { // add leading zeros
    114c:	00800793          	li	a5,8
    1150:	00c12883          	lw	a7,12(sp)
    1154:	02f50663          	beq	a0,a5,1180 <neorv32_uart_vprintf+0x1ac>
    1158:	00700693          	li	a3,7
    115c:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1160:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1164:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1168:	00042783          	lw	a5,0(s0)
    116c:	00c79713          	slli	a4,a5,0xc
    1170:	fe075ce3          	bgez	a4,1168 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1174:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1178:	fff68693          	addi	a3,a3,-1
    117c:	fec696e3          	bne	a3,a2,1168 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1180:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1184:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1188:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    118c:	f60684e3          	beqz	a3,10f4 <neorv32_uart_vprintf+0x120>
    1190:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1194:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1198:	00d00513          	li	a0,13
    if (c == '\n') {
    119c:	02b68663          	beq	a3,a1,11c8 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    11a0:	00042783          	lw	a5,0(s0)
    11a4:	00c79713          	slli	a4,a5,0xc
    11a8:	fe075ce3          	bgez	a4,11a0 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    11ac:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    11b0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    11b4:	fff64683          	lbu	a3,-1(a2)
    11b8:	fe0692e3          	bnez	a3,119c <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    11bc:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    11c0:	000a8593          	mv	a1,s5
    11c4:	f31ff06f          	j	10f4 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    11c8:	00042783          	lw	a5,0(s0)
    11cc:	00c79713          	slli	a4,a5,0xc
    11d0:	fe075ce3          	bgez	a4,11c8 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    11d4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    11d8:	fc9ff06f          	j	11a0 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    11dc:	00082583          	lw	a1,0(a6)
    11e0:	00480893          	addi	a7,a6,4
          if (n < 0) {
    11e4:	1605ce63          	bltz	a1,1360 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    11e8:	00a00613          	li	a2,10
    11ec:	01c10513          	addi	a0,sp,28
    11f0:	01112623          	sw	a7,12(sp)
    11f4:	ab8ff0ef          	jal	4ac <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    11f8:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    11fc:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1200:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1204:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1208:	ee0686e3          	beqz	a3,10f4 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    120c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1210:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1214:	00d00513          	li	a0,13
    if (c == '\n') {
    1218:	02b68263          	beq	a3,a1,123c <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    121c:	00042783          	lw	a5,0(s0)
    1220:	00c79713          	slli	a4,a5,0xc
    1224:	fe075ce3          	bgez	a4,121c <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1228:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    122c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1230:	fff64683          	lbu	a3,-1(a2)
    1234:	f80684e3          	beqz	a3,11bc <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1238:	feb692e3          	bne	a3,a1,121c <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    123c:	00042783          	lw	a5,0(s0)
    1240:	00c79713          	slli	a4,a5,0xc
    1244:	fe075ce3          	bgez	a4,123c <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1248:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    124c:	fd1ff06f          	j	121c <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1250:	00082683          	lw	a3,0(a6)
    1254:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1258:	00042783          	lw	a5,0(s0)
    125c:	00c79713          	slli	a4,a5,0xc
    1260:	fe075ce3          	bgez	a4,1258 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1264:	0ff6f793          	zext.b	a5,a3
    1268:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    126c:	000a8593          	mv	a1,s5
          break;
    1270:	e85ff06f          	j	10f4 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1274:	00082583          	lw	a1,0(a6)
    1278:	00480893          	addi	a7,a6,4
    127c:	00a00613          	li	a2,10
    1280:	01c10513          	addi	a0,sp,28
    1284:	01112623          	sw	a7,12(sp)
    1288:	a24ff0ef          	jal	4ac <neorv32_aux_itoa>
    128c:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1290:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1294:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1298:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    129c:	e4068ce3          	beqz	a3,10f4 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    12a0:	00a00593          	li	a1,10
  while ((c = *s++)) {
    12a4:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12a8:	00d00513          	li	a0,13
    if (c == '\n') {
    12ac:	02b68263          	beq	a3,a1,12d0 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12b0:	00042783          	lw	a5,0(s0)
    12b4:	00c79713          	slli	a4,a5,0xc
    12b8:	fe075ce3          	bgez	a4,12b0 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    12bc:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12c0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    12c4:	fff64683          	lbu	a3,-1(a2)
    12c8:	ee068ae3          	beqz	a3,11bc <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    12cc:	feb692e3          	bne	a3,a1,12b0 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12d0:	00042783          	lw	a5,0(s0)
    12d4:	00c79713          	slli	a4,a5,0xc
    12d8:	fe075ce3          	bgez	a4,12d0 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12dc:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12e0:	fd1ff06f          	j	12b0 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    12e4:	00082783          	lw	a5,0(a6)
    12e8:	00480513          	addi	a0,a6,4
    12ec:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    12f0:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    12f4:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    12f8:	de068ee3          	beqz	a3,10f4 <neorv32_uart_vprintf+0x120>
    12fc:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    1300:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1304:	00d00813          	li	a6,13
    if (c == '\n') {
    1308:	02b68663          	beq	a3,a1,1334 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    130c:	00042783          	lw	a5,0(s0)
    1310:	00c79713          	slli	a4,a5,0xc
    1314:	fe075ce3          	bgez	a4,130c <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1318:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    131c:	00064683          	lbu	a3,0(a2)
    1320:	00160613          	addi	a2,a2,1
    1324:	fe0692e3          	bnez	a3,1308 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1328:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    132c:	000a8593          	mv	a1,s5
    1330:	dc5ff06f          	j	10f4 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1334:	00042783          	lw	a5,0(s0)
    1338:	00c79713          	slli	a4,a5,0xc
    133c:	fe075ce3          	bgez	a4,1334 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1340:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1344:	fc9ff06f          	j	130c <neorv32_uart_vprintf+0x338>
    1348:	00042783          	lw	a5,0(s0)
    134c:	00c79693          	slli	a3,a5,0xc
    1350:	fe06dce3          	bgez	a3,1348 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1354:	00d00793          	li	a5,13
    1358:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    135c:	dadff06f          	j	1108 <neorv32_uart_vprintf+0x134>
            n = -n;
    1360:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1364:	00042783          	lw	a5,0(s0)
    1368:	00c79713          	slli	a4,a5,0xc
    136c:	fe075ce3          	bgez	a4,1364 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1370:	02d00793          	li	a5,45
    1374:	00f42223          	sw	a5,4(s0)
    1378:	e71ff06f          	j	11e8 <neorv32_uart_vprintf+0x214>

0000137c <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    137c:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1380:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1384:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1388:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    138c:	00112e23          	sw	ra,28(sp)
    1390:	02d12623          	sw	a3,44(sp)
    1394:	02e12823          	sw	a4,48(sp)
    1398:	02f12a23          	sw	a5,52(sp)
    139c:	03012c23          	sw	a6,56(sp)
    13a0:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    13a4:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    13a8:	c2dff0ef          	jal	fd4 <neorv32_uart_vprintf>
  va_end(args);
}
    13ac:	01c12083          	lw	ra,28(sp)
    13b0:	04010113          	addi	sp,sp,64
    13b4:	00008067          	ret

000013b8 <strlen>:
    13b8:	00357793          	andi	a5,a0,3
    13bc:	00050713          	mv	a4,a0
    13c0:	04079c63          	bnez	a5,1418 <strlen+0x60>
    13c4:	7f7f86b7          	lui	a3,0x7f7f8
    13c8:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    13cc:	fff00593          	li	a1,-1
    13d0:	00072603          	lw	a2,0(a4)
    13d4:	00470713          	addi	a4,a4,4
    13d8:	00d677b3          	and	a5,a2,a3
    13dc:	00d787b3          	add	a5,a5,a3
    13e0:	00c7e7b3          	or	a5,a5,a2
    13e4:	00d7e7b3          	or	a5,a5,a3
    13e8:	feb784e3          	beq	a5,a1,13d0 <strlen+0x18>
    13ec:	ffc74683          	lbu	a3,-4(a4)
    13f0:	40a707b3          	sub	a5,a4,a0
    13f4:	04068463          	beqz	a3,143c <strlen+0x84>
    13f8:	ffd74683          	lbu	a3,-3(a4)
    13fc:	02068c63          	beqz	a3,1434 <strlen+0x7c>
    1400:	ffe74503          	lbu	a0,-2(a4)
    1404:	00a03533          	snez	a0,a0
    1408:	00f50533          	add	a0,a0,a5
    140c:	ffe50513          	addi	a0,a0,-2
    1410:	00008067          	ret
    1414:	fa0688e3          	beqz	a3,13c4 <strlen+0xc>
    1418:	00074783          	lbu	a5,0(a4)
    141c:	00170713          	addi	a4,a4,1
    1420:	00377693          	andi	a3,a4,3
    1424:	fe0798e3          	bnez	a5,1414 <strlen+0x5c>
    1428:	40a70733          	sub	a4,a4,a0
    142c:	fff70513          	addi	a0,a4,-1
    1430:	00008067          	ret
    1434:	ffd78513          	addi	a0,a5,-3
    1438:	00008067          	ret
    143c:	ffc78513          	addi	a0,a5,-4
    1440:	00008067          	ret
