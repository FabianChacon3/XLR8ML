
C:\Users\Fabia\AppData\Local\Temp\afib-vec-dmem-be55fd32fe\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <run_conv_layer.constprop.0+0x2f8>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00004397          	auipc	t2,0x4
      38:	a5438393          	addi	t2,t2,-1452 # 3a88 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <total_mmio_w>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <total_mmio_w>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <total_mmio_w>
      54:	80006597          	auipc	a1,0x80006
      58:	d1458593          	addi	a1,a1,-748 # 80005d68 <__crt0_bss_end>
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
     120:	00003417          	auipc	s0,0x3
     124:	34840413          	addi	s0,s0,840 # 3468 <__fini_array_end>
  la    x9, __init_array_end
     128:	00003497          	auipc	s1,0x3
     12c:	34048493          	addi	s1,s1,832 # 3468 <__fini_array_end>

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
     144:	00002617          	auipc	a2,0x2
     148:	92860613          	addi	a2,a2,-1752 # 1a6c <main>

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
     180:	00003417          	auipc	s0,0x3
     184:	2e840413          	addi	s0,s0,744 # 3468 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00003497          	auipc	s1,0x3
     18c:	2e048493          	addi	s1,s1,736 # 3468 <__fini_array_end>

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

000001c0 <copy_words>:
#endif

#ifndef AFIB_HOST_CHECK
static __attribute__((noinline, noclone)) void copy_words(
    volatile uint32_t *dst, const uint32_t *src, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i) {
     1c0:	04060263          	beqz	a2,204 <copy_words+0x44>
     1c4:	800016b7          	lui	a3,0x80001
     1c8:	800008b7          	lui	a7,0x80000
     1cc:	01068693          	addi	a3,a3,16 # 80001010 <prof>
     1d0:	0008a303          	lw	t1,0(a7) # 80000000 <total_mmio_w>
     1d4:	0146a803          	lw	a6,20(a3)
     1d8:	00261713          	slli	a4,a2,0x2
     1dc:	00e58733          	add	a4,a1,a4
        ++total_mmio_w;
        ++prof.mmio_w;
        dst[i] = src[i];
     1e0:	0005a783          	lw	a5,0(a1)
    for (uint32_t i = 0; i < words; ++i) {
     1e4:	00458593          	addi	a1,a1,4
     1e8:	00450513          	addi	a0,a0,4
        dst[i] = src[i];
     1ec:	fef52e23          	sw	a5,-4(a0)
    for (uint32_t i = 0; i < words; ++i) {
     1f0:	fee598e3          	bne	a1,a4,1e0 <copy_words+0x20>
     1f4:	010607b3          	add	a5,a2,a6
     1f8:	00660633          	add	a2,a2,t1
     1fc:	00f6aa23          	sw	a5,20(a3)
     200:	00c8a023          	sw	a2,0(a7)
    }
}
     204:	00008067          	ret

00000208 <vdmem_exec.constprop.0>:
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     208:	b0002e73          	csrr	t3,mcycle
#if !defined(AFIB_HOST_CHECK)
#if AFIB_VEC_ACCEL == 2
static void vdmem_exec(volatile uint32_t *regs, const act_tensor_t *src_a,
                       const act_tensor_t *src_b, act_tensor_t *dst, uint32_t ctrl) {
    const uint32_t setup0 = cycle();
    __asm__ volatile ("fence" ::: "memory");
     20c:	0ff0000f          	fence
    PROF_WRITE(regs[REG_VDMEM_SRC_A], (uint32_t)(uintptr_t)src_a);
     210:	800008b7          	lui	a7,0x80000
     214:	f0000337          	lui	t1,0xf0000
     218:	80001837          	lui	a6,0x80001
     21c:	0008a703          	lw	a4,0(a7) # 80000000 <total_mmio_w>
     220:	01080813          	addi	a6,a6,16 # 80001010 <prof>
     224:	12a32023          	sw	a0,288(t1) # f0000120 <__crt0_stack_top+0x6fff0120>
     228:	01482783          	lw	a5,20(a6)
    if (src_b) {
     22c:	0e058863          	beqz	a1,31c <vdmem_exec.constprop.0+0x114>
        PROF_WRITE(regs[REG_VDMEM_SRC_B], (uint32_t)(uintptr_t)src_b);
     230:	00270713          	addi	a4,a4,2
     234:	00278793          	addi	a5,a5,2
     238:	12b32223          	sw	a1,292(t1)
    }
    PROF_WRITE(regs[REG_VDMEM_DST], (uint32_t)(uintptr_t)dst);
     23c:	00170713          	addi	a4,a4,1
     240:	00178793          	addi	a5,a5,1
     244:	00e8a023          	sw	a4,0(a7)
     248:	f00005b7          	lui	a1,0xf0000
     24c:	00f82a23          	sw	a5,20(a6)
     250:	12c5a423          	sw	a2,296(a1) # f0000128 <__crt0_stack_top+0x6fff0128>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     254:	b0002773          	csrr	a4,mcycle
    prof.setup += cycle() - setup0;
     258:	00082783          	lw	a5,0(a6)
     25c:	41c787b3          	sub	a5,a5,t3
     260:	00e787b3          	add	a5,a5,a4
     264:	00f82023          	sw	a5,0(a6)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     268:	b0002e73          	csrr	t3,mcycle
    const uint32_t wait0 = cycle();
    PROF_WRITE(regs[REG_VDMEM_CTRL], ctrl);
     26c:	0008a703          	lw	a4,0(a7)
     270:	01482783          	lw	a5,20(a6)
     274:	01082303          	lw	t1,16(a6)
     278:	00170713          	addi	a4,a4,1
     27c:	00e8a023          	sw	a4,0(a7)
     280:	00001637          	lui	a2,0x1
     284:	12d5a623          	sw	a3,300(a1)
     288:	00178793          	addi	a5,a5,1
     28c:	80000eb7          	lui	t4,0x80000
     290:	80060613          	addi	a2,a2,-2048 # 800 <conv1d_sw.constprop.0+0x4d8>
     294:	004ea883          	lw	a7,4(t4) # 80000004 <total_mmio_r>
     298:	01882503          	lw	a0,24(a6)
     29c:	00f82a23          	sw	a5,20(a6)
    uint32_t polls = 0, status = 0;
     2a0:	00c30633          	add	a2,t1,a2
    PROF_WRITE(regs[REG_VDMEM_CTRL], ctrl);
     2a4:	00030693          	mv	a3,t1
     2a8:	00c0006f          	j	2b4 <vdmem_exec.constprop.0+0xac>
    do {
        status = PROF_READ(regs[REG_VDMEM_CTRL]);
        ++polls;
        ++prof.polls;
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     2ac:	00c70c63          	beq	a4,a2,2c4 <vdmem_exec.constprop.0+0xbc>
     2b0:	00070693          	mv	a3,a4
        status = PROF_READ(regs[REG_VDMEM_CTRL]);
     2b4:	12c5a783          	lw	a5,300(a1)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     2b8:	00168713          	addi	a4,a3,1
     2bc:	0017f793          	andi	a5,a5,1
     2c0:	fe0786e3          	beqz	a5,2ac <vdmem_exec.constprop.0+0xa4>
     2c4:	406887b3          	sub	a5,a7,t1
    prof.core += PROF_READ(regs[REG_VDMEM_CYCLES]);
     2c8:	00d787b3          	add	a5,a5,a3
     2cc:	00278793          	addi	a5,a5,2
     2d0:	00fea223          	sw	a5,4(t4)
     2d4:	f00007b7          	lui	a5,0xf0000
     2d8:	1307a603          	lw	a2,304(a5) # f0000130 <__crt0_stack_top+0x6fff0130>
     2dc:	00c82703          	lw	a4,12(a6)
        ++prof.polls;
     2e0:	00150793          	addi	a5,a0,1
     2e4:	406787b3          	sub	a5,a5,t1
     2e8:	00d787b3          	add	a5,a5,a3
    prof.core += PROF_READ(regs[REG_VDMEM_CYCLES]);
     2ec:	00c70733          	add	a4,a4,a2
     2f0:	00268693          	addi	a3,a3,2
     2f4:	00f82c23          	sw	a5,24(a6)
     2f8:	00d82823          	sw	a3,16(a6)
     2fc:	00e82623          	sw	a4,12(a6)
    __asm__ volatile ("fence" ::: "memory");
     300:	0ff0000f          	fence
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     304:	b0002773          	csrr	a4,mcycle
    prof.move_out_wait += cycle() - wait0;
     308:	00882783          	lw	a5,8(a6)
     30c:	41c787b3          	sub	a5,a5,t3
     310:	00e787b3          	add	a5,a5,a4
     314:	00f82423          	sw	a5,8(a6)
}
     318:	00008067          	ret
    PROF_WRITE(regs[REG_VDMEM_SRC_A], (uint32_t)(uintptr_t)src_a);
     31c:	00170713          	addi	a4,a4,1
     320:	00178793          	addi	a5,a5,1
     324:	f19ff06f          	j	23c <vdmem_exec.constprop.0+0x34>

00000328 <conv1d_sw.constprop.0>:
    const uint32_t shift = q_shift[ch];
     328:	800017b7          	lui	a5,0x80001
static __attribute__((noinline)) void conv1d_sw(
     32c:	fb010113          	addi	sp,sp,-80
    const uint32_t shift = q_shift[ch];
     330:	02c78793          	addi	a5,a5,44 # 8000102c <q_shift>
static __attribute__((noinline)) void conv1d_sw(
     334:	05312023          	sw	s3,64(sp)
     338:	03412e23          	sw	s4,60(sp)
    const uint32_t shift = q_shift[ch];
     33c:	0047a983          	lw	s3,4(a5)
     340:	0007aa03          	lw	s4,0(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     344:	00100793          	li	a5,1
    const int32_t corrected = raw + q_bias[ch];
     348:	800016b7          	lui	a3,0x80001
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     34c:	014792b3          	sll	t0,a5,s4
     350:	013797b3          	sll	a5,a5,s3
     354:	fff78e93          	addi	t4,a5,-1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     358:	800017b7          	lui	a5,0x80001
     35c:	05578793          	addi	a5,a5,85 # 80001055 <w_buf+0x5>
     360:	00f12023          	sw	a5,0(sp)
     364:	800017b7          	lui	a5,0x80001
     368:	05678793          	addi	a5,a5,86 # 80001056 <w_buf+0x6>
     36c:	00f12223          	sw	a5,4(sp)
     370:	800017b7          	lui	a5,0x80001
     374:	05778793          	addi	a5,a5,87 # 80001057 <w_buf+0x7>
     378:	00f12423          	sw	a5,8(sp)
     37c:	800017b7          	lui	a5,0x80001
     380:	05878793          	addi	a5,a5,88 # 80001058 <w_buf+0x8>
     384:	00f12623          	sw	a5,12(sp)
     388:	800017b7          	lui	a5,0x80001
     38c:	05978793          	addi	a5,a5,89 # 80001059 <w_buf+0x9>
     390:	00f12823          	sw	a5,16(sp)
     394:	800017b7          	lui	a5,0x80001
     398:	05a78793          	addi	a5,a5,90 # 8000105a <w_buf+0xa>
    const int64_t product = (int64_t)corrected * q_mult[ch];
     39c:	80001737          	lui	a4,0x80001
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3a0:	00f12a23          	sw	a5,20(sp)
     3a4:	800017b7          	lui	a5,0x80001
    const int32_t corrected = raw + q_bias[ch];
     3a8:	04468693          	addi	a3,a3,68 # 80001044 <q_bias>
    const int64_t product = (int64_t)corrected * q_mult[ch];
     3ac:	03870713          	addi	a4,a4,56 # 80001038 <q_mult>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3b0:	05b78793          	addi	a5,a5,91 # 8000105b <w_buf+0xb>
static __attribute__((noinline)) void conv1d_sw(
     3b4:	03812623          	sw	s8,44(sp)
     3b8:	03912423          	sw	s9,40(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3bc:	00f12c23          	sw	a5,24(sp)
    const int32_t corrected = raw + q_bias[ch];
     3c0:	0006ac83          	lw	s9,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3c4:	800017b7          	lui	a5,0x80001
    const int64_t product = (int64_t)corrected * q_mult[ch];
     3c8:	00072f83          	lw	t6,0(a4)
    const int32_t corrected = raw + q_bias[ch];
     3cc:	0046ac03          	lw	s8,4(a3)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     3d0:	00472f03          	lw	t5,4(a4)
static __attribute__((noinline)) void conv1d_sw(
     3d4:	04812623          	sw	s0,76(sp)
     3d8:	04912423          	sw	s1,72(sp)
     3dc:	05212223          	sw	s2,68(sp)
     3e0:	03512c23          	sw	s5,56(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     3e4:	fff28293          	addi	t0,t0,-1
     3e8:	800038b7          	lui	a7,0x80003
     3ec:	80005837          	lui	a6,0x80005
     3f0:	80001937          	lui	s2,0x80001
     3f4:	800014b7          	lui	s1,0x80001
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3f8:	80001437          	lui	s0,0x80001
     3fc:	800013b7          	lui	t2,0x80001
     400:	80001ab7          	lui	s5,0x80001
     404:	05c78793          	addi	a5,a5,92 # 8000105c <w_buf+0xc>
static __attribute__((noinline)) void conv1d_sw(
     408:	03612a23          	sw	s6,52(sp)
     40c:	03712823          	sw	s7,48(sp)
     410:	03a12223          	sw	s10,36(sp)
     414:	03b12023          	sw	s11,32(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     418:	0012db93          	srli	s7,t0,0x1
     41c:	001edb13          	srli	s6,t4,0x1
     420:	c5c88893          	addi	a7,a7,-932 # 80002c5c <buf_skip>
     424:	ff900613          	li	a2,-7
     428:	c6480813          	addi	a6,a6,-924 # 80004c64 <buf0>
     42c:	05090913          	addi	s2,s2,80 # 80001050 <w_buf>
     430:	05148493          	addi	s1,s1,81 # 80001051 <w_buf+0x1>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     434:	05240413          	addi	s0,s0,82 # 80001052 <w_buf+0x2>
     438:	05338393          	addi	t2,t2,83 # 80001053 <w_buf+0x3>
     43c:	054a8a93          	addi	s5,s5,84 # 80001054 <w_buf+0x4>
     440:	00f12e23          	sw	a5,28(sp)
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     444:	40c00533          	neg	a0,a2
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     448:	01000313          	li	t1,16
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     44c:	02064263          	bltz	a2,470 <conv1d_sw.constprop.0+0x148>
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     450:	00760793          	addi	a5,a2,7
     454:	7f800713          	li	a4,2040
     458:	00000513          	li	a0,0
     45c:	01000313          	li	t1,16
     460:	00f77863          	bgeu	a4,a5,470 <conv1d_sw.constprop.0+0x148>
     464:	00001337          	lui	t1,0x1
     468:	80130313          	addi	t1,t1,-2047 # 801 <conv1d_sw.constprop.0+0x4d9>
     46c:	40c30333          	sub	t1,t1,a2
            const int8_t *w_ptr = w + tap * c_in * c_out;
     470:	00151693          	slli	a3,a0,0x1
                const int32_t a = in_ptr[ic];
     474:	00a607b3          	add	a5,a2,a0
     478:	00f807b3          	add	a5,a6,a5
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     47c:	00d485b3          	add	a1,s1,a3
     480:	00d90733          	add	a4,s2,a3
                const int32_t a = in_ptr[ic];
     484:	00078e03          	lb	t3,0(a5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     488:	00070703          	lb	a4,0(a4)
     48c:	00058783          	lb	a5,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     490:	00150593          	addi	a1,a0,1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     494:	03c70733          	mul	a4,a4,t3
     498:	03c787b3          	mul	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     49c:	3c65f463          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                const int32_t a = in_ptr[ic];
     4a0:	00b605b3          	add	a1,a2,a1
     4a4:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4a8:	00868d33          	add	s10,a3,s0
     4ac:	00768e33          	add	t3,a3,t2
                const int32_t a = in_ptr[ic];
     4b0:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4b4:	000d0d03          	lb	s10,0(s10)
     4b8:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     4bc:	00250593          	addi	a1,a0,2
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4c0:	03bd0d33          	mul	s10,s10,s11
     4c4:	03be0e33          	mul	t3,t3,s11
     4c8:	01a70733          	add	a4,a4,s10
     4cc:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     4d0:	3865fa63          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4d4:	00012e03          	lw	t3,0(sp)
                const int32_t a = in_ptr[ic];
     4d8:	00b605b3          	add	a1,a2,a1
     4dc:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4e0:	01568d33          	add	s10,a3,s5
     4e4:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     4e8:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4ec:	000d0d03          	lb	s10,0(s10)
     4f0:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     4f4:	00350593          	addi	a1,a0,3
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4f8:	03bd0d33          	mul	s10,s10,s11
     4fc:	03be0e33          	mul	t3,t3,s11
     500:	01a70733          	add	a4,a4,s10
     504:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     508:	3465fe63          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     50c:	00412e03          	lw	t3,4(sp)
                const int32_t a = in_ptr[ic];
     510:	00b605b3          	add	a1,a2,a1
     514:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     518:	01c68d33          	add	s10,a3,t3
     51c:	00812e03          	lw	t3,8(sp)
                const int32_t a = in_ptr[ic];
     520:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     524:	000d0d03          	lb	s10,0(s10)
     528:	01c68e33          	add	t3,a3,t3
     52c:	000e0e03          	lb	t3,0(t3)
     530:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     534:	00450593          	addi	a1,a0,4
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     538:	03be0e33          	mul	t3,t3,s11
     53c:	01a70733          	add	a4,a4,s10
     540:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     544:	3265f063          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     548:	00c12e03          	lw	t3,12(sp)
                const int32_t a = in_ptr[ic];
     54c:	00b605b3          	add	a1,a2,a1
     550:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     554:	01c68d33          	add	s10,a3,t3
     558:	01012e03          	lw	t3,16(sp)
                const int32_t a = in_ptr[ic];
     55c:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     560:	000d0d03          	lb	s10,0(s10)
     564:	01c68e33          	add	t3,a3,t3
     568:	000e0e03          	lb	t3,0(t3)
     56c:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     570:	00550593          	addi	a1,a0,5
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     574:	03be0e33          	mul	t3,t3,s11
     578:	01a70733          	add	a4,a4,s10
     57c:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     580:	2e65f263          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     584:	01412e03          	lw	t3,20(sp)
                const int32_t a = in_ptr[ic];
     588:	00b605b3          	add	a1,a2,a1
     58c:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     590:	01c68d33          	add	s10,a3,t3
     594:	01812e03          	lw	t3,24(sp)
                const int32_t a = in_ptr[ic];
     598:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     59c:	000d0d03          	lb	s10,0(s10)
     5a0:	01c68e33          	add	t3,a3,t3
     5a4:	000e0e03          	lb	t3,0(t3)
     5a8:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5ac:	00650593          	addi	a1,a0,6
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5b0:	03be0e33          	mul	t3,t3,s11
     5b4:	01a70733          	add	a4,a4,s10
     5b8:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5bc:	2a65f463          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5c0:	01c12e03          	lw	t3,28(sp)
                const int32_t a = in_ptr[ic];
     5c4:	00b605b3          	add	a1,a2,a1
     5c8:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5cc:	01c68d33          	add	s10,a3,t3
     5d0:	80001e37          	lui	t3,0x80001
     5d4:	05de0e13          	addi	t3,t3,93 # 8000105d <w_buf+0xd>
     5d8:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     5dc:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5e0:	000d0d03          	lb	s10,0(s10)
     5e4:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5e8:	00750593          	addi	a1,a0,7
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5ec:	03bd0d33          	mul	s10,s10,s11
     5f0:	03be0e33          	mul	t3,t3,s11
     5f4:	01a70733          	add	a4,a4,s10
     5f8:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5fc:	2665f463          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     600:	80001d37          	lui	s10,0x80001
     604:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     608:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     60c:	05ed0d13          	addi	s10,s10,94 # 8000105e <w_buf+0xe>
     610:	05fe0e13          	addi	t3,t3,95 # 8000105f <w_buf+0xf>
                const int32_t a = in_ptr[ic];
     614:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     618:	01a68d33          	add	s10,a3,s10
     61c:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     620:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     624:	000d0d03          	lb	s10,0(s10)
     628:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     62c:	00850593          	addi	a1,a0,8
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     630:	03bd0d33          	mul	s10,s10,s11
     634:	03be0e33          	mul	t3,t3,s11
     638:	01a70733          	add	a4,a4,s10
     63c:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     640:	2265f263          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     644:	80001d37          	lui	s10,0x80001
     648:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     64c:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     650:	060d0d13          	addi	s10,s10,96 # 80001060 <w_buf+0x10>
     654:	061e0e13          	addi	t3,t3,97 # 80001061 <w_buf+0x11>
                const int32_t a = in_ptr[ic];
     658:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     65c:	01a68d33          	add	s10,a3,s10
     660:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     664:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     668:	000d0d03          	lb	s10,0(s10)
     66c:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     670:	00950593          	addi	a1,a0,9
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     674:	03bd0d33          	mul	s10,s10,s11
     678:	03be0e33          	mul	t3,t3,s11
     67c:	01a70733          	add	a4,a4,s10
     680:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     684:	1e65f063          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     688:	80001d37          	lui	s10,0x80001
     68c:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     690:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     694:	062d0d13          	addi	s10,s10,98 # 80001062 <w_buf+0x12>
     698:	063e0e13          	addi	t3,t3,99 # 80001063 <w_buf+0x13>
                const int32_t a = in_ptr[ic];
     69c:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6a0:	01a68d33          	add	s10,a3,s10
     6a4:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     6a8:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6ac:	000d0d03          	lb	s10,0(s10)
     6b0:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6b4:	00a50593          	addi	a1,a0,10
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6b8:	03bd0d33          	mul	s10,s10,s11
     6bc:	03be0e33          	mul	t3,t3,s11
     6c0:	01a70733          	add	a4,a4,s10
     6c4:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6c8:	1865fe63          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6cc:	80001d37          	lui	s10,0x80001
     6d0:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     6d4:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6d8:	064d0d13          	addi	s10,s10,100 # 80001064 <w_buf+0x14>
     6dc:	065e0e13          	addi	t3,t3,101 # 80001065 <w_buf+0x15>
                const int32_t a = in_ptr[ic];
     6e0:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6e4:	01a68d33          	add	s10,a3,s10
     6e8:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     6ec:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6f0:	000d0d03          	lb	s10,0(s10)
     6f4:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6f8:	00b50593          	addi	a1,a0,11
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6fc:	03bd0d33          	mul	s10,s10,s11
     700:	03be0e33          	mul	t3,t3,s11
     704:	01a70733          	add	a4,a4,s10
     708:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     70c:	1465fc63          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     710:	80001d37          	lui	s10,0x80001
     714:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     718:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     71c:	066d0d13          	addi	s10,s10,102 # 80001066 <w_buf+0x16>
     720:	067e0e13          	addi	t3,t3,103 # 80001067 <w_buf+0x17>
                const int32_t a = in_ptr[ic];
     724:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     728:	01a68d33          	add	s10,a3,s10
     72c:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     730:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     734:	000d0d03          	lb	s10,0(s10)
     738:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     73c:	00c50593          	addi	a1,a0,12
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     740:	03bd0d33          	mul	s10,s10,s11
     744:	03be0e33          	mul	t3,t3,s11
     748:	01a70733          	add	a4,a4,s10
     74c:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     750:	1065fa63          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     754:	80001d37          	lui	s10,0x80001
     758:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     75c:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     760:	068d0d13          	addi	s10,s10,104 # 80001068 <w_buf+0x18>
     764:	069e0e13          	addi	t3,t3,105 # 80001069 <w_buf+0x19>
                const int32_t a = in_ptr[ic];
     768:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     76c:	01a68d33          	add	s10,a3,s10
     770:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     774:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     778:	000d0d03          	lb	s10,0(s10)
     77c:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     780:	00d50593          	addi	a1,a0,13
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     784:	03bd0d33          	mul	s10,s10,s11
     788:	03be0e33          	mul	t3,t3,s11
     78c:	01a70733          	add	a4,a4,s10
     790:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     794:	0c65f863          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     798:	80001d37          	lui	s10,0x80001
     79c:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     7a0:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7a4:	06ad0d13          	addi	s10,s10,106 # 8000106a <w_buf+0x1a>
     7a8:	06be0e13          	addi	t3,t3,107 # 8000106b <w_buf+0x1b>
                const int32_t a = in_ptr[ic];
     7ac:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7b0:	01a68d33          	add	s10,a3,s10
     7b4:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     7b8:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7bc:	000d0d03          	lb	s10,0(s10)
     7c0:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     7c4:	00e50593          	addi	a1,a0,14
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7c8:	03bd0d33          	mul	s10,s10,s11
     7cc:	03be0e33          	mul	t3,t3,s11
     7d0:	01a70733          	add	a4,a4,s10
     7d4:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     7d8:	0865f663          	bgeu	a1,t1,864 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7dc:	80001d37          	lui	s10,0x80001
     7e0:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     7e4:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7e8:	06cd0d13          	addi	s10,s10,108 # 8000106c <w_buf+0x1c>
     7ec:	06de0e13          	addi	t3,t3,109 # 8000106d <w_buf+0x1d>
                const int32_t a = in_ptr[ic];
     7f0:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7f4:	01a68d33          	add	s10,a3,s10
     7f8:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     7fc:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     800:	000d0d03          	lb	s10,0(s10)
     804:	000e0583          	lb	a1,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     808:	00a03533          	snez	a0,a0
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     80c:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     810:	00f50513          	addi	a0,a0,15
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     814:	03b585b3          	mul	a1,a1,s11
     818:	01a70733          	add	a4,a4,s10
     81c:	00b787b3          	add	a5,a5,a1
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     820:	04657263          	bgeu	a0,t1,864 <conv1d_sw.constprop.0+0x53c>
                const int32_t a = in_ptr[ic];
     824:	80005537          	lui	a0,0x80005
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     828:	800015b7          	lui	a1,0x80001
     82c:	80001337          	lui	t1,0x80001
                const int32_t a = in_ptr[ic];
     830:	c7350513          	addi	a0,a0,-909 # 80004c73 <buf0+0xf>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     834:	06e58593          	addi	a1,a1,110 # 8000106e <w_buf+0x1e>
     838:	06f30313          	addi	t1,t1,111 # 8000106f <w_buf+0x1f>
     83c:	00b685b3          	add	a1,a3,a1
                const int32_t a = in_ptr[ic];
     840:	00c50533          	add	a0,a0,a2
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     844:	006686b3          	add	a3,a3,t1
                const int32_t a = in_ptr[ic];
     848:	00050503          	lb	a0,0(a0)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     84c:	00058583          	lb	a1,0(a1)
     850:	00068683          	lb	a3,0(a3)
     854:	02a585b3          	mul	a1,a1,a0
     858:	02a686b3          	mul	a3,a3,a0
     85c:	00b70733          	add	a4,a4,a1
     860:	00d787b3          	add	a5,a5,a3
    const int32_t corrected = raw + q_bias[ch];
     864:	00ec8733          	add	a4,s9,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     868:	03f705b3          	mul	a1,a4,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     86c:	400006b7          	lui	a3,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     870:	00000513          	li	a0,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
     874:	03f71733          	mulh	a4,a4,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     878:	00d586b3          	add	a3,a1,a3
     87c:	00b6b5b3          	sltu	a1,a3,a1
     880:	01f6d693          	srli	a3,a3,0x1f
     884:	00e58733          	add	a4,a1,a4
     888:	00171713          	slli	a4,a4,0x1
     88c:	00d766b3          	or	a3,a4,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     890:	01f6d713          	srli	a4,a3,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     894:	00d2f5b3          	and	a1,t0,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     898:	01770733          	add	a4,a4,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     89c:	00b73733          	sltu	a4,a4,a1
     8a0:	4146d6b3          	sra	a3,a3,s4
     8a4:	00d70733          	add	a4,a4,a3
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     8a8:	00074a63          	bltz	a4,8bc <conv1d_sw.constprop.0+0x594>
     8ac:	07f00513          	li	a0,127
     8b0:	00e54663          	blt	a0,a4,8bc <conv1d_sw.constprop.0+0x594>
     8b4:	01871513          	slli	a0,a4,0x18
     8b8:	41855513          	srai	a0,a0,0x18
    const int32_t corrected = raw + q_bias[ch];
     8bc:	00fc07b3          	add	a5,s8,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     8c0:	03e786b3          	mul	a3,a5,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     8c4:	40000737          	lui	a4,0x40000
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     8c8:	00a88023          	sb	a0,0(a7)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     8cc:	00000593          	li	a1,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
     8d0:	03e797b3          	mulh	a5,a5,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     8d4:	00e68733          	add	a4,a3,a4
     8d8:	00d736b3          	sltu	a3,a4,a3
     8dc:	01f75713          	srli	a4,a4,0x1f
     8e0:	00f687b3          	add	a5,a3,a5
     8e4:	00179793          	slli	a5,a5,0x1
     8e8:	00e7e733          	or	a4,a5,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     8ec:	01f75793          	srli	a5,a4,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     8f0:	00eef6b3          	and	a3,t4,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     8f4:	016787b3          	add	a5,a5,s6
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     8f8:	00d7b7b3          	sltu	a5,a5,a3
     8fc:	41375733          	sra	a4,a4,s3
     900:	00e787b3          	add	a5,a5,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     904:	0007ca63          	bltz	a5,918 <conv1d_sw.constprop.0+0x5f0>
     908:	07f00593          	li	a1,127
     90c:	00f5c663          	blt	a1,a5,918 <conv1d_sw.constprop.0+0x5f0>
     910:	01879593          	slli	a1,a5,0x18
     914:	4185d593          	srai	a1,a1,0x18
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     918:	00b880a3          	sb	a1,1(a7)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     91c:	00160613          	addi	a2,a2,1
     920:	7fa00793          	li	a5,2042
     924:	00288893          	addi	a7,a7,2
     928:	b0f61ee3          	bne	a2,a5,444 <conv1d_sw.constprop.0+0x11c>
}
     92c:	04c12403          	lw	s0,76(sp)
     930:	04812483          	lw	s1,72(sp)
     934:	04412903          	lw	s2,68(sp)
     938:	04012983          	lw	s3,64(sp)
     93c:	03c12a03          	lw	s4,60(sp)
     940:	03812a83          	lw	s5,56(sp)
     944:	03412b03          	lw	s6,52(sp)
     948:	03012b83          	lw	s7,48(sp)
     94c:	02c12c03          	lw	s8,44(sp)
     950:	02812c83          	lw	s9,40(sp)
     954:	02412d03          	lw	s10,36(sp)
     958:	02012d83          	lw	s11,32(sp)
     95c:	05010113          	addi	sp,sp,80
     960:	00008067          	ret

00000964 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     964:	00052703          	lw	a4,0(a0)
     968:	001967b7          	lui	a5,0x196
     96c:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
     970:	02f70733          	mul	a4,a4,a5
     974:	3c6ef6b7          	lui	a3,0x3c6ef
     978:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     97c:	80001e37          	lui	t3,0x80001
     980:	044e0e13          	addi	t3,t3,68 # 80001044 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     984:	400008b7          	lui	a7,0x40000
     988:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     98c:	80001837          	lui	a6,0x80001
     990:	03880813          	addi	a6,a6,56 # 80001038 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     994:	800015b7          	lui	a1,0x80001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     998:	00d70733          	add	a4,a4,a3
     99c:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     9a0:	01475713          	srli	a4,a4,0x14
     9a4:	80070713          	addi	a4,a4,-2048 # 3ffff800 <__neorv32_ram_size+0x3ffef800>
     9a8:	00ee2023          	sw	a4,0(t3)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     9ac:	02c58593          	addi	a1,a1,44 # 8000102c <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9b0:	00d60633          	add	a2,a2,a3
     9b4:	02f60733          	mul	a4,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9b8:	00667633          	and	a2,a2,t1
     9bc:	01166633          	or	a2,a2,a7
     9c0:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9c4:	00d70733          	add	a4,a4,a3
     9c8:	02f70633          	mul	a2,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     9cc:	01875713          	srli	a4,a4,0x18
     9d0:	00777713          	andi	a4,a4,7
     9d4:	00570713          	addi	a4,a4,5
     9d8:	00e5a023          	sw	a4,0(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9dc:	00d60633          	add	a2,a2,a3
     9e0:	02f60733          	mul	a4,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     9e4:	01465613          	srli	a2,a2,0x14
     9e8:	80060613          	addi	a2,a2,-2048
     9ec:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9f0:	00d70733          	add	a4,a4,a3
     9f4:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9f8:	00677733          	and	a4,a4,t1
     9fc:	01176733          	or	a4,a4,a7
     a00:	00e82223          	sw	a4,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a04:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a08:	0187d713          	srli	a4,a5,0x18
     a0c:	00777713          	andi	a4,a4,7
     a10:	00570713          	addi	a4,a4,5
     a14:	00e5a223          	sw	a4,4(a1)
    for (uint32_t c = 0; c < ch; ++c) {
     a18:	00f52023          	sw	a5,0(a0)
}
     a1c:	00008067          	ret

00000a20 <run_residual.constprop.0>:
    const uint32_t errors = bytes_diff(out->bytes, buf_verify.bytes, len_out * 2U);
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(is_avg ? METRIC_AVGPOOL : METRIC_MAXPOOL, len_in, 2U, stride, total, h, errors, chosen);
}

static void run_residual(volatile uint32_t *regs, const act_tensor_t *a, const act_tensor_t *b,
     a20:	f9010113          	addi	sp,sp,-112
     a24:	06912223          	sw	s1,100(sp)
    prof = (profile_t){0};
     a28:	800014b7          	lui	s1,0x80001
static void run_residual(volatile uint32_t *regs, const act_tensor_t *a, const act_tensor_t *b,
     a2c:	07212023          	sw	s2,96(sp)
     a30:	05412c23          	sw	s4,88(sp)
     a34:	05612823          	sw	s6,80(sp)
     a38:	05712623          	sw	s7,76(sp)
     a3c:	06112623          	sw	ra,108(sp)
     a40:	06812423          	sw	s0,104(sp)
     a44:	05312e23          	sw	s3,92(sp)
     a48:	05512a23          	sw	s5,84(sp)
     a4c:	05812423          	sw	s8,72(sp)
    prof = (profile_t){0};
     a50:	01048493          	addi	s1,s1,16 # 80001010 <prof>
static void run_residual(volatile uint32_t *regs, const act_tensor_t *a, const act_tensor_t *b,
     a54:	00060913          	mv	s2,a2
     a58:	00050a13          	mv	s4,a0
     a5c:	00058b93          	mv	s7,a1
                         act_tensor_t *out, uint32_t len, uint32_t ch) {
    const uint32_t count = len * ch;
     a60:	00161b13          	slli	s6,a2,0x1
    prof = (profile_t){0};
     a64:	0004a023          	sw	zero,0(s1)
     a68:	0004a223          	sw	zero,4(s1)
     a6c:	0004a423          	sw	zero,8(s1)
     a70:	0004a623          	sw	zero,12(s1)
     a74:	0004a823          	sw	zero,16(s1)
     a78:	0004aa23          	sw	zero,20(s1)
     a7c:	0004ac23          	sw	zero,24(s1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a80:	b0002473          	csrr	s0,mcycle
    vdmem_exec(regs, a, b, out, ctrl);
     a84:	80003c37          	lui	s8,0x80003
    const uint32_t ctrl = 1U | (count << 8);
     a88:	00961693          	slli	a3,a2,0x9
    vdmem_exec(regs, a, b, out, ctrl);
     a8c:	0016e693          	ori	a3,a3,1
     a90:	00058613          	mv	a2,a1
     a94:	c5cc0593          	addi	a1,s8,-932 # 80002c5c <buf_skip>
    prof = (profile_t){0};
     a98:	0004a023          	sw	zero,0(s1)
     a9c:	0004a223          	sw	zero,4(s1)
     aa0:	0004a423          	sw	zero,8(s1)
     aa4:	0004a623          	sw	zero,12(s1)
     aa8:	0004a823          	sw	zero,16(s1)
     aac:	0004aa23          	sw	zero,20(s1)
     ab0:	0004ac23          	sw	zero,24(s1)
    vdmem_exec(regs, a, b, out, ctrl);
     ab4:	f54ff0ef          	jal	208 <vdmem_exec.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     ab8:	b00029f3          	csrr	s3,mcycle
    residual_add_hw(regs, a, b, out, count);
#else
    residual_add(a->bytes, b->bytes, out->bytes, count);
#endif
    const uint32_t total = cycle() - t0;
    const profile_t chosen = prof;
     abc:	0004a803          	lw	a6,0(s1)
     ac0:	0044a503          	lw	a0,4(s1)
     ac4:	0084a583          	lw	a1,8(s1)
     ac8:	00c4a603          	lw	a2,12(s1)
     acc:	0104a683          	lw	a3,16(s1)
     ad0:	0144a703          	lw	a4,20(s1)
     ad4:	0184a783          	lw	a5,24(s1)
     ad8:	01012423          	sw	a6,8(sp)
     adc:	00a12623          	sw	a0,12(sp)
     ae0:	00b12823          	sw	a1,16(sp)
     ae4:	00c12a23          	sw	a2,20(sp)
     ae8:	00d12c23          	sw	a3,24(sp)
     aec:	00e12e23          	sw	a4,28(sp)
     af0:	02f12023          	sw	a5,32(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     af4:	b0002af3          	csrr	s5,mcycle
    uint32_t hash = UINT32_C(2166136261);
     af8:	811caeb7          	lui	t4,0x811ca
     afc:	dc5e8e93          	addi	t4,t4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    for (uint32_t i = 0; i < count; ++i)
     b00:	100b0a63          	beqz	s6,c14 <run_residual.constprop.0+0x1f4>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     b04:	010006b7          	lui	a3,0x1000
     b08:	05912223          	sw	s9,68(sp)
     b0c:	000b8593          	mv	a1,s7
     b10:	016b8f33          	add	t5,s7,s6
    for (uint32_t i = 0; i < count; ++i)
     b14:	000b8793          	mv	a5,s7
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     b18:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
     b1c:	0007c703          	lbu	a4,0(a5)
    for (uint32_t i = 0; i < count; ++i)
     b20:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     b24:	01d74733          	xor	a4,a4,t4
     b28:	02d70eb3          	mul	t4,a4,a3
    for (uint32_t i = 0; i < count; ++i)
     b2c:	ffe798e3          	bne	a5,t5,b1c <run_residual.constprop.0+0xfc>
    for (uint32_t i = 0; i < count; ++i) {
     b30:	80002337          	lui	t1,0x80002
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     b34:	000103b7          	lui	t2,0x10
     b38:	00008637          	lui	a2,0x8
     b3c:	000a0513          	mv	a0,s4
     b40:	c5830e13          	addi	t3,t1,-936 # 80001c58 <buf_verify>
     b44:	016a0833          	add	a6,s4,s6
     b48:	c5cc0893          	addi	a7,s8,-932
    for (uint32_t i = 0; i < count; ++i)
     b4c:	c5830313          	addi	t1,t1,-936
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     b50:	3b0002b7          	lui	t0,0x3b000
     b54:	45000fb7          	lui	t6,0x45000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     b58:	fff38393          	addi	t2,t2,-1 # ffff <__crt0_copy_data_src_begin+0xc577>
     b5c:	fff60613          	addi	a2,a2,-1 # 7fff <__crt0_copy_data_src_begin+0x4577>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     b60:	08000493          	li	s1,128
     b64:	07f00a13          	li	s4,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     b68:	00050b03          	lb	s6,0(a0)
     b6c:	00088b83          	lb	s7,0(a7)
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     b70:	000086b7          	lui	a3,0x8
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     b74:	41fb5713          	srai	a4,s6,0x1f
     b78:	41fbd793          	srai	a5,s7,0x1f
     b7c:	010bdc93          	srli	s9,s7,0x10
     b80:	010b5c13          	srli	s8,s6,0x10
     b84:	01079793          	slli	a5,a5,0x10
     b88:	01071713          	slli	a4,a4,0x10
     b8c:	00fce7b3          	or	a5,s9,a5
     b90:	010b9b93          	slli	s7,s7,0x10
     b94:	00ec6733          	or	a4,s8,a4
     b98:	010b1b13          	slli	s6,s6,0x10
     b9c:	036fbb33          	mulhu	s6,t6,s6
     ba0:	02f287b3          	mul	a5,t0,a5
     ba4:	0372bbb3          	mulhu	s7,t0,s7
     ba8:	02ef8733          	mul	a4,t6,a4
     bac:	017787b3          	add	a5,a5,s7
     bb0:	01670733          	add	a4,a4,s6
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
     bb4:	00e787b3          	add	a5,a5,a4
     bb8:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     bbc:	4107d713          	srai	a4,a5,0x10
     bc0:	0077fb33          	and	s6,a5,t2
     bc4:	0007c463          	bltz	a5,bcc <run_residual.constprop.0+0x1ac>
     bc8:	00060693          	mv	a3,a2
     bcc:	0166b6b3          	sltu	a3,a3,s6
     bd0:	00e686b3          	add	a3,a3,a4
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     bd4:	12968463          	beq	a3,s1,cfc <run_residual.constprop.0+0x2dc>
     bd8:	00d30023          	sb	a3,0(t1)
    for (uint32_t i = 0; i < count; ++i) {
     bdc:	00150513          	addi	a0,a0,1
     be0:	00188893          	addi	a7,a7,1
     be4:	00130313          	addi	t1,t1,1
     be8:	f90510e3          	bne	a0,a6,b68 <run_residual.constprop.0+0x148>
    uint32_t errors = 0;
     bec:	00000b13          	li	s6,0
        errors += a[i] != b[i];
     bf0:	00058783          	lb	a5,0(a1)
     bf4:	000e0703          	lb	a4,0(t3)
    for (uint32_t i = 0; i < count; ++i)
     bf8:	00158593          	addi	a1,a1,1
     bfc:	001e0e13          	addi	t3,t3,1
        errors += a[i] != b[i];
     c00:	40e787b3          	sub	a5,a5,a4
     c04:	00f037b3          	snez	a5,a5
     c08:	00fb0b33          	add	s6,s6,a5
    for (uint32_t i = 0; i < count; ++i)
     c0c:	ffe592e3          	bne	a1,t5,bf0 <run_residual.constprop.0+0x1d0>
     c10:	04412c83          	lw	s9,68(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     c14:	b0002673          	csrr	a2,mcycle
    verify_cycles += cycle() - t0;
     c18:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     c1c:	80c1a703          	lw	a4,-2036(gp) # 8000000c <metric_count>
    verify_cycles += cycle() - t0;
     c20:	415787b3          	sub	a5,a5,s5
     c24:	00c787b3          	add	a5,a5,a2
     c28:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     c2c:	03f00793          	li	a5,63
     c30:	00812883          	lw	a7,8(sp)
     c34:	00c12803          	lw	a6,12(sp)
     c38:	01012503          	lw	a0,16(sp)
     c3c:	01412283          	lw	t0,20(sp)
     c40:	01812f83          	lw	t6,24(sp)
     c44:	01c12f03          	lw	t5,28(sp)
     c48:	02012e03          	lw	t3,32(sp)
     c4c:	08e7e063          	bltu	a5,a4,ccc <run_residual.constprop.0+0x2ac>
    m->kind = kind;
     c50:	800006b7          	lui	a3,0x80000
     c54:	01068693          	addi	a3,a3,16 # 80000010 <metrics>
     c58:	00671313          	slli	t1,a4,0x6
     c5c:	006687b3          	add	a5,a3,t1
     c60:	00400393          	li	t2,4
     c64:	0077ae23          	sw	t2,28(a5)
    m->ch = ch;
     c68:	00200393          	li	t2,2
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     c6c:	01088633          	add	a2,a7,a6
    m->ch = ch;
     c70:	0277a423          	sw	t2,40(a5)
    const uint32_t total = cycle() - t0;
     c74:	408989b3          	sub	s3,s3,s0
    m->stride = stride;
     c78:	00100393          	li	t2,1
    m->index = metric_count;
     c7c:	02e7a023          	sw	a4,32(a5)
    m->len = len;
     c80:	0327a223          	sw	s2,36(a5)
    m->stride = stride;
     c84:	0277a623          	sw	t2,44(a5)
    m->total = total;
     c88:	0337a823          	sw	s3,48(a5)
    m->hash = hash;
     c8c:	03d7ac23          	sw	t4,56(a5)
    m->errors = errors;
     c90:	0367ae23          	sw	s6,60(a5)
    m->p = chosen;
     c94:	0117a023          	sw	a7,0(a5)
     c98:	0107a223          	sw	a6,4(a5)
     c9c:	00a7a423          	sw	a0,8(a5)
     ca0:	0057a623          	sw	t0,12(a5)
     ca4:	01f7a823          	sw	t6,16(a5)
     ca8:	01e7aa23          	sw	t5,20(a5)
     cac:	01c7ac23          	sw	t3,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     cb0:	00a607b3          	add	a5,a2,a0
    m->other = total > accounted ? total - accounted : 0U;
     cb4:	00000613          	li	a2,0
     cb8:	0537ee63          	bltu	a5,s3,d14 <run_residual.constprop.0+0x2f4>
     cbc:	006686b3          	add	a3,a3,t1
    ++metric_count;
     cc0:	00170713          	addi	a4,a4,1
    m->other = total > accounted ? total - accounted : 0U;
     cc4:	02c6aa23          	sw	a2,52(a3)
    ++metric_count;
     cc8:	80e1a623          	sw	a4,-2036(gp) # 8000000c <metric_count>
    residual_add_hw(regs, a, b, &buf_verify, count);
#endif
    const uint32_t errors = bytes_diff(out->bytes, buf_verify.bytes, count);
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_ADD, len, ch, 1U, total, h, errors, chosen);
}
     ccc:	06c12083          	lw	ra,108(sp)
     cd0:	06812403          	lw	s0,104(sp)
     cd4:	06412483          	lw	s1,100(sp)
     cd8:	06012903          	lw	s2,96(sp)
     cdc:	05c12983          	lw	s3,92(sp)
     ce0:	05812a03          	lw	s4,88(sp)
     ce4:	05412a83          	lw	s5,84(sp)
     ce8:	05012b03          	lw	s6,80(sp)
     cec:	04c12b83          	lw	s7,76(sp)
     cf0:	04812c03          	lw	s8,72(sp)
     cf4:	07010113          	addi	sp,sp,112
     cf8:	00008067          	ret
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     cfc:	01430023          	sb	s4,0(t1)
    for (uint32_t i = 0; i < count; ++i) {
     d00:	00150513          	addi	a0,a0,1
     d04:	00188893          	addi	a7,a7,1
     d08:	00130313          	addi	t1,t1,1
     d0c:	e5051ee3          	bne	a0,a6,b68 <run_residual.constprop.0+0x148>
     d10:	eddff06f          	j	bec <run_residual.constprop.0+0x1cc>
    m->other = total > accounted ? total - accounted : 0U;
     d14:	40f98633          	sub	a2,s3,a5
     d18:	fa5ff06f          	j	cbc <run_residual.constprop.0+0x29c>

00000d1c <run_pool.constprop.0>:
static void run_pool(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     d1c:	f9010113          	addi	sp,sp,-112
     d20:	05312e23          	sw	s3,92(sp)
     d24:	05812423          	sw	s8,72(sp)
    prof = (profile_t){0};
     d28:	800019b7          	lui	s3,0x80001
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     d2c:	fff68c13          	addi	s8,a3,-1
static void run_pool(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     d30:	06812423          	sw	s0,104(sp)
     d34:	07212023          	sw	s2,96(sp)
     d38:	05412c23          	sw	s4,88(sp)
     d3c:	05512a23          	sw	s5,84(sp)
     d40:	05612823          	sw	s6,80(sp)
     d44:	05712623          	sw	s7,76(sp)
     d48:	06112623          	sw	ra,108(sp)
     d4c:	06912223          	sw	s1,100(sp)
    prof = (profile_t){0};
     d50:	01098993          	addi	s3,s3,16 # 80001010 <prof>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     d54:	00cc0c33          	add	s8,s8,a2
     d58:	02dc5bb3          	divu	s7,s8,a3
static void run_pool(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     d5c:	00068a13          	mv	s4,a3
     d60:	00060a93          	mv	s5,a2
     d64:	00050913          	mv	s2,a0
     d68:	00058413          	mv	s0,a1
     d6c:	00070b13          	mv	s6,a4
    prof = (profile_t){0};
     d70:	0009a023          	sw	zero,0(s3)
     d74:	0009a223          	sw	zero,4(s3)
     d78:	0009a423          	sw	zero,8(s3)
     d7c:	0009a623          	sw	zero,12(s3)
     d80:	0009a823          	sw	zero,16(s3)
     d84:	0009aa23          	sw	zero,20(s3)
     d88:	0009ac23          	sw	zero,24(s3)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d8c:	b00024f3          	csrr	s1,mcycle
    const uint32_t ctrl = op | ((stride == 2U) << 3) | (len_in << 8);
     d90:	ffe68793          	addi	a5,a3,-2
     d94:	fbf70713          	addi	a4,a4,-65
     d98:	00861693          	slli	a3,a2,0x8
     d9c:	0017b793          	seqz	a5,a5
     da0:	00e6e6b3          	or	a3,a3,a4
     da4:	00379793          	slli	a5,a5,0x3
    vdmem_exec(regs, in, 0, out, ctrl);
     da8:	00058613          	mv	a2,a1
     dac:	00f6e6b3          	or	a3,a3,a5
     db0:	00000593          	li	a1,0
    prof = (profile_t){0};
     db4:	0009a023          	sw	zero,0(s3)
     db8:	0009a223          	sw	zero,4(s3)
     dbc:	0009a423          	sw	zero,8(s3)
     dc0:	0009a623          	sw	zero,12(s3)
     dc4:	0009a823          	sw	zero,16(s3)
     dc8:	0009aa23          	sw	zero,20(s3)
     dcc:	0009ac23          	sw	zero,24(s3)
    vdmem_exec(regs, in, 0, out, ctrl);
     dd0:	c38ff0ef          	jal	208 <vdmem_exec.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     dd4:	b0002673          	csrr	a2,mcycle
    const profile_t chosen = prof;
     dd8:	0009a883          	lw	a7,0(s3)
     ddc:	0049a803          	lw	a6,4(s3)
     de0:	0089a503          	lw	a0,8(s3)
     de4:	00c9a583          	lw	a1,12(s3)
     de8:	0109a683          	lw	a3,16(s3)
     dec:	0149a703          	lw	a4,20(s3)
     df0:	0189a783          	lw	a5,24(s3)
     df4:	01112423          	sw	a7,8(sp)
     df8:	01012623          	sw	a6,12(sp)
     dfc:	00a12823          	sw	a0,16(sp)
     e00:	00b12a23          	sw	a1,20(sp)
     e04:	00d12c23          	sw	a3,24(sp)
     e08:	00e12e23          	sw	a4,28(sp)
     e0c:	02f12023          	sw	a5,32(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     e10:	b0002ef3          	csrr	t4,mcycle
    const uint32_t h = fnv1a(out->bytes, len_out * 2U);
     e14:	001b9893          	slli	a7,s7,0x1
    for (uint32_t i = 0; i < count; ++i)
     e18:	28088863          	beqz	a7,10a8 <run_pool.constprop.0+0x38c>
    uint32_t hash = UINT32_C(2166136261);
     e1c:	811ca337          	lui	t1,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     e20:	01000737          	lui	a4,0x1000
     e24:	00040793          	mv	a5,s0
     e28:	00888e33          	add	t3,a7,s0
    uint32_t hash = UINT32_C(2166136261);
     e2c:	dc530313          	addi	t1,t1,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     e30:	19370713          	addi	a4,a4,403 # 1000193 <__neorv32_ram_size+0xff0193>
     e34:	0007c583          	lbu	a1,0(a5)
    for (uint32_t i = 0; i < count; ++i)
     e38:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     e3c:	0065c5b3          	xor	a1,a1,t1
     e40:	02e58333          	mul	t1,a1,a4
    for (uint32_t i = 0; i < count; ++i)
     e44:	fefe18e3          	bne	t3,a5,e34 <run_pool.constprop.0+0x118>
    if (is_avg) avgpool_2ch(in->bytes, buf_verify.bytes, len_in, stride);
     e48:	04400793          	li	a5,68
     e4c:	1cfb0063          	beq	s6,a5,100c <run_pool.constprop.0+0x2f0>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     e50:	274c6863          	bltu	s8,s4,10c0 <run_pool.constprop.0+0x3a4>
     e54:	800027b7          	lui	a5,0x80002
     e58:	c5878813          	addi	a6,a5,-936 # 80001c58 <buf_verify>
     e5c:	001a1f13          	slli	t5,s4,0x1
     e60:	00090513          	mv	a0,s2
     e64:	c5878793          	addi	a5,a5,-936
    uint32_t hash = UINT32_C(2166136261);
     e68:	00100713          	li	a4,1
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     e6c:	00000693          	li	a3,0
            int8_t v = in[i0 * 2U + c];
     e70:	00050e03          	lb	t3,0(a0)
            if (has_next) {
     e74:	13576e63          	bltu	a4,s5,fb0 <run_pool.constprop.0+0x294>
            out[pos * 2U + c] = v;
     e78:	01c78023          	sb	t3,0(a5)
            int8_t v = in[i0 * 2U + c];
     e7c:	00150583          	lb	a1,1(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     e80:	00168693          	addi	a3,a3,1
     e84:	01470733          	add	a4,a4,s4
            out[pos * 2U + c] = v;
     e88:	00b780a3          	sb	a1,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     e8c:	01e50533          	add	a0,a0,t5
     e90:	00278793          	addi	a5,a5,2
     e94:	fd76eee3          	bltu	a3,s7,e70 <run_pool.constprop.0+0x154>
    for (uint32_t i = 0; i < count; ++i)
     e98:	02088a63          	beqz	a7,ecc <run_pool.constprop.0+0x1b0>
     e9c:	00888e33          	add	t3,a7,s0
     ea0:	00040593          	mv	a1,s0
     ea4:	00080513          	mv	a0,a6
    uint32_t errors = 0;
     ea8:	00000893          	li	a7,0
        errors += a[i] != b[i];
     eac:	00058783          	lb	a5,0(a1)
     eb0:	00050703          	lb	a4,0(a0)
    for (uint32_t i = 0; i < count; ++i)
     eb4:	00158593          	addi	a1,a1,1
     eb8:	00150513          	addi	a0,a0,1
        errors += a[i] != b[i];
     ebc:	40e787b3          	sub	a5,a5,a4
     ec0:	00f037b3          	snez	a5,a5
     ec4:	00f888b3          	add	a7,a7,a5
    for (uint32_t i = 0; i < count; ++i)
     ec8:	ffc592e3          	bne	a1,t3,eac <run_pool.constprop.0+0x190>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     ecc:	b00025f3          	csrr	a1,mcycle
    verify_cycles += cycle() - t0;
     ed0:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     ed4:	80c1a703          	lw	a4,-2036(gp) # 8000000c <metric_count>
    verify_cycles += cycle() - t0;
     ed8:	41d787b3          	sub	a5,a5,t4
     edc:	00b787b3          	add	a5,a5,a1
     ee0:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     ee4:	03f00793          	li	a5,63
     ee8:	00812e83          	lw	t4,8(sp)
     eec:	00c12e03          	lw	t3,12(sp)
     ef0:	01012803          	lw	a6,16(sp)
     ef4:	01412403          	lw	s0,20(sp)
     ef8:	01812383          	lw	t2,24(sp)
     efc:	01c12283          	lw	t0,28(sp)
     f00:	02012f83          	lw	t6,32(sp)
     f04:	06e7ee63          	bltu	a5,a4,f80 <run_pool.constprop.0+0x264>
    m->kind = kind;
     f08:	800006b7          	lui	a3,0x80000
     f0c:	01068693          	addi	a3,a3,16 # 80000010 <metrics>
     f10:	00671f13          	slli	t5,a4,0x6
     f14:	01e687b3          	add	a5,a3,t5
    const uint32_t total = cycle() - t0;
     f18:	40960633          	sub	a2,a2,s1
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     f1c:	01ce85b3          	add	a1,t4,t3
    m->kind = kind;
     f20:	fbeb0b13          	addi	s6,s6,-66
    m->ch = ch;
     f24:	00200493          	li	s1,2
    m->kind = kind;
     f28:	0167ae23          	sw	s6,28(a5)
    m->index = metric_count;
     f2c:	02e7a023          	sw	a4,32(a5)
    m->len = len;
     f30:	0357a223          	sw	s5,36(a5)
    m->ch = ch;
     f34:	0297a423          	sw	s1,40(a5)
    m->stride = stride;
     f38:	0347a623          	sw	s4,44(a5)
    m->total = total;
     f3c:	02c7a823          	sw	a2,48(a5)
    m->hash = hash;
     f40:	0267ac23          	sw	t1,56(a5)
    m->errors = errors;
     f44:	0317ae23          	sw	a7,60(a5)
    m->p = chosen;
     f48:	01d7a023          	sw	t4,0(a5)
     f4c:	01c7a223          	sw	t3,4(a5)
     f50:	0107a423          	sw	a6,8(a5)
     f54:	0087a623          	sw	s0,12(a5)
     f58:	0077a823          	sw	t2,16(a5)
     f5c:	0057aa23          	sw	t0,20(a5)
     f60:	01f7ac23          	sw	t6,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     f64:	010587b3          	add	a5,a1,a6
    m->other = total > accounted ? total - accounted : 0U;
     f68:	00000593          	li	a1,0
     f6c:	08c7ec63          	bltu	a5,a2,1004 <run_pool.constprop.0+0x2e8>
     f70:	01e686b3          	add	a3,a3,t5
    ++metric_count;
     f74:	00170713          	addi	a4,a4,1
    m->other = total > accounted ? total - accounted : 0U;
     f78:	02b6aa23          	sw	a1,52(a3)
    ++metric_count;
     f7c:	80e1a623          	sw	a4,-2036(gp) # 8000000c <metric_count>
}
     f80:	06c12083          	lw	ra,108(sp)
     f84:	06812403          	lw	s0,104(sp)
     f88:	06412483          	lw	s1,100(sp)
     f8c:	06012903          	lw	s2,96(sp)
     f90:	05c12983          	lw	s3,92(sp)
     f94:	05812a03          	lw	s4,88(sp)
     f98:	05412a83          	lw	s5,84(sp)
     f9c:	05012b03          	lw	s6,80(sp)
     fa0:	04c12b83          	lw	s7,76(sp)
     fa4:	04812c03          	lw	s8,72(sp)
     fa8:	07010113          	addi	sp,sp,112
     fac:	00008067          	ret
                if (v1 > v) v = v1;
     fb0:	00254583          	lbu	a1,2(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     fb4:	00168693          	addi	a3,a3,1
     fb8:	01470733          	add	a4,a4,s4
                if (v1 > v) v = v1;
     fbc:	01859f93          	slli	t6,a1,0x18
     fc0:	418fdf93          	srai	t6,t6,0x18
     fc4:	01cfd463          	bge	t6,t3,fcc <run_pool.constprop.0+0x2b0>
     fc8:	000e0593          	mv	a1,t3
            out[pos * 2U + c] = v;
     fcc:	00b78023          	sb	a1,0(a5)
                if (v1 > v) v = v1;
     fd0:	00354e03          	lbu	t3,3(a0)
     fd4:	00154583          	lbu	a1,1(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     fd8:	01e50533          	add	a0,a0,t5
                if (v1 > v) v = v1;
     fdc:	018e1f93          	slli	t6,t3,0x18
     fe0:	01859293          	slli	t0,a1,0x18
     fe4:	418fdf93          	srai	t6,t6,0x18
     fe8:	4182d293          	srai	t0,t0,0x18
     fec:	01f2d463          	bge	t0,t6,ff4 <run_pool.constprop.0+0x2d8>
     ff0:	000e0593          	mv	a1,t3
            out[pos * 2U + c] = v;
     ff4:	00b780a3          	sb	a1,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     ff8:	00278793          	addi	a5,a5,2
     ffc:	e776eae3          	bltu	a3,s7,e70 <run_pool.constprop.0+0x154>
    1000:	e99ff06f          	j	e98 <run_pool.constprop.0+0x17c>
    m->other = total > accounted ? total - accounted : 0U;
    1004:	40f605b3          	sub	a1,a2,a5
    1008:	f69ff06f          	j	f70 <run_pool.constprop.0+0x254>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    100c:	0b4c6a63          	bltu	s8,s4,10c0 <run_pool.constprop.0+0x3a4>
    1010:	800027b7          	lui	a5,0x80002
    1014:	c5878813          	addi	a6,a5,-936 # 80001c58 <buf_verify>
    1018:	001a1f13          	slli	t5,s4,0x1
    101c:	00090513          	mv	a0,s2
    1020:	c5878793          	addi	a5,a5,-936
    uint32_t hash = UINT32_C(2166136261);
    1024:	00100693          	li	a3,1
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1028:	00000713          	li	a4,0
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    102c:	00050583          	lb	a1,0(a0)
        if (i0 + 1U < len_in) {
    1030:	0356e663          	bltu	a3,s5,105c <run_pool.constprop.0+0x340>
            out[pos * 2U] = in[i0 * 2U];
    1034:	00b78023          	sb	a1,0(a5)
            out[pos * 2U + 1U] = in[i0 * 2U + 1U];
    1038:	00150583          	lb	a1,1(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    103c:	00170713          	addi	a4,a4,1
    1040:	014686b3          	add	a3,a3,s4
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1044:	00b780a3          	sb	a1,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1048:	01e50533          	add	a0,a0,t5
    104c:	00278793          	addi	a5,a5,2
    1050:	e57774e3          	bgeu	a4,s7,e98 <run_pool.constprop.0+0x17c>
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1054:	00050583          	lb	a1,0(a0)
        if (i0 + 1U < len_in) {
    1058:	fd56fee3          	bgeu	a3,s5,1034 <run_pool.constprop.0+0x318>
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    105c:	00250e03          	lb	t3,2(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1060:	00278793          	addi	a5,a5,2
    1064:	00170713          	addi	a4,a4,1
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1068:	00be0e33          	add	t3,t3,a1
    106c:	01fe5593          	srli	a1,t3,0x1f
    1070:	01c585b3          	add	a1,a1,t3
    1074:	4015d593          	srai	a1,a1,0x1
    1078:	feb78f23          	sb	a1,-2(a5)
    107c:	00350583          	lb	a1,3(a0)
    1080:	00150e03          	lb	t3,1(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1084:	014686b3          	add	a3,a3,s4
    1088:	01e50533          	add	a0,a0,t5
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    108c:	00be0e33          	add	t3,t3,a1
    1090:	01fe5593          	srli	a1,t3,0x1f
    1094:	01c585b3          	add	a1,a1,t3
    1098:	4015d593          	srai	a1,a1,0x1
    109c:	feb78fa3          	sb	a1,-1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    10a0:	f97766e3          	bltu	a4,s7,102c <run_pool.constprop.0+0x310>
    10a4:	df5ff06f          	j	e98 <run_pool.constprop.0+0x17c>
    uint32_t hash = UINT32_C(2166136261);
    10a8:	811ca337          	lui	t1,0x811ca
    if (is_avg) avgpool_2ch(in->bytes, buf_verify.bytes, len_in, stride);
    10ac:	04400793          	li	a5,68
    uint32_t hash = UINT32_C(2166136261);
    10b0:	dc530313          	addi	t1,t1,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    if (is_avg) avgpool_2ch(in->bytes, buf_verify.bytes, len_in, stride);
    10b4:	00fb0c63          	beq	s6,a5,10cc <run_pool.constprop.0+0x3b0>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    10b8:	d94c7ee3          	bgeu	s8,s4,e54 <run_pool.constprop.0+0x138>
    10bc:	e11ff06f          	j	ecc <run_pool.constprop.0+0x1b0>
    10c0:	80002537          	lui	a0,0x80002
    10c4:	c5850813          	addi	a6,a0,-936 # 80001c58 <buf_verify>
    10c8:	dd9ff06f          	j	ea0 <run_pool.constprop.0+0x184>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    10cc:	f54c72e3          	bgeu	s8,s4,1010 <run_pool.constprop.0+0x2f4>
    10d0:	dfdff06f          	j	ecc <run_pool.constprop.0+0x1b0>

000010d4 <run_preact.constprop.0>:
static void run_preact(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
    10d4:	f7010113          	addi	sp,sp,-144
    10d8:	07412c23          	sw	s4,120(sp)
    prof = (profile_t){0};
    10dc:	80001a37          	lui	s4,0x80001
static void run_preact(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
    10e0:	08812423          	sw	s0,136(sp)
    10e4:	08912223          	sw	s1,132(sp)
    10e8:	07312e23          	sw	s3,124(sp)
    10ec:	08112623          	sw	ra,140(sp)
    10f0:	09212023          	sw	s2,128(sp)
    10f4:	07612823          	sw	s6,112(sp)
    10f8:	07712623          	sw	s7,108(sp)
    10fc:	07812423          	sw	s8,104(sp)
    1100:	07a12023          	sw	s10,96(sp)
    1104:	05b12e23          	sw	s11,92(sp)
    prof = (profile_t){0};
    1108:	010a0a13          	addi	s4,s4,16 # 80001010 <prof>
static void run_preact(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
    110c:	00050493          	mv	s1,a0
    1110:	00058413          	mv	s0,a1
    1114:	00060993          	mv	s3,a2
    prof = (profile_t){0};
    1118:	000a2023          	sw	zero,0(s4)
    111c:	000a2223          	sw	zero,4(s4)
    1120:	000a2423          	sw	zero,8(s4)
    1124:	000a2623          	sw	zero,12(s4)
    1128:	000a2823          	sw	zero,16(s4)
    112c:	000a2a23          	sw	zero,20(s4)
    1130:	000a2c23          	sw	zero,24(s4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1134:	b0002df3          	csrr	s11,mcycle
    prof = (profile_t){0};
    1138:	000a2023          	sw	zero,0(s4)
    113c:	000a2223          	sw	zero,4(s4)
    1140:	000a2423          	sw	zero,8(s4)
    1144:	000a2623          	sw	zero,12(s4)
    1148:	000a2823          	sw	zero,16(s4)
    114c:	000a2a23          	sw	zero,20(s4)
    1150:	000a2c23          	sw	zero,24(s4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1154:	b0002e73          	csrr	t3,mcycle
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    1158:	80001bb7          	lui	s7,0x80001
    115c:	044b8b93          	addi	s7,s7,68 # 80001044 <q_bias>
    1160:	000ba583          	lw	a1,0(s7)
    1164:	800007b7          	lui	a5,0x80000
    1168:	f00006b7          	lui	a3,0xf0000
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    116c:	80001b37          	lui	s6,0x80001
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    1170:	0007a603          	lw	a2,0(a5) # 80000000 <total_mmio_w>
    1174:	014a2703          	lw	a4,20(s4)
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1178:	038b0b13          	addi	s6,s6,56 # 80001038 <q_mult>
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    117c:	40b6a023          	sw	a1,1024(a3) # f0000400 <__crt0_stack_top+0x6fff0400>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1180:	000b2683          	lw	a3,0(s6)
    1184:	f0000837          	lui	a6,0xf0000
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1188:	80001c37          	lui	s8,0x80001
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    118c:	44d82023          	sw	a3,1088(a6) # f0000440 <__crt0_stack_top+0x6fff0440>
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1190:	02cc0c13          	addi	s8,s8,44 # 8000102c <q_shift>
    1194:	000c2683          	lw	a3,0(s8)
    1198:	00360613          	addi	a2,a2,3
    119c:	00c7a023          	sw	a2,0(a5)
    11a0:	f00005b7          	lui	a1,0xf0000
    11a4:	40d006b3          	neg	a3,a3
    11a8:	48d5a023          	sw	a3,1152(a1) # f0000480 <__crt0_stack_top+0x6fff0480>
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    11ac:	004ba603          	lw	a2,4(s7)
    11b0:	f00006b7          	lui	a3,0xf0000
    11b4:	0007a303          	lw	t1,0(a5)
    11b8:	40c6a223          	sw	a2,1028(a3) # f0000404 <__crt0_stack_top+0x6fff0404>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    11bc:	004b2683          	lw	a3,4(s6)
    11c0:	f0000637          	lui	a2,0xf0000
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    11c4:	00330313          	addi	t1,t1,3
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    11c8:	44d62223          	sw	a3,1092(a2) # f0000444 <__crt0_stack_top+0x6fff0444>
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    11cc:	004c2883          	lw	a7,4(s8)
    11d0:	0067a023          	sw	t1,0(a5)
    11d4:	f00006b7          	lui	a3,0xf0000
    11d8:	411008b3          	neg	a7,a7
    11dc:	4916a223          	sw	a7,1156(a3) # f0000484 <__crt0_stack_top+0x6fff0484>
    PROF_WRITE(regs[REG_QGLOB], UINT32_C(0x007f0000));
    11e0:	0007a883          	lw	a7,0(a5)
    11e4:	00770713          	addi	a4,a4,7
    11e8:	00ea2a23          	sw	a4,20(s4)
    11ec:	00188893          	addi	a7,a7,1
    11f0:	0117a023          	sw	a7,0(a5)
    11f4:	007f0737          	lui	a4,0x7f0
    11f8:	f00007b7          	lui	a5,0xf0000
    11fc:	4ce7a023          	sw	a4,1216(a5) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1200:	b00027f3          	csrr	a5,mcycle
    prof.setup += cycle() - setup0;
    1204:	000a2703          	lw	a4,0(s4)
    vdmem_exec(regs, in, 0, out, ctrl);
    1208:	00999693          	slli	a3,s3,0x9
    120c:	00040613          	mv	a2,s0
    prof.setup += cycle() - setup0;
    1210:	00e787b3          	add	a5,a5,a4
    1214:	41c787b3          	sub	a5,a5,t3
    vdmem_exec(regs, in, 0, out, ctrl);
    1218:	00000593          	li	a1,0
    prof.setup += cycle() - setup0;
    121c:	00fa2023          	sw	a5,0(s4)
    const uint32_t ctrl = 0U | ((ch == 1U) << 3) | ((len * ch) << 8);
    1220:	00199913          	slli	s2,s3,0x1
    vdmem_exec(regs, in, 0, out, ctrl);
    1224:	fe5fe0ef          	jal	208 <vdmem_exec.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1228:	b0002ef3          	csrr	t4,mcycle
    const profile_t chosen = prof;
    122c:	000a2803          	lw	a6,0(s4)
    1230:	004a2503          	lw	a0,4(s4)
    1234:	008a2583          	lw	a1,8(s4)
    1238:	00ca2603          	lw	a2,12(s4)
    123c:	010a2683          	lw	a3,16(s4)
    1240:	014a2703          	lw	a4,20(s4)
    1244:	018a2783          	lw	a5,24(s4)
    1248:	01012c23          	sw	a6,24(sp)
    124c:	00a12e23          	sw	a0,28(sp)
    1250:	02b12023          	sw	a1,32(sp)
    1254:	02c12223          	sw	a2,36(sp)
    1258:	02d12423          	sw	a3,40(sp)
    125c:	02e12623          	sw	a4,44(sp)
    1260:	02f12823          	sw	a5,48(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1264:	b0002d73          	csrr	s10,mcycle
    uint32_t hash = UINT32_C(2166136261);
    1268:	811ca837          	lui	a6,0x811ca
    for (uint32_t i = 0; i < count; ++i)
    126c:	28090463          	beqz	s2,14f4 <run_preact.constprop.0+0x420>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1270:	010006b7          	lui	a3,0x1000
    1274:	00040793          	mv	a5,s0
    1278:	00890633          	add	a2,s2,s0
    uint32_t hash = UINT32_C(2166136261);
    127c:	dc580813          	addi	a6,a6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1280:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1284:	0007c703          	lbu	a4,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    1288:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    128c:	01074833          	xor	a6,a4,a6
    1290:	02d80833          	mul	a6,a6,a3
    for (uint32_t i = 0; i < count; ++i)
    1294:	fef618e3          	bne	a2,a5,1284 <run_preact.constprop.0+0x1b0>
    for (uint32_t pos = 0; pos < len; ++pos) {
    1298:	26098463          	beqz	s3,1500 <run_preact.constprop.0+0x42c>
    const uint32_t shift = q_shift[ch];
    129c:	004c2a03          	lw	s4,4(s8)
    12a0:	07512a23          	sw	s5,116(sp)
    12a4:	000c2a83          	lw	s5,0(s8)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    12a8:	00100793          	li	a5,1
    12ac:	800025b7          	lui	a1,0x80002
    12b0:	015793b3          	sll	t2,a5,s5
    12b4:	014797b3          	sll	a5,a5,s4
    12b8:	fff38393          	addi	t2,t2,-1
    12bc:	fff78613          	addi	a2,a5,-1
    const int64_t product = (int64_t)corrected * q_mult[ch];
    12c0:	000b2283          	lw	t0,0(s6)
    const int32_t corrected = raw + q_bias[ch];
    12c4:	004bac03          	lw	s8,4(s7)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    12c8:	004b2f83          	lw	t6,4(s6)
    12cc:	07912223          	sw	s9,100(sp)
    12d0:	00048513          	mv	a0,s1
    const int32_t corrected = raw + q_bias[ch];
    12d4:	000bac83          	lw	s9,0(s7)
    12d8:	c5858893          	addi	a7,a1,-936 # 80001c58 <buf_verify>
    const uint32_t threshold = (mask >> 1) + (high < 0);
    12dc:	0013db93          	srli	s7,t2,0x1
    12e0:	00165b13          	srli	s6,a2,0x1
    12e4:	c5858593          	addi	a1,a1,-936
    for (uint32_t pos = 0; pos < len; ++pos) {
    12e8:	00000313          	li	t1,0
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    12ec:	40000f37          	lui	t5,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    12f0:	07f00493          	li	s1,127
    12f4:	01012623          	sw	a6,12(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    12f8:	00050683          	lb	a3,0(a0)
    for (uint32_t pos = 0; pos < len; ++pos) {
    12fc:	00130313          	addi	t1,t1,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1300:	00000e13          	li	t3,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1304:	00469693          	slli	a3,a3,0x4
    const int32_t corrected = raw + q_bias[ch];
    1308:	019686b3          	add	a3,a3,s9
    const int64_t product = (int64_t)corrected * q_mult[ch];
    130c:	02568733          	mul	a4,a3,t0
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1310:	00000813          	li	a6,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1314:	025696b3          	mulh	a3,a3,t0
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1318:	01e707b3          	add	a5,a4,t5
    131c:	00e7b733          	sltu	a4,a5,a4
    1320:	01f7d793          	srli	a5,a5,0x1f
    1324:	00d70733          	add	a4,a4,a3
    1328:	00171713          	slli	a4,a4,0x1
    132c:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1330:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1334:	00f3f6b3          	and	a3,t2,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1338:	01770733          	add	a4,a4,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    133c:	00d73733          	sltu	a4,a4,a3
    1340:	4157d7b3          	sra	a5,a5,s5
    1344:	00f70733          	add	a4,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1348:	00074a63          	bltz	a4,135c <run_preact.constprop.0+0x288>
    134c:	07f00e13          	li	t3,127
    1350:	00e4c663          	blt	s1,a4,135c <run_preact.constprop.0+0x288>
    1354:	01871e13          	slli	t3,a4,0x18
    1358:	418e5e13          	srai	t3,t3,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    135c:	01c58023          	sb	t3,0(a1)
    1360:	00150683          	lb	a3,1(a0)
    for (uint32_t pos = 0; pos < len; ++pos) {
    1364:	00250513          	addi	a0,a0,2
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1368:	00469693          	slli	a3,a3,0x4
    const int32_t corrected = raw + q_bias[ch];
    136c:	018686b3          	add	a3,a3,s8
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1370:	03f68733          	mul	a4,a3,t6
    1374:	03f696b3          	mulh	a3,a3,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1378:	01e707b3          	add	a5,a4,t5
    137c:	00e7b733          	sltu	a4,a5,a4
    1380:	01f7d793          	srli	a5,a5,0x1f
    1384:	00d70733          	add	a4,a4,a3
    1388:	00171713          	slli	a4,a4,0x1
    138c:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1390:	01f7d693          	srli	a3,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1394:	00f67733          	and	a4,a2,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1398:	016686b3          	add	a3,a3,s6
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    139c:	00e6b733          	sltu	a4,a3,a4
    13a0:	4147d7b3          	sra	a5,a5,s4
    13a4:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    13a8:	0007ca63          	bltz	a5,13bc <run_preact.constprop.0+0x2e8>
    13ac:	07f00813          	li	a6,127
    13b0:	00f4c663          	blt	s1,a5,13bc <run_preact.constprop.0+0x2e8>
    13b4:	01879813          	slli	a6,a5,0x18
    13b8:	41885813          	srai	a6,a6,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    13bc:	010580a3          	sb	a6,1(a1)
    for (uint32_t pos = 0; pos < len; ++pos) {
    13c0:	00258593          	addi	a1,a1,2
    13c4:	f3336ae3          	bltu	t1,s3,12f8 <run_preact.constprop.0+0x224>
    13c8:	00c12803          	lw	a6,12(sp)
    for (uint32_t i = 0; i < count; ++i)
    13cc:	02090663          	beqz	s2,13f8 <run_preact.constprop.0+0x324>
    13d0:	012406b3          	add	a3,s0,s2
    uint32_t errors = 0;
    13d4:	00000913          	li	s2,0
        errors += a[i] != b[i];
    13d8:	00040783          	lb	a5,0(s0)
    13dc:	00088703          	lb	a4,0(a7)
    for (uint32_t i = 0; i < count; ++i)
    13e0:	00140413          	addi	s0,s0,1
    13e4:	00188893          	addi	a7,a7,1
        errors += a[i] != b[i];
    13e8:	40e787b3          	sub	a5,a5,a4
    13ec:	00f037b3          	snez	a5,a5
    13f0:	00f90933          	add	s2,s2,a5
    for (uint32_t i = 0; i < count; ++i)
    13f4:	fed412e3          	bne	s0,a3,13d8 <run_preact.constprop.0+0x304>
    13f8:	07412a83          	lw	s5,116(sp)
    13fc:	06412c83          	lw	s9,100(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1400:	b0002673          	csrr	a2,mcycle
    verify_cycles += cycle() - t0;
    1404:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1408:	80c1a703          	lw	a4,-2036(gp) # 8000000c <metric_count>
    verify_cycles += cycle() - t0;
    140c:	41a787b3          	sub	a5,a5,s10
    1410:	00c787b3          	add	a5,a5,a2
    1414:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1418:	03f00793          	li	a5,63
    141c:	01812303          	lw	t1,24(sp)
    1420:	01c12883          	lw	a7,28(sp)
    1424:	02012503          	lw	a0,32(sp)
    1428:	02412383          	lw	t2,36(sp)
    142c:	02812283          	lw	t0,40(sp)
    1430:	02c12f83          	lw	t6,44(sp)
    1434:	03012f03          	lw	t5,48(sp)
    1438:	08e7e063          	bltu	a5,a4,14b8 <run_preact.constprop.0+0x3e4>
    m->kind = kind;
    143c:	800006b7          	lui	a3,0x80000
    1440:	01068693          	addi	a3,a3,16 # 80000010 <metrics>
    1444:	00671e13          	slli	t3,a4,0x6
    1448:	01c687b3          	add	a5,a3,t3
    144c:	00300413          	li	s0,3
    1450:	0087ae23          	sw	s0,28(a5)
    m->ch = ch;
    1454:	00200413          	li	s0,2
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    1458:	01130633          	add	a2,t1,a7
    m->ch = ch;
    145c:	0287a423          	sw	s0,40(a5)
    const uint32_t total = cycle() - t0;
    1460:	41be8eb3          	sub	t4,t4,s11
    m->stride = stride;
    1464:	00100413          	li	s0,1
    m->index = metric_count;
    1468:	02e7a023          	sw	a4,32(a5)
    m->len = len;
    146c:	0337a223          	sw	s3,36(a5)
    m->stride = stride;
    1470:	0287a623          	sw	s0,44(a5)
    m->total = total;
    1474:	03d7a823          	sw	t4,48(a5)
    m->hash = hash;
    1478:	0307ac23          	sw	a6,56(a5)
    m->errors = errors;
    147c:	0327ae23          	sw	s2,60(a5)
    m->p = chosen;
    1480:	0067a023          	sw	t1,0(a5)
    1484:	0117a223          	sw	a7,4(a5)
    1488:	00a7a423          	sw	a0,8(a5)
    148c:	0077a623          	sw	t2,12(a5)
    1490:	0057a823          	sw	t0,16(a5)
    1494:	01f7aa23          	sw	t6,20(a5)
    1498:	01e7ac23          	sw	t5,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    149c:	00a607b3          	add	a5,a2,a0
    m->other = total > accounted ? total - accounted : 0U;
    14a0:	00000613          	li	a2,0
    14a4:	05d7e463          	bltu	a5,t4,14ec <run_preact.constprop.0+0x418>
    14a8:	01c686b3          	add	a3,a3,t3
    ++metric_count;
    14ac:	00170713          	addi	a4,a4,1 # 7f0001 <__neorv32_ram_size+0x7e0001>
    m->other = total > accounted ? total - accounted : 0U;
    14b0:	02c6aa23          	sw	a2,52(a3)
    ++metric_count;
    14b4:	80e1a623          	sw	a4,-2036(gp) # 8000000c <metric_count>
}
    14b8:	08c12083          	lw	ra,140(sp)
    14bc:	08812403          	lw	s0,136(sp)
    14c0:	08412483          	lw	s1,132(sp)
    14c4:	08012903          	lw	s2,128(sp)
    14c8:	07c12983          	lw	s3,124(sp)
    14cc:	07812a03          	lw	s4,120(sp)
    14d0:	07012b03          	lw	s6,112(sp)
    14d4:	06c12b83          	lw	s7,108(sp)
    14d8:	06812c03          	lw	s8,104(sp)
    14dc:	06012d03          	lw	s10,96(sp)
    14e0:	05c12d83          	lw	s11,92(sp)
    14e4:	09010113          	addi	sp,sp,144
    14e8:	00008067          	ret
    m->other = total > accounted ? total - accounted : 0U;
    14ec:	40fe8633          	sub	a2,t4,a5
    14f0:	fb9ff06f          	j	14a8 <run_preact.constprop.0+0x3d4>
    uint32_t hash = UINT32_C(2166136261);
    14f4:	dc580813          	addi	a6,a6,-571
    for (uint32_t pos = 0; pos < len; ++pos) {
    14f8:	da0992e3          	bnez	s3,129c <run_preact.constprop.0+0x1c8>
    14fc:	f05ff06f          	j	1400 <run_preact.constprop.0+0x32c>
    uint32_t errors = 0;
    1500:	00000913          	li	s2,0
    1504:	efdff06f          	j	1400 <run_preact.constprop.0+0x32c>

00001508 <run_conv_layer.constprop.0>:
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_DENSE, flat_len, 3U, 1U, total, h, 0U, chosen);
}
#endif

static int run_conv_layer(
    1508:	f7010113          	addi	sp,sp,-144
    150c:	80001eb7          	lui	t4,0x80001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1510:	00196337          	lui	t1,0x196
    1514:	3c6efe37          	lui	t3,0x3c6ef
static int run_conv_layer(
    1518:	07312e23          	sw	s3,124(sp)
    151c:	07512a23          	sw	s5,116(sp)
    1520:	07612823          	sw	s6,112(sp)
    1524:	07712623          	sw	s7,108(sp)
    1528:	07812423          	sw	s8,104(sp)
    152c:	07912223          	sw	s9,100(sp)
    1530:	00060b13          	mv	s6,a2
    1534:	00068993          	mv	s3,a3
    1538:	00088c13          	mv	s8,a7
    153c:	08112623          	sw	ra,140(sp)
    1540:	08812423          	sw	s0,136(sp)
    1544:	08912223          	sw	s1,132(sp)
    1548:	09212023          	sw	s2,128(sp)
    154c:	07412c23          	sw	s4,120(sp)
    1550:	07a12023          	sw	s10,96(sp)
    1554:	05b12e23          	sw	s11,92(sp)
    1558:	00070a93          	mv	s5,a4
    155c:	00058c93          	mv	s9,a1
    1560:	00078b93          	mv	s7,a5
    volatile void *regs_ptr, uint32_t *rng, const act_tensor_t *in, act_tensor_t *out,
    uint32_t len_in, uint32_t c_in, uint32_t stride, int32_t clamp_min, uint32_t *conv_cyc) {
    fill_i8(w_buf.bytes, KERNEL * c_in * 2U, rng);
    1564:	00571613          	slli	a2,a4,0x5
    for (uint32_t i = 0; i < count; ++i)
    1568:	050e8893          	addi	a7,t4,80 # 80001050 <w_buf>
    156c:	00000693          	li	a3,0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1570:	60d30313          	addi	t1,t1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1574:	35fe0e13          	addi	t3,t3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1578:	00052783          	lw	a5,0(a0)
    for (uint32_t i = 0; i < count; ++i)
    157c:	00188893          	addi	a7,a7,1
    1580:	00168693          	addi	a3,a3,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1584:	026787b3          	mul	a5,a5,t1
    1588:	01c787b3          	add	a5,a5,t3
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    158c:	0187d713          	srli	a4,a5,0x18
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1590:	00f52023          	sw	a5,0(a0)
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1594:	f8070793          	addi	a5,a4,-128
        dst[i] = lcg_i8(state);
    1598:	fef88fa3          	sb	a5,-1(a7)
    for (uint32_t i = 0; i < count; ++i)
    159c:	fcc6eee3          	bltu	a3,a2,1578 <run_conv_layer.constprop.0+0x70>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    15a0:	00052783          	lw	a5,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    15a4:	800015b7          	lui	a1,0x80001
    15a8:	04458593          	addi	a1,a1,68 # 80001044 <q_bias>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    15ac:	026787b3          	mul	a5,a5,t1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    15b0:	400008b7          	lui	a7,0x40000
    15b4:	fff88f13          	addi	t5,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    15b8:	800016b7          	lui	a3,0x80001
    15bc:	03868693          	addi	a3,a3,56 # 80001038 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    15c0:	80001737          	lui	a4,0x80001
    15c4:	02c70713          	addi	a4,a4,44 # 8000102c <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    15c8:	01c787b3          	add	a5,a5,t3
    15cc:	02678fb3          	mul	t6,a5,t1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    15d0:	0147d793          	srli	a5,a5,0x14
    15d4:	80078793          	addi	a5,a5,-2048
    15d8:	00f5a023          	sw	a5,0(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    15dc:	01cf8fb3          	add	t6,t6,t3
    15e0:	026f87b3          	mul	a5,t6,t1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    15e4:	01efffb3          	and	t6,t6,t5
    15e8:	011fefb3          	or	t6,t6,a7
    15ec:	01f6a023          	sw	t6,0(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    15f0:	01c787b3          	add	a5,a5,t3
    15f4:	02678fb3          	mul	t6,a5,t1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    15f8:	0187d793          	srli	a5,a5,0x18
    15fc:	0077f793          	andi	a5,a5,7
    1600:	00578793          	addi	a5,a5,5
    1604:	00f72023          	sw	a5,0(a4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1608:	01cf87b3          	add	a5,t6,t3
    160c:	02678fb3          	mul	t6,a5,t1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1610:	0147d793          	srli	a5,a5,0x14
    1614:	80078793          	addi	a5,a5,-2048
    1618:	00f5a223          	sw	a5,4(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    161c:	01cf8fb3          	add	t6,t6,t3
    1620:	026f87b3          	mul	a5,t6,t1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1624:	01efffb3          	and	t6,t6,t5
    1628:	011fe8b3          	or	a7,t6,a7
    162c:	0116a223          	sw	a7,4(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1630:	01c787b3          	add	a5,a5,t3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1634:	0187d893          	srli	a7,a5,0x18
    1638:	0078f893          	andi	a7,a7,7
    163c:	00588893          	addi	a7,a7,5
    1640:	01172223          	sw	a7,4(a4)
    for (uint32_t c = 0; c < ch; ++c) {
    1644:	00f52023          	sw	a5,0(a0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1648:	b00027f3          	csrr	a5,mcycle
    prof = (profile_t){0};
    164c:	80001437          	lui	s0,0x80001
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    1650:	fffb8d93          	addi	s11,s7,-1
    prof = (profile_t){0};
    1654:	01040413          	addi	s0,s0,16 # 80001010 <prof>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    1658:	013d8db3          	add	s11,s11,s3
    165c:	037dda33          	divu	s4,s11,s7
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1660:	00f12623          	sw	a5,12(sp)
    prof = (profile_t){0};
    1664:	00042023          	sw	zero,0(s0)
    1668:	00042223          	sw	zero,4(s0)
    166c:	00042423          	sw	zero,8(s0)
    1670:	00042623          	sw	zero,12(s0)
    1674:	00042823          	sw	zero,16(s0)
    1678:	00042a23          	sw	zero,20(s0)
    167c:	00042c23          	sw	zero,24(s0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1680:	b0002d73          	csrr	s10,mcycle
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    1684:	fffa8793          	addi	a5,s5,-1
    PROF_WRITE(regs[REG_SHAPE], cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12));
    1688:	ffeb8513          	addi	a0,s7,-2
    168c:	00c99893          	slli	a7,s3,0xc
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    1690:	00f037b3          	snez	a5,a5
    PROF_WRITE(regs[REG_SHAPE], cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12));
    1694:	00153513          	seqz	a0,a0
    1698:	0117e7b3          	or	a5,a5,a7
    169c:	00651513          	slli	a0,a0,0x6
    16a0:	00001337          	lui	t1,0x1
    16a4:	00a7e7b3          	or	a5,a5,a0
    16a8:	f0830313          	addi	t1,t1,-248 # f08 <run_pool.constprop.0+0x1ec>
    16ac:	80000937          	lui	s2,0x80000
    16b0:	f00004b7          	lui	s1,0xf0000
    16b4:	0067e7b3          	or	a5,a5,t1
    16b8:	00092f03          	lw	t5,0(s2) # 80000000 <total_mmio_w>
    16bc:	00f4a623          	sw	a5,12(s1) # f000000c <__crt0_stack_top+0x6fff000c>
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    16c0:	0005a303          	lw	t1,0(a1)
    16c4:	f00007b7          	lui	a5,0xf0000
    PROF_WRITE(regs[REG_SHAPE], cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12));
    16c8:	01442503          	lw	a0,20(s0)
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    16cc:	4067a023          	sw	t1,1024(a5) # f0000400 <__crt0_stack_top+0x6fff0400>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    16d0:	0006a783          	lw	a5,0(a3)
    16d4:	f0000e37          	lui	t3,0xf0000
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    16d8:	004f0f13          	addi	t5,t5,4 # 40000004 <__neorv32_ram_size+0x3fff0004>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    16dc:	44fe2023          	sw	a5,1088(t3) # f0000440 <__crt0_stack_top+0x6fff0440>
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    16e0:	00072783          	lw	a5,0(a4)
    16e4:	01e92023          	sw	t5,0(s2)
    16e8:	f0000337          	lui	t1,0xf0000
    16ec:	40f007b3          	neg	a5,a5
    16f0:	48f32023          	sw	a5,1152(t1) # f0000480 <__crt0_stack_top+0x6fff0480>
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    16f4:	0045af03          	lw	t5,4(a1)
    16f8:	f00007b7          	lui	a5,0xf0000
    16fc:	00092583          	lw	a1,0(s2)
    1700:	41e7a223          	sw	t5,1028(a5) # f0000404 <__crt0_stack_top+0x6fff0404>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1704:	0046a783          	lw	a5,4(a3)
    1708:	f00006b7          	lui	a3,0xf0000
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    170c:	00358593          	addi	a1,a1,3
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1710:	44f6a223          	sw	a5,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1714:	00472783          	lw	a5,4(a4)
    1718:	00b92023          	sw	a1,0(s2)
    171c:	f0000f37          	lui	t5,0xf0000
    1720:	40f007b3          	neg	a5,a5
    1724:	48ff2223          	sw	a5,1156(t5) # f0000484 <__crt0_stack_top+0x6fff0484>
    PROF_WRITE(regs[REG_QGLOB], (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16));
    1728:	00092703          	lw	a4,0(s2)
    172c:	000105b7          	lui	a1,0x10
    1730:	00881793          	slli	a5,a6,0x8
    1734:	f0058593          	addi	a1,a1,-256 # ff00 <__crt0_copy_data_src_begin+0xc478>
    1738:	00170713          	addi	a4,a4,1
    173c:	00e92023          	sw	a4,0(s2)
    1740:	00b7f7b3          	and	a5,a5,a1
    1744:	007f0737          	lui	a4,0x7f0
    1748:	00e7e7b3          	or	a5,a5,a4
    174c:	4cf4a023          	sw	a5,1216(s1)
    1750:	00850713          	addi	a4,a0,8
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1754:	00265613          	srli	a2,a2,0x2
    1758:	050e8593          	addi	a1,t4,80
    175c:	f0001537          	lui	a0,0xf0001
    PROF_WRITE(regs[REG_QGLOB], (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16));
    1760:	00e42a23          	sw	a4,20(s0)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1764:	a5dfe0ef          	jal	1c0 <copy_words>
    __asm__ volatile ("fence" ::: "memory");
    1768:	0ff0000f          	fence
    PROF_WRITE(regs[REG_SPAD_IN], (uint32_t)(uintptr_t)in);
    176c:	00092703          	lw	a4,0(s2)
    1770:	01442783          	lw	a5,20(s0)
    1774:	0194a823          	sw	s9,16(s1)
    PROF_WRITE(regs[REG_SPAD_OUT], (uint32_t)(uintptr_t)out);
    1778:	00270713          	addi	a4,a4,2 # 7f0002 <__neorv32_ram_size+0x7e0002>
    177c:	00278793          	addi	a5,a5,2
    1780:	00e92023          	sw	a4,0(s2)
    1784:	00f42a23          	sw	a5,20(s0)
    1788:	000b0693          	mv	a3,s6
    178c:	0164aa23          	sw	s6,20(s1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1790:	b00027f3          	csrr	a5,mcycle
    prof.setup += cycle() - setup0;
    1794:	00042703          	lw	a4,0(s0)
    1798:	005b9c93          	slli	s9,s7,0x5
    179c:	417c83b3          	sub	t2,s9,s7
    17a0:	00e787b3          	add	a5,a5,a4
    17a4:	41a787b3          	sub	a5,a5,s10
    17a8:	000018b7          	lui	a7,0x1
    17ac:	00f42023          	sw	a5,0(s0)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    17b0:	00938393          	addi	t2,t2,9
    uint32_t pushed_steps = 0;
    17b4:	00000713          	li	a4,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    17b8:	00000293          	li	t0,0
    17bc:	800007b7          	lui	a5,0x80000
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    17c0:	02000d13          	li	s10,32
        PROF_WRITE(regs[REG_START], start);
    17c4:	f0000fb7          	lui	t6,0xf0000
    17c8:	80088893          	addi	a7,a7,-2048 # 800 <conv1d_sw.constprop.0+0x4d8>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    17cc:	117dee63          	bltu	s11,s7,18e8 <run_conv_layer.constprop.0+0x3e0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    17d0:	b0002573          	csrr	a0,mcycle
        if (need_end > len_in) need_end = len_in;
    17d4:	00098613          	mv	a2,s3
    17d8:	0133f463          	bgeu	t2,s3,17e0 <run_conv_layer.constprop.0+0x2d8>
    17dc:	00038613          	mv	a2,t2
        if (pushed_steps < need_end) {
    17e0:	00000813          	li	a6,0
    17e4:	02c77463          	bgeu	a4,a2,180c <run_conv_layer.constprop.0+0x304>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    17e8:	02ca8633          	mul	a2,s5,a2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    17ec:	02ea85b3          	mul	a1,s5,a4
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    17f0:	00360613          	addi	a2,a2,3
            pushed_steps = (need_words << 2) / c_in;
    17f4:	ffc67813          	andi	a6,a2,-4
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    17f8:	00265613          	srli	a2,a2,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    17fc:	0025d593          	srli	a1,a1,0x2
            const uint32_t nw = need_words - start_word;
    1800:	40b60633          	sub	a2,a2,a1
            pushed_steps = (need_words << 2) / c_in;
    1804:	03585733          	divu	a4,a6,s5
        start |= (input_words << 20) | (valid << 26);
    1808:	01461813          	slli	a6,a2,0x14
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    180c:	b00025f3          	csrr	a1,mcycle
        prof.move_in += cycle() - input0;
    1810:	00442603          	lw	a2,4(s0)
    1814:	40a60633          	sub	a2,a2,a0
    1818:	00b60633          	add	a2,a2,a1
    181c:	00c42223          	sw	a2,4(s0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1820:	b0002673          	csrr	a2,mcycle
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    1824:	405a05b3          	sub	a1,s4,t0
    1828:	00bd7463          	bgeu	s10,a1,1830 <run_conv_layer.constprop.0+0x328>
    182c:	02000593          	li	a1,32
        PROF_WRITE(regs[REG_START], start);
    1830:	00092303          	lw	t1,0(s2)
        start |= (input_words << 20) | (valid << 26);
    1834:	00829513          	slli	a0,t0,0x8
    1838:	01056533          	or	a0,a0,a6
    183c:	01a59593          	slli	a1,a1,0x1a
    1840:	00a5e5b3          	or	a1,a1,a0
        PROF_WRITE(regs[REG_START], start);
    1844:	00130513          	addi	a0,t1,1
        start |= (input_words << 20) | (valid << 26);
    1848:	0075e593          	ori	a1,a1,7
        PROF_WRITE(regs[REG_START], start);
    184c:	00a92023          	sw	a0,0(s2)
    1850:	00bfa023          	sw	a1,0(t6) # f0000000 <__crt0_stack_top+0x6fff0000>
    1854:	01442803          	lw	a6,20(s0)
    1858:	0047a303          	lw	t1,4(a5) # 80000004 <total_mmio_r>
            ++prof.polls;
    185c:	01842e03          	lw	t3,24(s0)
        PROF_WRITE(regs[REG_START], start);
    1860:	00180813          	addi	a6,a6,1
            ++prof.polls;
    1864:	00030593          	mv	a1,t1
            status = PROF_READ(regs[REG_STATUS]);
    1868:	01042503          	lw	a0,16(s0)
        PROF_WRITE(regs[REG_START], start);
    186c:	01042a23          	sw	a6,20(s0)
        uint32_t polls = 0, status = 0;
    1870:	01130333          	add	t1,t1,a7
    1874:	40be0e33          	sub	t3,t3,a1
    1878:	0080006f          	j	1880 <run_conv_layer.constprop.0+0x378>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    187c:	1e658263          	beq	a1,t1,1a60 <run_conv_layer.constprop.0+0x558>
            status = PROF_READ(regs[REG_STATUS]);
    1880:	004fa803          	lw	a6,4(t6)
            ++prof.polls;
    1884:	00058f13          	mv	t5,a1
            status = PROF_READ(regs[REG_STATUS]);
    1888:	00158593          	addi	a1,a1,1
    188c:	00050e93          	mv	t4,a0
            ++prof.polls;
    1890:	00be0db3          	add	s11,t3,a1
            status = PROF_READ(regs[REG_STATUS]);
    1894:	00150513          	addi	a0,a0,1 # f0001001 <__crt0_stack_top+0x6fff1001>
    1898:	00a42823          	sw	a0,16(s0)
            ++prof.polls;
    189c:	01b42c23          	sw	s11,24(s0)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    18a0:	00187813          	andi	a6,a6,1
    18a4:	fc080ce3          	beqz	a6,187c <run_conv_layer.constprop.0+0x374>
        prof.core += PROF_READ(regs[REG_CYCLES]);
    18a8:	002f0f13          	addi	t5,t5,2
    18ac:	01e7a223          	sw	t5,4(a5)
    18b0:	008fa503          	lw	a0,8(t6)
    18b4:	00c42583          	lw	a1,12(s0)
    18b8:	002e8e93          	addi	t4,t4,2
    18bc:	01d42823          	sw	t4,16(s0)
    18c0:	00a585b3          	add	a1,a1,a0
    18c4:	00b42623          	sw	a1,12(s0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    18c8:	b0002573          	csrr	a0,mcycle
        prof.move_out_wait += cycle() - wait0;
    18cc:	00842583          	lw	a1,8(s0)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    18d0:	02028293          	addi	t0,t0,32 # 3b000020 <__neorv32_ram_size+0x3aff0020>
    18d4:	019383b3          	add	t2,t2,s9
        prof.move_out_wait += cycle() - wait0;
    18d8:	40c58633          	sub	a2,a1,a2
    18dc:	00a60633          	add	a2,a2,a0
    18e0:	00c42423          	sw	a2,8(s0)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    18e4:	ef42e6e3          	bltu	t0,s4,17d0 <run_conv_layer.constprop.0+0x2c8>
    __asm__ volatile ("fence" ::: "memory");
    18e8:	0ff0000f          	fence
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    18ec:	b00025f3          	csrr	a1,mcycle
    conv1d_sw(in->bytes, w_buf.bytes, out->bytes, len_in, c_in, 2U, stride, clamp_min);
#else
    if (conv1d_hw((volatile uint32_t *)regs_ptr, in, out, len_in, c_in, 2U, stride, clamp_min))
        return 1;
#endif
    const uint32_t total = cycle() - t0;
    18f0:	00c12e83          	lw	t4,12(sp)
    *conv_cyc += total;
    18f4:	000c2783          	lw	a5,0(s8)
#ifndef AFIB_HOST_CHECK
    const profile_t chosen = prof;
    18f8:	00042e03          	lw	t3,0(s0)
    18fc:	00442303          	lw	t1,4(s0)
    1900:	00842883          	lw	a7,8(s0)
    1904:	00c42803          	lw	a6,12(s0)
    1908:	01042503          	lw	a0,16(s0)
    190c:	01442603          	lw	a2,20(s0)
    1910:	01842703          	lw	a4,24(s0)
    const uint32_t total = cycle() - t0;
    1914:	41d585b3          	sub	a1,a1,t4
    *conv_cyc += total;
    1918:	00b787b3          	add	a5,a5,a1
    191c:	00fc2023          	sw	a5,0(s8)
    const profile_t chosen = prof;
    1920:	01c12c23          	sw	t3,24(sp)
    1924:	00612e23          	sw	t1,28(sp)
    1928:	03112023          	sw	a7,32(sp)
    192c:	03012223          	sw	a6,36(sp)
    1930:	02a12423          	sw	a0,40(sp)
    1934:	02c12623          	sw	a2,44(sp)
    1938:	02e12823          	sw	a4,48(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    193c:	b00028f3          	csrr	a7,mcycle
    uint32_t hash = UINT32_C(2166136261);
    1940:	811ca737          	lui	a4,0x811ca
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t h = fnv1a(out->bytes, len_out * 2U);
    1944:	001a1a13          	slli	s4,s4,0x1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1948:	01000637          	lui	a2,0x1000
    194c:	014b0b33          	add	s6,s6,s4
    uint32_t hash = UINT32_C(2166136261);
    1950:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1954:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    for (uint32_t i = 0; i < count; ++i)
    1958:	000a0c63          	beqz	s4,1970 <run_conv_layer.constprop.0+0x468>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    195c:	0006c783          	lbu	a5,0(a3)
    for (uint32_t i = 0; i < count; ++i)
    1960:	00168693          	addi	a3,a3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1964:	00e7c7b3          	xor	a5,a5,a4
    1968:	02c78733          	mul	a4,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    196c:	ff6698e3          	bne	a3,s6,195c <run_conv_layer.constprop.0+0x454>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1970:	b0002573          	csrr	a0,mcycle
    verify_cycles += cycle() - t0;
    1974:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1978:	80c1a683          	lw	a3,-2036(gp) # 8000000c <metric_count>
    verify_cycles += cycle() - t0;
    197c:	411787b3          	sub	a5,a5,a7
    1980:	00a787b3          	add	a5,a5,a0
    1984:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1988:	03f00793          	li	a5,63
    198c:	01812e03          	lw	t3,24(sp)
    1990:	01c12303          	lw	t1,28(sp)
    1994:	02012883          	lw	a7,32(sp)
    1998:	02412383          	lw	t2,36(sp)
    199c:	02812283          	lw	t0,40(sp)
    19a0:	02c12f83          	lw	t6,44(sp)
    19a4:	03012f03          	lw	t5,48(sp)
    19a8:	06d7ec63          	bltu	a5,a3,1a20 <run_conv_layer.constprop.0+0x518>
    m->kind = kind;
    19ac:	80000637          	lui	a2,0x80000
    19b0:	01060613          	addi	a2,a2,16 # 80000010 <metrics>
    19b4:	00669e93          	slli	t4,a3,0x6
    19b8:	01d607b3          	add	a5,a2,t4
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    19bc:	01c30533          	add	a0,t1,t3
    m->ch = ch;
    19c0:	00200413          	li	s0,2
    m->hash = hash;
    19c4:	02e7ac23          	sw	a4,56(a5)
    m->kind = kind;
    19c8:	0007ae23          	sw	zero,28(a5)
    m->index = metric_count;
    19cc:	02d7a023          	sw	a3,32(a5)
    m->len = len;
    19d0:	0337a223          	sw	s3,36(a5)
    m->ch = ch;
    19d4:	0287a423          	sw	s0,40(a5)
    m->stride = stride;
    19d8:	0377a623          	sw	s7,44(a5)
    m->total = total;
    19dc:	02b7a823          	sw	a1,48(a5)
    m->errors = errors;
    19e0:	0207ae23          	sw	zero,60(a5)
    m->p = chosen;
    19e4:	01c7a023          	sw	t3,0(a5)
    19e8:	0067a223          	sw	t1,4(a5)
    19ec:	0117a423          	sw	a7,8(a5)
    19f0:	0077a623          	sw	t2,12(a5)
    19f4:	0057a823          	sw	t0,16(a5)
    19f8:	01f7aa23          	sw	t6,20(a5)
    19fc:	01e7ac23          	sw	t5,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    1a00:	011507b3          	add	a5,a0,a7
    m->other = total > accounted ? total - accounted : 0U;
    1a04:	00000713          	li	a4,0
    1a08:	00b7f463          	bgeu	a5,a1,1a10 <run_conv_layer.constprop.0+0x508>
    1a0c:	40f58733          	sub	a4,a1,a5
    1a10:	01d60633          	add	a2,a2,t4
    ++metric_count;
    1a14:	00168693          	addi	a3,a3,1
    m->other = total > accounted ? total - accounted : 0U;
    1a18:	02e62a23          	sw	a4,52(a2)
    ++metric_count;
    1a1c:	80d1a623          	sw	a3,-2036(gp) # 8000000c <metric_count>
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_CONV, len_in, 2U, stride, total, h, 0U, chosen);
#endif
    return 0;
    1a20:	00000513          	li	a0,0
}
    1a24:	08c12083          	lw	ra,140(sp)
    1a28:	08812403          	lw	s0,136(sp)
    1a2c:	08412483          	lw	s1,132(sp)
    1a30:	08012903          	lw	s2,128(sp)
    1a34:	07c12983          	lw	s3,124(sp)
    1a38:	07812a03          	lw	s4,120(sp)
    1a3c:	07412a83          	lw	s5,116(sp)
    1a40:	07012b03          	lw	s6,112(sp)
    1a44:	06c12b83          	lw	s7,108(sp)
    1a48:	06812c03          	lw	s8,104(sp)
    1a4c:	06412c83          	lw	s9,100(sp)
    1a50:	06012d03          	lw	s10,96(sp)
    1a54:	05c12d83          	lw	s11,92(sp)
    1a58:	09010113          	addi	sp,sp,144
    1a5c:	00008067          	ret
    1a60:	00b7a223          	sw	a1,4(a5)
        return 1;
    1a64:	00100513          	li	a0,1
    1a68:	fbdff06f          	j	1a24 <run_conv_layer.constprop.0+0x51c>

00001a6c <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
    1a6c:	f2010113          	addi	sp,sp,-224
    1a70:	0c112e23          	sw	ra,220(sp)
    1a74:	0d312623          	sw	s3,204(sp)
    1a78:	0d512223          	sw	s5,196(sp)
    1a7c:	0b912a23          	sw	s9,180(sp)
    1a80:	0bb12623          	sw	s11,172(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    1a84:	318010ef          	jal	2d9c <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
    1a88:	000055b7          	lui	a1,0x5
    1a8c:	00000613          	li	a2,0
    1a90:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x1078>
    1a94:	fff50537          	lui	a0,0xfff50
    1a98:	3b8010ef          	jal	2e50 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1a9c:	00100793          	li	a5,1
    1aa0:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
    1aa4:	800059b7          	lui	s3,0x80005
    1aa8:	00001637          	lui	a2,0x1
    1aac:	c6498d93          	addi	s11,s3,-924 # 80004c64 <buf0>
    1ab0:	80160613          	addi	a2,a2,-2047 # 801 <conv1d_sw.constprop.0+0x4d9>
    1ab4:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ab8:	00196537          	lui	a0,0x196
    1abc:	3c6ef5b7          	lui	a1,0x3c6ef
    1ac0:	00cd8633          	add	a2,s11,a2
    1ac4:	c6498a93          	addi	s5,s3,-924
    1ac8:	c6498713          	addi	a4,s3,-924
    1acc:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
    1ad0:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1ad4:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1ad8:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
    1adc:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ae0:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1ae4:	0187d693          	srli	a3,a5,0x18
    1ae8:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1aec:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1af0:	fee614e3          	bne	a2,a4,1ad8 <main+0x6c>
    1af4:	04f12e23          	sw	a5,92(sp)
    fill_i8(buf0.bytes, 2049U, &rng);
#endif

    act_tensor_t *p_main = &buf0;
    act_tensor_t *p_next = &buf1;
    uint32_t conv_cyc = 0, hw_red1 = 0, stage_xor = 0;
    1af8:	06012023          	sw	zero,96(sp)
    1afc:	06012223          	sw	zero,100(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1b00:	b00027f3          	csrr	a5,mcycle
        input_load_cycles = cycle() - t_start;
        neorv32_gpio_port_set(1U);
    }
#endif
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
    1b04:	80004cb7          	lui	s9,0x80004
    1b08:	000016b7          	lui	a3,0x1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1b0c:	02f12e23          	sw	a5,60(sp)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
    1b10:	06410893          	addi	a7,sp,100
    1b14:	00000813          	li	a6,0
    1b18:	00100793          	li	a5,1
    1b1c:	00100713          	li	a4,1
    1b20:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x4d9>
    1b24:	c60c8613          	addi	a2,s9,-928 # 80003c60 <buf1>
    1b28:	c6498593          	addi	a1,s3,-924
    1b2c:	05c10513          	addi	a0,sp,92
    1b30:	9d9ff0ef          	jal	1508 <run_conv_layer.constprop.0>
    1b34:	34051c63          	bnez	a0,1e8c <main+0x420>
        LOG("AFIB_E2E_ERROR,RED1\n");
        return 1;
    }
    conv_cyc += hw_red1;
    1b38:	06012783          	lw	a5,96(sp)
    1b3c:	06412703          	lw	a4,100(sp)
    1b40:	0c812c23          	sw	s0,216(sp)
    1b44:	0c912a23          	sw	s1,212(sp)
    1b48:	00e787b3          	add	a5,a5,a4
    1b4c:	0d212823          	sw	s2,208(sp)
    1b50:	0d412423          	sw	s4,200(sp)
    1b54:	0d612023          	sw	s6,192(sp)
    1b58:	0b712e23          	sw	s7,188(sp)
    1b5c:	0b812c23          	sw	s8,184(sp)
    1b60:	0ba12823          	sw	s10,176(sp)
    1b64:	06f12023          	sw	a5,96(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1b68:	b0002473          	csrr	s0,mcycle
#ifndef AFIB_DDR2_CNN1
    // Inline Red 1 C parity check using exact same weights/qparams still in w_buf/q_*
    const uint32_t tc0 = cycle();
    conv1d_sw(p_main->bytes, w_buf.bytes, buf_skip.bytes, 2049U, 1U, 2U, 1U, 0);
    1b6c:	fbcfe0ef          	jal	328 <conv1d_sw.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1b70:	b0002c73          	csrr	s8,mcycle
    sw_red1 = cycle() - tc0;
    verify_cycles += sw_red1;
    1b74:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    sw_red1 = cycle() - tc0;
    1b78:	408c0733          	sub	a4,s8,s0
    1b7c:	04e12023          	sw	a4,64(sp)
    verify_cycles += sw_red1;
    1b80:	00e787b3          	add	a5,a5,a4
    1b84:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1b88:	b0002673          	csrr	a2,mcycle
    for (uint32_t i = 0; i < count; ++i)
    1b8c:	00001737          	lui	a4,0x1
    1b90:	c60c8a13          	addi	s4,s9,-928
    1b94:	00270713          	addi	a4,a4,2 # 1002 <run_pool.constprop.0+0x2e6>
    uint32_t hash = UINT32_C(2166136261);
    1b98:	811ca937          	lui	s2,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1b9c:	010006b7          	lui	a3,0x1000
    1ba0:	c60c8793          	addi	a5,s9,-928
    1ba4:	00ea0733          	add	a4,s4,a4
    uint32_t hash = UINT32_C(2166136261);
    1ba8:	dc590913          	addi	s2,s2,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1bac:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1bb0:	0007c403          	lbu	s0,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    1bb4:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1bb8:	01244433          	xor	s0,s0,s2
    1bbc:	02d40933          	mul	s2,s0,a3
    for (uint32_t i = 0; i < count; ++i)
    1bc0:	fef718e3          	bne	a4,a5,1bb0 <main+0x144>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1bc4:	b0002773          	csrr	a4,mcycle
    verify_cycles += cycle() - t0;
    1bc8:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    1bcc:	40c787b3          	sub	a5,a5,a2
    1bd0:	00e787b3          	add	a5,a5,a4
    1bd4:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1bd8:	b00025f3          	csrr	a1,mcycle
    for (uint32_t i = 0; i < count; ++i)
    1bdc:	80003bb7          	lui	s7,0x80003
    1be0:	00001737          	lui	a4,0x1
    1be4:	c5cb8793          	addi	a5,s7,-932 # 80002c5c <buf_skip>
    1be8:	00270713          	addi	a4,a4,2 # 1002 <run_pool.constprop.0+0x2e6>
    uint32_t hash = UINT32_C(2166136261);
    1bec:	811cab37          	lui	s6,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1bf0:	010006b7          	lui	a3,0x1000
    1bf4:	00e78733          	add	a4,a5,a4
    uint32_t hash = UINT32_C(2166136261);
    1bf8:	dc5b0b13          	addi	s6,s6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1bfc:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1c00:	0007c483          	lbu	s1,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    1c04:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1c08:	0164c4b3          	xor	s1,s1,s6
    1c0c:	02d48b33          	mul	s6,s1,a3
    for (uint32_t i = 0; i < count; ++i)
    1c10:	fef718e3          	bne	a4,a5,1c00 <main+0x194>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1c14:	b00026f3          	csrr	a3,mcycle
    verify_cycles += cycle() - t0;
    1c18:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    stage_xor ^= h_red1_hw;
    p_main = &buf1; p_next = &buf0;

#ifndef AFIB_HOST_CHECK
    // Red 2: (2049 -> 1025, 2->2)
    run_pool(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    1c1c:	00001637          	lui	a2,0x1
    1c20:	04300713          	li	a4,67
    verify_cycles += cycle() - t0;
    1c24:	40b787b3          	sub	a5,a5,a1
    1c28:	00d787b3          	add	a5,a5,a3
    run_pool(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    1c2c:	80160613          	addi	a2,a2,-2047 # 801 <conv1d_sw.constprop.0+0x4d9>
    1c30:	00200693          	li	a3,2
    1c34:	c5cb8593          	addi	a1,s7,-932
    1c38:	c60c8513          	addi	a0,s9,-928
    verify_cycles += cycle() - t0;
    1c3c:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    run_pool(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    1c40:	8dcff0ef          	jal	d1c <run_pool.constprop.0>
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    1c44:	000016b7          	lui	a3,0x1
    1c48:	06010893          	addi	a7,sp,96
    1c4c:	00000813          	li	a6,0
    1c50:	00100793          	li	a5,1
    1c54:	00200713          	li	a4,2
    1c58:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x4d9>
    1c5c:	c6498613          	addi	a2,s3,-924
    1c60:	c60c8593          	addi	a1,s9,-928
    1c64:	05c10513          	addi	a0,sp,92
    1c68:	8a1ff0ef          	jal	1508 <run_conv_layer.constprop.0>
    1c6c:	04050263          	beqz	a0,1cb0 <main+0x244>
    1c70:	0d812403          	lw	s0,216(sp)
    1c74:	0d412483          	lw	s1,212(sp)
    1c78:	0d012903          	lw	s2,208(sp)
    1c7c:	0c812a03          	lw	s4,200(sp)
    1c80:	0c012b03          	lw	s6,192(sp)
    1c84:	0bc12b83          	lw	s7,188(sp)
    1c88:	0b812c03          	lw	s8,184(sp)
    1c8c:	0b012d03          	lw	s10,176(sp)
        return 1;
    1c90:	00100513          	li	a0,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
    1c94:	0dc12083          	lw	ra,220(sp)
    1c98:	0cc12983          	lw	s3,204(sp)
    1c9c:	0c412a83          	lw	s5,196(sp)
    1ca0:	0b412c83          	lw	s9,180(sp)
    1ca4:	0ac12d83          	lw	s11,172(sp)
    1ca8:	0e010113          	addi	sp,sp,224
    1cac:	00008067          	ret
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    1cb0:	000016b7          	lui	a3,0x1
    1cb4:	06010893          	addi	a7,sp,96
    1cb8:	f8000813          	li	a6,-128
    1cbc:	00200793          	li	a5,2
    1cc0:	00200713          	li	a4,2
    1cc4:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x4d9>
    1cc8:	c60c8613          	addi	a2,s9,-928
    1ccc:	c6498593          	addi	a1,s3,-924
    1cd0:	05c10513          	addi	a0,sp,92
    1cd4:	835ff0ef          	jal	1508 <run_conv_layer.constprop.0>
    1cd8:	f8051ce3          	bnez	a0,1c70 <main+0x204>
    run_residual(regs, p_main, &buf_skip, p_next, 1025U, 2U);
    1cdc:	40100613          	li	a2,1025
    1ce0:	c6498593          	addi	a1,s3,-924
    1ce4:	c60c8513          	addi	a0,s9,-928
    1ce8:	d39fe0ef          	jal	a20 <run_residual.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1cec:	b0002673          	csrr	a2,mcycle
    for (uint32_t i = 0; i < count; ++i)
    1cf0:	00001737          	lui	a4,0x1
    1cf4:	80270713          	addi	a4,a4,-2046 # 802 <conv1d_sw.constprop.0+0x4da>
    uint32_t hash = UINT32_C(2166136261);
    1cf8:	811ca9b7          	lui	s3,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1cfc:	010006b7          	lui	a3,0x1000
    1d00:	00ed8733          	add	a4,s11,a4
    uint32_t hash = UINT32_C(2166136261);
    1d04:	dc598993          	addi	s3,s3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1d08:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1d0c:	000dc783          	lbu	a5,0(s11)
    for (uint32_t i = 0; i < count; ++i)
    1d10:	001d8d93          	addi	s11,s11,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1d14:	0137c9b3          	xor	s3,a5,s3
    1d18:	02d989b3          	mul	s3,s3,a3
    for (uint32_t i = 0; i < count; ++i)
    1d1c:	ffb718e3          	bne	a4,s11,1d0c <main+0x2a0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1d20:	b0002773          	csrr	a4,mcycle
    verify_cycles += cycle() - t0;
    1d24:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    uint32_t hash = UINT32_C(2166136261);
    1d28:	811ca5b7          	lui	a1,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1d2c:	01000db7          	lui	s11,0x1000
    verify_cycles += cycle() - t0;
    1d30:	40c787b3          	sub	a5,a5,a2
    1d34:	00e787b3          	add	a5,a5,a4
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    1d38:	00200c13          	li	s8,2
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1d3c:	193d8d93          	addi	s11,s11,403 # 1000193 <__neorv32_ram_size+0xff0193>
    verify_cycles += cycle() - t0;
    1d40:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    uint32_t hash = UINT32_C(2166136261);
    1d44:	dc558593          	addi	a1,a1,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    stage_xor ^= hash_outside(p_main->bytes, 1025U * 2U);
    1d48:	013947b3          	xor	a5,s2,s3
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    1d4c:	04812423          	sw	s0,72(sp)
    1d50:	05212623          	sw	s2,76(sp)
    1d54:	000c0413          	mv	s0,s8
    1d58:	000d8913          	mv	s2,s11
    stage_xor ^= hash_outside(p_main->bytes, 1025U * 2U);
    1d5c:	00000c93          	li	s9,0
    1d60:	40100993          	li	s3,1025
    1d64:	04912223          	sw	s1,68(sp)
    1d68:	00078c13          	mv	s8,a5
    1d6c:	00058d93          	mv	s11,a1
        run_pool(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
    1d70:	04300713          	li	a4,67
    1d74:	00040693          	mv	a3,s0
    1d78:	00098613          	mv	a2,s3
    1d7c:	c5cb8593          	addi	a1,s7,-932
    1d80:	000a8513          	mv	a0,s5
    1d84:	f99fe0ef          	jal	d1c <run_pool.constprop.0>
        fill_qparams(2U, &rng);
    1d88:	05c10513          	addi	a0,sp,92
    1d8c:	bd9fe0ef          	jal	964 <fill_qparams.constprop.0>
        run_preact(regs, p_main, p_next, cur_len, 2U);
    1d90:	00098613          	mv	a2,s3
    1d94:	000a0593          	mv	a1,s4
    1d98:	000a8513          	mv	a0,s5
    1d9c:	b38ff0ef          	jal	10d4 <run_preact.constprop.0>
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
    1da0:	fff98493          	addi	s1,s3,-1
    1da4:	008484b3          	add	s1,s1,s0
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
    1da8:	06010893          	addi	a7,sp,96
    1dac:	00000813          	li	a6,0
    1db0:	00100793          	li	a5,1
    1db4:	00200713          	li	a4,2
    1db8:	00098693          	mv	a3,s3
    1dbc:	000a8613          	mv	a2,s5
    1dc0:	000a0593          	mv	a1,s4
    1dc4:	05c10513          	addi	a0,sp,92
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
    1dc8:	0284d4b3          	divu	s1,s1,s0
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
    1dcc:	f3cff0ef          	jal	1508 <run_conv_layer.constprop.0>
    1dd0:	ea0510e3          	bnez	a0,1c70 <main+0x204>
        if (run_conv_layer(regs, &rng, p_main, p_next, cur_len, 2U, 1U, -128, &conv_cyc)) return 1;
    1dd4:	06010893          	addi	a7,sp,96
    1dd8:	f8000813          	li	a6,-128
    1ddc:	00100793          	li	a5,1
    1de0:	00200713          	li	a4,2
    1de4:	00098693          	mv	a3,s3
    1de8:	000a0613          	mv	a2,s4
    1dec:	000a8593          	mv	a1,s5
    1df0:	05c10513          	addi	a0,sp,92
    1df4:	f14ff0ef          	jal	1508 <run_conv_layer.constprop.0>
    1df8:	e6051ce3          	bnez	a0,1c70 <main+0x204>
        run_pool(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
    1dfc:	04400713          	li	a4,68
    1e00:	00040693          	mv	a3,s0
    1e04:	00098613          	mv	a2,s3
    1e08:	000a8593          	mv	a1,s5
    1e0c:	000a0513          	mv	a0,s4
    1e10:	f0dfe0ef          	jal	d1c <run_pool.constprop.0>
        run_residual(regs, p_main, &buf_skip, p_next, next_len, 2U);
    1e14:	00048613          	mv	a2,s1
    1e18:	000a0593          	mv	a1,s4
    1e1c:	000a8513          	mv	a0,s5
    1e20:	c01fe0ef          	jal	a20 <run_residual.constprop.0>
        stage_xor ^= hash_outside(p_main->bytes, cur_len * 2U);
    1e24:	00149613          	slli	a2,s1,0x1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1e28:	b00025f3          	csrr	a1,mcycle
    uint32_t hash = UINT32_C(2166136261);
    1e2c:	000d8793          	mv	a5,s11
    for (uint32_t i = 0; i < count; ++i)
    1e30:	02060063          	beqz	a2,1e50 <main+0x3e4>
    1e34:	000a0713          	mv	a4,s4
    1e38:	01460633          	add	a2,a2,s4
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1e3c:	00074683          	lbu	a3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    1e40:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1e44:	00f6c7b3          	xor	a5,a3,a5
    1e48:	032787b3          	mul	a5,a5,s2
    for (uint32_t i = 0; i < count; ++i)
    1e4c:	fee618e3          	bne	a2,a4,1e3c <main+0x3d0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1e50:	b00026f3          	csrr	a3,mcycle
    verify_cycles += cycle() - t0;
    1e54:	8081a703          	lw	a4,-2040(gp) # 80000008 <verify_cycles>
        stage_xor ^= hash_outside(p_main->bytes, cur_len * 2U);
    1e58:	00fc4c33          	xor	s8,s8,a5
    for (uint32_t b = 0; b < 8U; ++b) {
    1e5c:	001c8c93          	addi	s9,s9,1
    verify_cycles += cycle() - t0;
    1e60:	40b707b3          	sub	a5,a4,a1
    1e64:	00d787b3          	add	a5,a5,a3
    1e68:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    for (uint32_t b = 0; b < 8U; ++b) {
    1e6c:	00800793          	li	a5,8
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    1e70:	00100413          	li	s0,1
    for (uint32_t b = 0; b < 8U; ++b) {
    1e74:	02fc8663          	beq	s9,a5,1ea0 <main+0x434>
    1e78:	000a8793          	mv	a5,s5
    1e7c:	00048993          	mv	s3,s1
    1e80:	000a0a93          	mv	s5,s4
    1e84:	00078a13          	mv	s4,a5
    1e88:	ee9ff06f          	j	1d70 <main+0x304>
        LOG("AFIB_E2E_ERROR,RED1\n");
    1e8c:	000035b7          	lui	a1,0x3
    1e90:	46858593          	addi	a1,a1,1128 # 3468 <__fini_array_end>
    1e94:	fff50537          	lui	a0,0xfff50
    1e98:	42c010ef          	jal	32c4 <neorv32_uart_printf>
        return 1;
    1e9c:	df5ff06f          	j	1c90 <main+0x224>
    fill_qparams(2U, &rng);
    1ea0:	05c10513          	addi	a0,sp,92
    1ea4:	04412483          	lw	s1,68(sp)
    1ea8:	04812403          	lw	s0,72(sp)
    1eac:	04c12903          	lw	s2,76(sp)
    1eb0:	ab5fe0ef          	jal	964 <fill_qparams.constprop.0>
    run_preact(regs, p_main, p_next, 513U, 2U);
    1eb4:	20100613          	li	a2,513
    1eb8:	000a8593          	mv	a1,s5
    1ebc:	000a0513          	mv	a0,s4
    1ec0:	a14ff0ef          	jal	10d4 <run_preact.constprop.0>
    for (uint32_t i = 0; i < count; ++i)
    1ec4:	80001737          	lui	a4,0x80001
    1ec8:	00001637          	lui	a2,0x1
    1ecc:	05c12783          	lw	a5,92(sp)
    1ed0:	05070b93          	addi	s7,a4,80 # 80001050 <w_buf>
    1ed4:	c0660613          	addi	a2,a2,-1018 # c06 <run_residual.constprop.0+0x1e6>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ed8:	00196537          	lui	a0,0x196
    1edc:	3c6ef5b7          	lui	a1,0x3c6ef
    1ee0:	00cb8633          	add	a2,s7,a2
    run_preact(regs, p_main, p_next, 513U, 2U);
    1ee4:	05070713          	addi	a4,a4,80
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ee8:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1eec:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1ef0:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
    1ef4:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ef8:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1efc:	0187d693          	srli	a3,a5,0x18
    1f00:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1f04:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1f08:	fee614e3          	bne	a2,a4,1ef0 <main+0x484>
    1f0c:	80001537          	lui	a0,0x80001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f10:	001968b7          	lui	a7,0x196
    1f14:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1f18:	40000e37          	lui	t3,0x40000
    1f1c:	80001837          	lui	a6,0x80001
    1f20:	800015b7          	lui	a1,0x80001
    1f24:	03850d93          	addi	s11,a0,56 # 80001038 <q_mult>
    1f28:	00000693          	li	a3,0
    1f2c:	04480813          	addi	a6,a6,68 # 80001044 <q_bias>
    1f30:	02c58c93          	addi	s9,a1,44 # 8000102c <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f34:	60d88893          	addi	a7,a7,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1f38:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1f3c:	fffe0e93          	addi	t4,t3,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    for (uint32_t c = 0; c < ch; ++c) {
    1f40:	00c00513          	li	a0,12
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f44:	031787b3          	mul	a5,a5,a7
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1f48:	01068f33          	add	t5,a3,a6
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1f4c:	01b68333          	add	t1,a3,s11
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1f50:	019685b3          	add	a1,a3,s9
    for (uint32_t c = 0; c < ch; ++c) {
    1f54:	00468693          	addi	a3,a3,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f58:	00c787b3          	add	a5,a5,a2
    1f5c:	03178733          	mul	a4,a5,a7
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1f60:	0147d793          	srli	a5,a5,0x14
    1f64:	80078793          	addi	a5,a5,-2048
    1f68:	00ff2023          	sw	a5,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f6c:	00c70733          	add	a4,a4,a2
    1f70:	031707b3          	mul	a5,a4,a7
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1f74:	01d77733          	and	a4,a4,t4
    1f78:	01c76733          	or	a4,a4,t3
    1f7c:	00e32023          	sw	a4,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f80:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1f84:	0187d713          	srli	a4,a5,0x18
    1f88:	00777713          	andi	a4,a4,7
    1f8c:	00570713          	addi	a4,a4,5
    1f90:	00e5a023          	sw	a4,0(a1)
    for (uint32_t c = 0; c < ch; ++c) {
    1f94:	faa698e3          	bne	a3,a0,1f44 <main+0x4d8>
    prof = (profile_t){0};
    1f98:	80001a37          	lui	s4,0x80001
    1f9c:	01c00613          	li	a2,28
    1fa0:	00000593          	li	a1,0
    1fa4:	010a0513          	addi	a0,s4,16 # 80001010 <prof>
    1fa8:	04f12e23          	sw	a5,92(sp)
    1fac:	354010ef          	jal	3300 <memset>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1fb0:	b0002773          	csrr	a4,mcycle
    for (uint32_t c = 0; c < 3U; ++c) {
    1fb4:	00001fb7          	lui	t6,0x1
    1fb8:	800017b7          	lui	a5,0x80001
    1fbc:	000d8513          	mv	a0,s11
    1fc0:	000c8593          	mv	a1,s9
    1fc4:	05810e13          	addi	t3,sp,88
    1fc8:	04478813          	addi	a6,a5,68 # 80001044 <q_bias>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1fcc:	00000893          	li	a7,0
    1fd0:	402a8693          	addi	a3,s5,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1fd4:	40000db7          	lui	s11,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1fd8:	00100c93          	li	s9,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1fdc:	f8000393          	li	t2,-128
    1fe0:	07f00313          	li	t1,127
    for (uint32_t c = 0; c < 3U; ++c) {
    1fe4:	c06f8f93          	addi	t6,t6,-1018 # c06 <run_residual.constprop.0+0x1e6>
        for (uint32_t i = 0; i < flat_len; ++i)
    1fe8:	000a8793          	mv	a5,s5
    1fec:	011b8eb3          	add	t4,s7,a7
        int32_t sum = 0;
    1ff0:	00000f13          	li	t5,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1ff4:	00078603          	lb	a2,0(a5)
    1ff8:	000e8283          	lb	t0,0(t4)
        for (uint32_t i = 0; i < flat_len; ++i)
    1ffc:	00178793          	addi	a5,a5,1
    2000:	001e8e93          	addi	t4,t4,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    2004:	02560633          	mul	a2,a2,t0
    2008:	00cf0f33          	add	t5,t5,a2
        for (uint32_t i = 0; i < flat_len; ++i)
    200c:	fed794e3          	bne	a5,a3,1ff4 <main+0x588>
    const int32_t corrected = raw + q_bias[ch];
    2010:	00082603          	lw	a2,0(a6)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2014:	00052783          	lw	a5,0(a0)
    const uint32_t shift = q_shift[ch];
    2018:	0005a083          	lw	ra,0(a1)
    const int32_t corrected = raw + q_bias[ch];
    201c:	00cf0f33          	add	t5,t5,a2
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2020:	02ff0633          	mul	a2,t5,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2024:	001c92b3          	sll	t0,s9,ra
    2028:	fff28293          	addi	t0,t0,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    202c:	0012de93          	srli	t4,t0,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2030:	f8000993          	li	s3,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2034:	02ff1f33          	mulh	t5,t5,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2038:	01b607b3          	add	a5,a2,s11
    203c:	00c7b633          	sltu	a2,a5,a2
    2040:	01f7d793          	srli	a5,a5,0x1f
    2044:	01e60633          	add	a2,a2,t5
    2048:	00161613          	slli	a2,a2,0x1
    204c:	00f667b3          	or	a5,a2,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2050:	01f7d613          	srli	a2,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2054:	00f2f2b3          	and	t0,t0,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2058:	00ce8eb3          	add	t4,t4,a2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    205c:	005ebeb3          	sltu	t4,t4,t0
    2060:	4017d7b3          	sra	a5,a5,ra
    2064:	00fe87b3          	add	a5,t4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2068:	0077c863          	blt	a5,t2,2078 <main+0x60c>
    206c:	36f34663          	blt	t1,a5,23d8 <main+0x96c>
    2070:	01879993          	slli	s3,a5,0x18
    2074:	4189d993          	srai	s3,s3,0x18
        out[c] = requant_sample(sum, c, -128);
    2078:	013e0023          	sb	s3,0(t3)
    for (uint32_t c = 0; c < 3U; ++c) {
    207c:	40288893          	addi	a7,a7,1026
    2080:	001e0e13          	addi	t3,t3,1
    2084:	00480813          	addi	a6,a6,4
    2088:	00450513          	addi	a0,a0,4
    208c:	00458593          	addi	a1,a1,4
    2090:	f5f89ce3          	bne	a7,t6,1fe8 <main+0x57c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2094:	b0002ff3          	csrr	t6,mcycle
    const profile_t chosen = prof;
    2098:	010a0a13          	addi	s4,s4,16
    209c:	000a2883          	lw	a7,0(s4)
    20a0:	004a2803          	lw	a6,4(s4)
    20a4:	008a2503          	lw	a0,8(s4)
    20a8:	00ca2583          	lw	a1,12(s4)
    20ac:	010a2603          	lw	a2,16(s4)
    20b0:	014a2683          	lw	a3,20(s4)
    20b4:	018a2783          	lw	a5,24(s4)
    20b8:	07112423          	sw	a7,104(sp)
    20bc:	07012623          	sw	a6,108(sp)
    20c0:	06a12823          	sw	a0,112(sp)
    20c4:	06b12a23          	sw	a1,116(sp)
    20c8:	06c12c23          	sw	a2,120(sp)
    20cc:	06d12e23          	sw	a3,124(sp)
    20d0:	08f12023          	sw	a5,128(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    20d4:	b00023f3          	csrr	t2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    20d8:	05810783          	lb	a5,88(sp)
    20dc:	05910083          	lb	ra,89(sp)
    20e0:	05a10283          	lb	t0,90(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    20e4:	b00026f3          	csrr	a3,mcycle
    verify_cycles += cycle() - t0;
    20e8:	8081a603          	lw	a2,-2040(gp) # 80000008 <verify_cycles>
    20ec:	06812803          	lw	a6,104(sp)
    20f0:	06c12503          	lw	a0,108(sp)
    20f4:	07012583          	lw	a1,112(sp)
    20f8:	07412f03          	lw	t5,116(sp)
    20fc:	07812e83          	lw	t4,120(sp)
    2100:	07c12e03          	lw	t3,124(sp)
    2104:	08012883          	lw	a7,128(sp)
    2108:	00c686b3          	add	a3,a3,a2
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    210c:	80c1a603          	lw	a2,-2036(gp) # 8000000c <metric_count>
    verify_cycles += cycle() - t0;
    2110:	407686b3          	sub	a3,a3,t2
    2114:	80d1a423          	sw	a3,-2040(gp) # 80000008 <verify_cycles>
    metric_add(METRIC_DENSE, flat_len, 3U, 1U, total, h, 0U, chosen);
    2118:	09012223          	sw	a6,132(sp)
    211c:	08a12423          	sw	a0,136(sp)
    2120:	08b12623          	sw	a1,140(sp)
    2124:	09e12823          	sw	t5,144(sp)
    2128:	09d12a23          	sw	t4,148(sp)
    212c:	09c12c23          	sw	t3,152(sp)
    2130:	09112e23          	sw	a7,156(sp)
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    2134:	03f00693          	li	a3,63
    2138:	0ac6ec63          	bltu	a3,a2,21f0 <main+0x784>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    213c:	811caa37          	lui	s4,0x811ca
    2140:	0ff7f693          	zext.b	a3,a5
    2144:	dc5a0a13          	addi	s4,s4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    2148:	010003b7          	lui	t2,0x1000
    214c:	19338393          	addi	t2,t2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    2150:	0146c6b3          	xor	a3,a3,s4
    2154:	027686b3          	mul	a3,a3,t2
    2158:	0ff0f093          	zext.b	ra,ra
    const uint32_t total = cycle() - t0;
    215c:	40ef8fb3          	sub	t6,t6,a4
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2160:	0ff2fb93          	zext.b	s7,t0
    m->kind = kind;
    2164:	800002b7          	lui	t0,0x80000
    2168:	01028293          	addi	t0,t0,16 # 80000010 <metrics>
    216c:	00661a13          	slli	s4,a2,0x6
    2170:	014287b3          	add	a5,t0,s4
    m->p = chosen;
    2174:	00b7a423          	sw	a1,8(a5)
    m->index = metric_count;
    2178:	02c7a023          	sw	a2,32(a5)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    217c:	0016c733          	xor	a4,a3,ra
    2180:	02770733          	mul	a4,a4,t2
    m->kind = kind;
    2184:	00500093          	li	ra,5
    2188:	0017ae23          	sw	ra,28(a5)
    m->len = len;
    218c:	40200093          	li	ra,1026
    2190:	0217a223          	sw	ra,36(a5)
    m->ch = ch;
    2194:	00300093          	li	ra,3
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    2198:	010506b3          	add	a3,a0,a6
    m->ch = ch;
    219c:	0217a423          	sw	ra,40(a5)
    m->stride = stride;
    21a0:	00100093          	li	ra,1
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    21a4:	00b686b3          	add	a3,a3,a1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    21a8:	01774733          	xor	a4,a4,s7
    21ac:	02770733          	mul	a4,a4,t2
    m->stride = stride;
    21b0:	0217a623          	sw	ra,44(a5)
    m->total = total;
    21b4:	03f7a823          	sw	t6,48(a5)
    m->errors = errors;
    21b8:	0207ae23          	sw	zero,60(a5)
    m->p = chosen;
    21bc:	0107a023          	sw	a6,0(a5)
    21c0:	00a7a223          	sw	a0,4(a5)
    21c4:	01e7a623          	sw	t5,12(a5)
    21c8:	01d7a823          	sw	t4,16(a5)
    21cc:	01c7aa23          	sw	t3,20(a5)
    21d0:	0117ac23          	sw	a7,24(a5)
    m->hash = hash;
    21d4:	02e7ac23          	sw	a4,56(a5)
    m->other = total > accounted ? total - accounted : 0U;
    21d8:	00000593          	li	a1,0
    21dc:	21f6e263          	bltu	a3,t6,23e0 <main+0x974>
    21e0:	01428733          	add	a4,t0,s4
    ++metric_count;
    21e4:	00160793          	addi	a5,a2,1
    m->other = total > accounted ? total - accounted : 0U;
    21e8:	02b72a23          	sw	a1,52(a4)
    ++metric_count;
    21ec:	80f1a623          	sw	a5,-2036(gp) # 8000000c <metric_count>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    21f0:	b0002cf3          	csrr	s9,mcycle
    const uint32_t total_e2e = (t_end - t_start) - verify_cycles;
    21f4:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    21f8:	03c12703          	lw	a4,60(sp)
    const uint32_t non_conv = total_e2e - conv_cyc;
    21fc:	06012a03          	lw	s4,96(sp)
    const uint32_t total_e2e = (t_end - t_start) - verify_cycles;
    2200:	00f707b3          	add	a5,a4,a5
    2204:	40fc8cb3          	sub	s9,s9,a5
    const uint32_t non_conv = total_e2e - conv_cyc;
    2208:	414c8a33          	sub	s4,s9,s4
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    220c:	b0002673          	csrr	a2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2210:	05814783          	lbu	a5,88(sp)
    2214:	811ca737          	lui	a4,0x811ca
    2218:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    221c:	010009b7          	lui	s3,0x1000
    2220:	19398993          	addi	s3,s3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    2224:	00e7c7b3          	xor	a5,a5,a4
    2228:	033787b3          	mul	a5,a5,s3
    222c:	05914703          	lbu	a4,89(sp)
    2230:	05a14503          	lbu	a0,90(sp)
    2234:	00e7c7b3          	xor	a5,a5,a4
    2238:	033787b3          	mul	a5,a5,s3
    223c:	00f54bb3          	xor	s7,a0,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2240:	b0002873          	csrr	a6,mcycle
    verify_cycles += cycle() - t0;
    2244:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    2248:	06412683          	lw	a3,100(sp)
    224c:	000035b7          	lui	a1,0x3
    verify_cycles += cycle() - t0;
    2250:	00f80833          	add	a6,a6,a5
    2254:	40c80833          	sub	a6,a6,a2
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    2258:	04012603          	lw	a2,64(sp)
    225c:	00090793          	mv	a5,s2
    2260:	000b0713          	mv	a4,s6
    2264:	48058593          	addi	a1,a1,1152 # 3480 <__fini_array_end+0x18>
    2268:	fff50537          	lui	a0,0xfff50
    verify_cycles += cycle() - t0;
    226c:	8101a423          	sw	a6,-2040(gp) # 80000008 <verify_cycles>
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    2270:	054010ef          	jal	32c4 <neorv32_uart_printf>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2274:	033b8533          	mul	a0,s7,s3
    LOG("AFIB_E2E_RESULT,%u,%u,%u,%d,%d,%d,%u,%u\n",
    2278:	05a10883          	lb	a7,90(sp)
    227c:	05910803          	lb	a6,89(sp)
    2280:	05810783          	lb	a5,88(sp)
    2284:	06012683          	lw	a3,96(sp)
    2288:	000035b7          	lui	a1,0x3
    228c:	01812223          	sw	s8,4(sp)
    2290:	000a0713          	mv	a4,s4
    2294:	000c8613          	mv	a2,s9
    2298:	49c58593          	addi	a1,a1,1180 # 349c <__fini_array_end+0x34>
    229c:	00a12023          	sw	a0,0(sp)
    22a0:	fff50537          	lui	a0,0xfff50
    22a4:	020010ef          	jal	32c4 <neorv32_uart_printf>
    for (uint32_t i = 0; i < metric_count; ++i) {
    22a8:	80c1a983          	lw	s3,-2036(gp) # 8000000c <metric_count>
    22ac:	0a098063          	beqz	s3,234c <main+0x8e0>
    22b0:	80000937          	lui	s2,0x80000
    22b4:	01090913          	addi	s2,s2,16 # 80000010 <metrics>
    22b8:	00000a13          	li	s4,0
    uint32_t sw_red1 = 0, parity_errors = 0;
    22bc:	00000993          	li	s3,0
    22c0:	00003b37          	lui	s6,0x3
        LOG("AFIB_OP,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    22c4:	00492503          	lw	a0,4(s2)
    22c8:	00092583          	lw	a1,0(s2)
    22cc:	01092083          	lw	ra,16(s2)
    22d0:	03492383          	lw	t2,52(s2)
    22d4:	00c92283          	lw	t0,12(s2)
    22d8:	00892f83          	lw	t6,8(s2)
        parity_errors += m->errors;
    22dc:	03c92303          	lw	t1,60(s2)
        LOG("AFIB_OP,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    22e0:	02892783          	lw	a5,40(s2)
    22e4:	03892f03          	lw	t5,56(s2)
    22e8:	01892e83          	lw	t4,24(s2)
    22ec:	01492e03          	lw	t3,20(s2)
    22f0:	03092883          	lw	a7,48(s2)
    22f4:	02c92803          	lw	a6,44(s2)
    22f8:	02492703          	lw	a4,36(s2)
    22fc:	02092683          	lw	a3,32(s2)
    2300:	01c92603          	lw	a2,28(s2)
    2304:	00a12223          	sw	a0,4(sp)
    2308:	00b12023          	sw	a1,0(sp)
    230c:	00112a23          	sw	ra,20(sp)
    2310:	00712823          	sw	t2,16(sp)
    2314:	00512623          	sw	t0,12(sp)
    2318:	01f12423          	sw	t6,8(sp)
    231c:	4c8b0593          	addi	a1,s6,1224 # 34c8 <__fini_array_end+0x60>
    2320:	fff50537          	lui	a0,0xfff50
        parity_errors += m->errors;
    2324:	006989b3          	add	s3,s3,t1
        LOG("AFIB_OP,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2328:	02612223          	sw	t1,36(sp)
    232c:	03e12023          	sw	t5,32(sp)
    2330:	01d12e23          	sw	t4,28(sp)
    2334:	01c12c23          	sw	t3,24(sp)
    2338:	78d000ef          	jal	32c4 <neorv32_uart_printf>
    for (uint32_t i = 0; i < metric_count; ++i) {
    233c:	80c1a783          	lw	a5,-2036(gp) # 8000000c <metric_count>
    2340:	001a0a13          	addi	s4,s4,1
    2344:	04090913          	addi	s2,s2,64
    2348:	f6fa6ee3          	bltu	s4,a5,22c4 <main+0x858>
    LOG("AFIB_PARITY,%u\n", parity_errors);
    234c:	000035b7          	lui	a1,0x3
    2350:	00098613          	mv	a2,s3
    2354:	50458593          	addi	a1,a1,1284 # 3504 <__fini_array_end+0x9c>
    2358:	fff50537          	lui	a0,0xfff50
    235c:	769000ef          	jal	32c4 <neorv32_uart_printf>
    LOG("AFIB_MMIO_SW,%u,%u,%u,%u\n", total_mmio_r, total_mmio_w, verify_mmio_r, verify_mmio_w);
    2360:	800007b7          	lui	a5,0x80000
    2364:	0007a683          	lw	a3,0(a5) # 80000000 <total_mmio_w>
    2368:	800007b7          	lui	a5,0x80000
    236c:	0047a603          	lw	a2,4(a5) # 80000004 <total_mmio_r>
    2370:	000035b7          	lui	a1,0x3
    2374:	00000793          	li	a5,0
    2378:	00000713          	li	a4,0
    237c:	51458593          	addi	a1,a1,1300 # 3514 <__fini_array_end+0xac>
    2380:	fff50537          	lui	a0,0xfff50
    2384:	741000ef          	jal	32c4 <neorv32_uart_printf>
    LOG("AFIB_WINDOW,%u\n", verify_cycles);
    2388:	8081a603          	lw	a2,-2040(gp) # 80000008 <verify_cycles>
    238c:	000035b7          	lui	a1,0x3
    2390:	53058593          	addi	a1,a1,1328 # 3530 <__fini_array_end+0xc8>
    2394:	fff50537          	lui	a0,0xfff50
    2398:	72d000ef          	jal	32c4 <neorv32_uart_printf>
    LOG("END_AFIB_E2E\n");
    239c:	000035b7          	lui	a1,0x3
    23a0:	54058593          	addi	a1,a1,1344 # 3540 <__fini_array_end+0xd8>
    23a4:	fff50537          	lui	a0,0xfff50
    23a8:	71d000ef          	jal	32c4 <neorv32_uart_printf>
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
    23ac:	8c8492e3          	bne	s1,s0,1c70 <main+0x204>
    23b0:	0d812403          	lw	s0,216(sp)
    23b4:	0d412483          	lw	s1,212(sp)
    23b8:	0d012903          	lw	s2,208(sp)
    23bc:	0c812a03          	lw	s4,200(sp)
    23c0:	0c012b03          	lw	s6,192(sp)
    23c4:	0bc12b83          	lw	s7,188(sp)
    23c8:	0b812c03          	lw	s8,184(sp)
    23cc:	0b012d03          	lw	s10,176(sp)
    23d0:	01303533          	snez	a0,s3
    23d4:	8c1ff06f          	j	1c94 <main+0x228>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    23d8:	07f00993          	li	s3,127
    23dc:	c9dff06f          	j	2078 <main+0x60c>
    m->other = total > accounted ? total - accounted : 0U;
    23e0:	40df85b3          	sub	a1,t6,a3
    23e4:	dfdff06f          	j	21e0 <main+0x774>

000023e8 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    23e8:	000037b7          	lui	a5,0x3
    23ec:	55078793          	addi	a5,a5,1360 # 3550 <__fini_array_end+0xe8>
    23f0:	0047a683          	lw	a3,4(a5)
    23f4:	0087a703          	lw	a4,8(a5)
    23f8:	0007a803          	lw	a6,0(a5)
    23fc:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    2400:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    2404:	00d12823          	sw	a3,16(sp)
    2408:	00e12a23          	sw	a4,20(sp)
    240c:	00f12c23          	sw	a5,24(sp)
    2410:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    2414:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    2418:	ffe60693          	addi	a3,a2,-2
    241c:	00e00793          	li	a5,14
    tmp[i] = 0;
    2420:	02012023          	sw	zero,32(sp)
    2424:	02012223          	sw	zero,36(sp)
    2428:	02012423          	sw	zero,40(sp)
    242c:	02012623          	sw	zero,44(sp)
    2430:	02012823          	sw	zero,48(sp)
    2434:	02012a23          	sw	zero,52(sp)
    2438:	02012c23          	sw	zero,56(sp)
    243c:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    2440:	03f10713          	addi	a4,sp,63
    2444:	04d7e463          	bltu	a5,a3,248c <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    2448:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    244c:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    2450:	00058693          	mv	a3,a1
    2454:	04078793          	addi	a5,a5,64
    2458:	002787b3          	add	a5,a5,sp
    245c:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    2460:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    2464:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    2468:	fec6f0e3          	bgeu	a3,a2,2448 <neorv32_aux_itoa+0x60>
    246c:	01c10793          	addi	a5,sp,28
    2470:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    2474:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    2478:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    247c:	00070663          	beqz	a4,2488 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    2480:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    2484:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    2488:	fef696e3          	bne	a3,a5,2474 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    248c:	00050023          	sb	zero,0(a0)
}
    2490:	04010113          	addi	sp,sp,64
    2494:	00008067          	ret

00002498 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    2498:	34011073          	csrw	mscratch,sp
    249c:	f8010113          	addi	sp,sp,-128
    24a0:	00112223          	sw	ra,4(sp)
    24a4:	340110f3          	csrrw	ra,mscratch,sp
    24a8:	00112423          	sw	ra,8(sp)
    24ac:	00312623          	sw	gp,12(sp)
    24b0:	00412823          	sw	tp,16(sp)
    24b4:	00512a23          	sw	t0,20(sp)
    24b8:	00612c23          	sw	t1,24(sp)
    24bc:	00712e23          	sw	t2,28(sp)
    24c0:	02812023          	sw	s0,32(sp)
    24c4:	02912223          	sw	s1,36(sp)
    24c8:	02a12423          	sw	a0,40(sp)
    24cc:	02b12623          	sw	a1,44(sp)
    24d0:	02c12823          	sw	a2,48(sp)
    24d4:	02d12a23          	sw	a3,52(sp)
    24d8:	02e12c23          	sw	a4,56(sp)
    24dc:	02f12e23          	sw	a5,60(sp)
    24e0:	05012023          	sw	a6,64(sp)
    24e4:	05112223          	sw	a7,68(sp)
    24e8:	05212423          	sw	s2,72(sp)
    24ec:	05312623          	sw	s3,76(sp)
    24f0:	05412823          	sw	s4,80(sp)
    24f4:	05512a23          	sw	s5,84(sp)
    24f8:	05612c23          	sw	s6,88(sp)
    24fc:	05712e23          	sw	s7,92(sp)
    2500:	07812023          	sw	s8,96(sp)
    2504:	07912223          	sw	s9,100(sp)
    2508:	07a12423          	sw	s10,104(sp)
    250c:	07b12623          	sw	s11,108(sp)
    2510:	07c12823          	sw	t3,112(sp)
    2514:	07d12a23          	sw	t4,116(sp)
    2518:	07e12c23          	sw	t5,120(sp)
    251c:	07f12e23          	sw	t6,124(sp)
    2520:	34202573          	csrr	a0,mcause
    2524:	01855593          	srli	a1,a0,0x18
    2528:	01f57613          	andi	a2,a0,31
    252c:	00261613          	slli	a2,a2,0x2
    2530:	00b60633          	add	a2,a2,a1
    2534:	80003517          	auipc	a0,0x80003
    2538:	73450513          	addi	a0,a0,1844 # 80005c68 <__neorv32_rte_vector_lut>
    253c:	00a60633          	add	a2,a2,a0
    2540:	00062603          	lw	a2,0(a2)
    2544:	000600e7          	jalr	a2
    2548:	34202573          	csrr	a0,mcause
    254c:	00054c63          	bltz	a0,2564 <__neorv32_rte_core+0xcc>
    2550:	00100593          	li	a1,1
    2554:	00b50863          	beq	a0,a1,2564 <__neorv32_rte_core+0xcc>
    2558:	341025f3          	csrr	a1,mepc
    255c:	00458513          	addi	a0,a1,4
    2560:	34151073          	csrw	mepc,a0
    2564:	00412083          	lw	ra,4(sp)
    2568:	00c12183          	lw	gp,12(sp)
    256c:	01012203          	lw	tp,16(sp)
    2570:	01412283          	lw	t0,20(sp)
    2574:	01812303          	lw	t1,24(sp)
    2578:	01c12383          	lw	t2,28(sp)
    257c:	02012403          	lw	s0,32(sp)
    2580:	02412483          	lw	s1,36(sp)
    2584:	02812503          	lw	a0,40(sp)
    2588:	02c12583          	lw	a1,44(sp)
    258c:	03012603          	lw	a2,48(sp)
    2590:	03412683          	lw	a3,52(sp)
    2594:	03812703          	lw	a4,56(sp)
    2598:	03c12783          	lw	a5,60(sp)
    259c:	04012803          	lw	a6,64(sp)
    25a0:	04412883          	lw	a7,68(sp)
    25a4:	04812903          	lw	s2,72(sp)
    25a8:	04c12983          	lw	s3,76(sp)
    25ac:	05012a03          	lw	s4,80(sp)
    25b0:	05412a83          	lw	s5,84(sp)
    25b4:	05812b03          	lw	s6,88(sp)
    25b8:	05c12b83          	lw	s7,92(sp)
    25bc:	06012c03          	lw	s8,96(sp)
    25c0:	06412c83          	lw	s9,100(sp)
    25c4:	06812d03          	lw	s10,104(sp)
    25c8:	06c12d83          	lw	s11,108(sp)
    25cc:	07012e03          	lw	t3,112(sp)
    25d0:	07412e83          	lw	t4,116(sp)
    25d4:	07812f03          	lw	t5,120(sp)
    25d8:	07c12f83          	lw	t6,124(sp)
    25dc:	00812103          	lw	sp,8(sp)
    25e0:	30200073          	mret

000025e4 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    25e4:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    25e8:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    25ec:	02112e23          	sw	ra,60(sp)
    25f0:	02912a23          	sw	s1,52(sp)
    25f4:	03212823          	sw	s2,48(sp)
    25f8:	03312623          	sw	s3,44(sp)
    25fc:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2600:	00d000ef          	jal	2e0c <neorv32_uart_available>
    2604:	0c051463          	bnez	a0,26cc <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    2608:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    260c:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2610:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    2614:	08078e63          	beqz	a5,26b0 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2618:	7f4000ef          	jal	2e0c <neorv32_uart_available>
    261c:	0c051263          	bnez	a0,26e0 <__neorv32_rte_panic+0xfc>
    2620:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    2624:	00b7d713          	srli	a4,a5,0xb
    2628:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    262c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    2630:	04070263          	beqz	a4,2674 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2634:	7d8000ef          	jal	2e0c <neorv32_uart_available>
    2638:	0a051e63          	bnez	a0,26f4 <__neorv32_rte_panic+0x110>
    263c:	34202973          	csrr	s2,mcause
  switch (cause) {
    2640:	00b00793          	li	a5,11
    2644:	0527fa63          	bgeu	a5,s2,2698 <__neorv32_rte_panic+0xb4>
    2648:	800007b7          	lui	a5,0x80000
    264c:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    2650:	00f907b3          	add	a5,s2,a5
    2654:	01c00713          	li	a4,28
    2658:	0af76863          	bltu	a4,a5,2708 <__neorv32_rte_panic+0x124>
    265c:	00004737          	lui	a4,0x4
    2660:	00279793          	slli	a5,a5,0x2
    2664:	88870713          	addi	a4,a4,-1912 # 3888 <__fini_array_end+0x420>
    2668:	00e787b3          	add	a5,a5,a4
    266c:	0007a783          	lw	a5,0(a5)
    2670:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2674:	798000ef          	jal	2e0c <neorv32_uart_available>
    2678:	fc0502e3          	beqz	a0,263c <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    267c:	000035b7          	lui	a1,0x3
    2680:	59458593          	addi	a1,a1,1428 # 3594 <__fini_array_end+0x12c>
    2684:	fff50537          	lui	a0,0xfff50
    2688:	06d000ef          	jal	2ef4 <neorv32_uart_puts>
    268c:	34202973          	csrr	s2,mcause
  switch (cause) {
    2690:	00b00793          	li	a5,11
    2694:	fb27eae3          	bltu	a5,s2,2648 <__neorv32_rte_panic+0x64>
    2698:	00004737          	lui	a4,0x4
    269c:	00291793          	slli	a5,s2,0x2
    26a0:	8fc70713          	addi	a4,a4,-1796 # 38fc <__fini_array_end+0x494>
    26a4:	00e787b3          	add	a5,a5,a4
    26a8:	0007a783          	lw	a5,0(a5)
    26ac:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    26b0:	75c000ef          	jal	2e0c <neorv32_uart_available>
    26b4:	f60506e3          	beqz	a0,2620 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    26b8:	000035b7          	lui	a1,0x3
    26bc:	58858593          	addi	a1,a1,1416 # 3588 <__fini_array_end+0x120>
    26c0:	fff50537          	lui	a0,0xfff50
    26c4:	031000ef          	jal	2ef4 <neorv32_uart_puts>
}
    26c8:	f59ff06f          	j	2620 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    26cc:	000035b7          	lui	a1,0x3
    26d0:	56458593          	addi	a1,a1,1380 # 3564 <__fini_array_end+0xfc>
    26d4:	fff50537          	lui	a0,0xfff50
    26d8:	01d000ef          	jal	2ef4 <neorv32_uart_puts>
}
    26dc:	f2dff06f          	j	2608 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    26e0:	000035b7          	lui	a1,0x3
    26e4:	58058593          	addi	a1,a1,1408 # 3580 <__fini_array_end+0x118>
    26e8:	fff50537          	lui	a0,0xfff50
    26ec:	009000ef          	jal	2ef4 <neorv32_uart_puts>
}
    26f0:	f31ff06f          	j	2620 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    26f4:	000035b7          	lui	a1,0x3
    26f8:	59058593          	addi	a1,a1,1424 # 3590 <__fini_array_end+0x128>
    26fc:	fff50537          	lui	a0,0xfff50
    2700:	7f4000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2704:	f39ff06f          	j	263c <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2708:	fff50537          	lui	a0,0xfff50
    270c:	700000ef          	jal	2e0c <neorv32_uart_available>
    2710:	64051863          	bnez	a0,2d60 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    2714:	000044b7          	lui	s1,0x4
    2718:	87448493          	addi	s1,s1,-1932 # 3874 <__fini_array_end+0x40c>
    271c:	0004a583          	lw	a1,0(s1)
    2720:	0044a603          	lw	a2,4(s1)
    2724:	0084a683          	lw	a3,8(s1)
    2728:	00c4a703          	lw	a4,12(s1)
    272c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2730:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2734:	00b12623          	sw	a1,12(sp)
    2738:	00c12823          	sw	a2,16(sp)
    273c:	00d12a23          	sw	a3,20(sp)
    2740:	00e12c23          	sw	a4,24(sp)
    2744:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2748:	6c4000ef          	jal	2e0c <neorv32_uart_available>
    274c:	50051c63          	bnez	a0,2c64 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2750:	00100993          	li	s3,1
    2754:	0480006f          	j	279c <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2758:	fff50537          	lui	a0,0xfff50
    275c:	000044b7          	lui	s1,0x4
    2760:	6ac000ef          	jal	2e0c <neorv32_uart_available>
    2764:	87448493          	addi	s1,s1,-1932 # 3874 <__fini_array_end+0x40c>
    2768:	fe0504e3          	beqz	a0,2750 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    276c:	000035b7          	lui	a1,0x3
    2770:	5c858593          	addi	a1,a1,1480 # 35c8 <__fini_array_end+0x160>
    2774:	fff50537          	lui	a0,0xfff50
    2778:	77c000ef          	jal	2ef4 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    277c:	00100993          	li	s3,1
    2780:	01c0006f          	j	279c <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2784:	fff50537          	lui	a0,0xfff50
    2788:	684000ef          	jal	2e0c <neorv32_uart_available>
    278c:	5e051463          	bnez	a0,2d74 <__neorv32_rte_panic_halt+0x4a8>
    2790:	000044b7          	lui	s1,0x4
  uint32_t fatal = 0;
    2794:	00000993          	li	s3,0
    2798:	87448493          	addi	s1,s1,-1932 # 3874 <__fini_array_end+0x40c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    279c:	fff50537          	lui	a0,0xfff50
    27a0:	66c000ef          	jal	2e0c <neorv32_uart_available>
    27a4:	58051063          	bnez	a0,2d24 <__neorv32_rte_panic_halt+0x458>
    27a8:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    27ac:	0004a583          	lw	a1,0(s1)
    27b0:	0044a603          	lw	a2,4(s1)
    27b4:	0084a683          	lw	a3,8(s1)
    27b8:	00c4a703          	lw	a4,12(s1)
    27bc:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    27c0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    27c4:	00b12623          	sw	a1,12(sp)
    27c8:	00c12823          	sw	a2,16(sp)
    27cc:	00d12a23          	sw	a3,20(sp)
    27d0:	00e12c23          	sw	a4,24(sp)
    27d4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    27d8:	634000ef          	jal	2e0c <neorv32_uart_available>
    27dc:	4e051863          	bnez	a0,2ccc <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    27e0:	fff50537          	lui	a0,0xfff50
    27e4:	628000ef          	jal	2e0c <neorv32_uart_available>
    27e8:	4c051863          	bnez	a0,2cb8 <__neorv32_rte_panic_halt+0x3ec>
    27ec:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    27f0:	0004a583          	lw	a1,0(s1)
    27f4:	0044a603          	lw	a2,4(s1)
    27f8:	0084a683          	lw	a3,8(s1)
    27fc:	00c4a703          	lw	a4,12(s1)
    2800:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2804:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2808:	00b12623          	sw	a1,12(sp)
    280c:	00c12823          	sw	a2,16(sp)
    2810:	00d12a23          	sw	a3,20(sp)
    2814:	00e12c23          	sw	a4,24(sp)
    2818:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    281c:	5f0000ef          	jal	2e0c <neorv32_uart_available>
    2820:	02051a63          	bnez	a0,2854 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    2824:	08094063          	bltz	s2,28a4 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    2828:	08099c63          	bnez	s3,28c0 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    282c:	fff50537          	lui	a0,0xfff50
    2830:	5dc000ef          	jal	2e0c <neorv32_uart_available>
    2834:	0a051663          	bnez	a0,28e0 <__neorv32_rte_panic_halt+0x14>
}
    2838:	03c12083          	lw	ra,60(sp)
    283c:	03412483          	lw	s1,52(sp)
    2840:	03012903          	lw	s2,48(sp)
    2844:	02c12983          	lw	s3,44(sp)
    2848:	02812a03          	lw	s4,40(sp)
    284c:	04010113          	addi	sp,sp,64
    2850:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    2854:	03000593          	li	a1,48
    2858:	fff50537          	lui	a0,0xfff50
    285c:	02812c23          	sw	s0,56(sp)
    2860:	680000ef          	jal	2ee0 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2864:	07800593          	li	a1,120
    2868:	fff50537          	lui	a0,0xfff50
    286c:	674000ef          	jal	2ee0 <neorv32_uart_putc>
    2870:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    2874:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2878:	008a57b3          	srl	a5,s4,s0
    287c:	00f7f793          	andi	a5,a5,15
    2880:	02078793          	addi	a5,a5,32
    2884:	002787b3          	add	a5,a5,sp
    2888:	fec7c583          	lbu	a1,-20(a5)
    288c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2890:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2894:	64c000ef          	jal	2ee0 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2898:	fe9410e3          	bne	s0,s1,2878 <__neorv32_rte_panic+0x294>
    289c:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    28a0:	f80954e3          	bgez	s2,2828 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    28a4:	fff50537          	lui	a0,0xfff50
    28a8:	564000ef          	jal	2e0c <neorv32_uart_available>
    28ac:	4a051063          	bnez	a0,2d4c <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    28b0:	00100793          	li	a5,1
    28b4:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    28b8:	3047b073          	csrc	mie,a5
  if (fatal) {
    28bc:	f60988e3          	beqz	s3,282c <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    28c0:	fff50537          	lui	a0,0xfff50
    28c4:	548000ef          	jal	2e0c <neorv32_uart_available>
    28c8:	46051863          	bnez	a0,2d38 <__neorv32_rte_panic_halt+0x46c>

000028cc <__neorv32_rte_panic_halt>:
    asm volatile (
    28cc:	10500073          	wfi
    28d0:	ffdff06f          	j	28cc <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    28d4:	fff50537          	lui	a0,0xfff50
    28d8:	534000ef          	jal	2e0c <neorv32_uart_available>
    28dc:	f4050ee3          	beqz	a0,2838 <__neorv32_rte_panic+0x254>
}
    28e0:	03c12083          	lw	ra,60(sp)
    28e4:	03412483          	lw	s1,52(sp)
    28e8:	03012903          	lw	s2,48(sp)
    28ec:	02c12983          	lw	s3,44(sp)
    28f0:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    28f4:	000045b7          	lui	a1,0x4
    28f8:	85858593          	addi	a1,a1,-1960 # 3858 <__fini_array_end+0x3f0>
    28fc:	fff50537          	lui	a0,0xfff50
}
    2900:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    2904:	5f00006f          	j	2ef4 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2908:	fff50537          	lui	a0,0xfff50
    290c:	500000ef          	jal	2e0c <neorv32_uart_available>
    2910:	46051c63          	bnez	a0,2d88 <__neorv32_rte_panic_halt+0x4bc>
    2914:	000044b7          	lui	s1,0x4
    2918:	87448493          	addi	s1,s1,-1932 # 3874 <__fini_array_end+0x40c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    291c:	00100993          	li	s3,1
    2920:	e7dff06f          	j	279c <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2924:	fff50537          	lui	a0,0xfff50
    2928:	4e4000ef          	jal	2e0c <neorv32_uart_available>
    292c:	e60502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2930:	000035b7          	lui	a1,0x3
    2934:	62c58593          	addi	a1,a1,1580 # 362c <__fini_array_end+0x1c4>
    2938:	fff50537          	lui	a0,0xfff50
    293c:	5b8000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2940:	e51ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2944:	fff50537          	lui	a0,0xfff50
    2948:	4c4000ef          	jal	2e0c <neorv32_uart_available>
    294c:	e40502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2950:	000035b7          	lui	a1,0x3
    2954:	64858593          	addi	a1,a1,1608 # 3648 <__fini_array_end+0x1e0>
    2958:	fff50537          	lui	a0,0xfff50
    295c:	598000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2960:	e31ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2964:	fff50537          	lui	a0,0xfff50
    2968:	4a4000ef          	jal	2e0c <neorv32_uart_available>
    296c:	e20502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2970:	000035b7          	lui	a1,0x3
    2974:	65c58593          	addi	a1,a1,1628 # 365c <__fini_array_end+0x1f4>
    2978:	fff50537          	lui	a0,0xfff50
    297c:	578000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2980:	e11ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2984:	fff50537          	lui	a0,0xfff50
    2988:	484000ef          	jal	2e0c <neorv32_uart_available>
    298c:	e00502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2990:	000035b7          	lui	a1,0x3
    2994:	67c58593          	addi	a1,a1,1660 # 367c <__fini_array_end+0x214>
    2998:	fff50537          	lui	a0,0xfff50
    299c:	558000ef          	jal	2ef4 <neorv32_uart_puts>
}
    29a0:	df1ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    29a4:	fff50537          	lui	a0,0xfff50
    29a8:	464000ef          	jal	2e0c <neorv32_uart_available>
    29ac:	de0502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    29b0:	000035b7          	lui	a1,0x3
    29b4:	60058593          	addi	a1,a1,1536 # 3600 <__fini_array_end+0x198>
    29b8:	fff50537          	lui	a0,0xfff50
    29bc:	538000ef          	jal	2ef4 <neorv32_uart_puts>
}
    29c0:	dd1ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    29c4:	fff50537          	lui	a0,0xfff50
    29c8:	444000ef          	jal	2e0c <neorv32_uart_available>
    29cc:	dc0502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    29d0:	000035b7          	lui	a1,0x3
    29d4:	61858593          	addi	a1,a1,1560 # 3618 <__fini_array_end+0x1b0>
    29d8:	fff50537          	lui	a0,0xfff50
    29dc:	518000ef          	jal	2ef4 <neorv32_uart_puts>
}
    29e0:	db1ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    29e4:	fff50537          	lui	a0,0xfff50
    29e8:	424000ef          	jal	2e0c <neorv32_uart_available>
    29ec:	da0502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    29f0:	000035b7          	lui	a1,0x3
    29f4:	5e858593          	addi	a1,a1,1512 # 35e8 <__fini_array_end+0x180>
    29f8:	fff50537          	lui	a0,0xfff50
    29fc:	4f8000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2a00:	d91ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a04:	fff50537          	lui	a0,0xfff50
    2a08:	404000ef          	jal	2e0c <neorv32_uart_available>
    2a0c:	d80502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2a10:	000035b7          	lui	a1,0x3
    2a14:	6c858593          	addi	a1,a1,1736 # 36c8 <__fini_array_end+0x260>
    2a18:	fff50537          	lui	a0,0xfff50
    2a1c:	4d8000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2a20:	d71ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a24:	fff50537          	lui	a0,0xfff50
    2a28:	3e4000ef          	jal	2e0c <neorv32_uart_available>
    2a2c:	d60502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2a30:	000035b7          	lui	a1,0x3
    2a34:	6b458593          	addi	a1,a1,1716 # 36b4 <__fini_array_end+0x24c>
    2a38:	fff50537          	lui	a0,0xfff50
    2a3c:	4b8000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2a40:	d51ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a44:	fff50537          	lui	a0,0xfff50
    2a48:	3c4000ef          	jal	2e0c <neorv32_uart_available>
    2a4c:	d40502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2a50:	000035b7          	lui	a1,0x3
    2a54:	7dc58593          	addi	a1,a1,2012 # 37dc <__fini_array_end+0x374>
    2a58:	fff50537          	lui	a0,0xfff50
    2a5c:	498000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2a60:	d31ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a64:	fff50537          	lui	a0,0xfff50
    2a68:	3a4000ef          	jal	2e0c <neorv32_uart_available>
    2a6c:	d20502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2a70:	000035b7          	lui	a1,0x3
    2a74:	70458593          	addi	a1,a1,1796 # 3704 <__fini_array_end+0x29c>
    2a78:	fff50537          	lui	a0,0xfff50
    2a7c:	478000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2a80:	d11ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a84:	fff50537          	lui	a0,0xfff50
    2a88:	384000ef          	jal	2e0c <neorv32_uart_available>
    2a8c:	d00502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2a90:	000035b7          	lui	a1,0x3
    2a94:	7cc58593          	addi	a1,a1,1996 # 37cc <__fini_array_end+0x364>
    2a98:	fff50537          	lui	a0,0xfff50
    2a9c:	458000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2aa0:	cf1ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2aa4:	fff50537          	lui	a0,0xfff50
    2aa8:	364000ef          	jal	2e0c <neorv32_uart_available>
    2aac:	ce0502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2ab0:	000035b7          	lui	a1,0x3
    2ab4:	6f458593          	addi	a1,a1,1780 # 36f4 <__fini_array_end+0x28c>
    2ab8:	fff50537          	lui	a0,0xfff50
    2abc:	438000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2ac0:	cd1ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2ac4:	fff50537          	lui	a0,0xfff50
    2ac8:	344000ef          	jal	2e0c <neorv32_uart_available>
    2acc:	cc0502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2ad0:	000035b7          	lui	a1,0x3
    2ad4:	6e058593          	addi	a1,a1,1760 # 36e0 <__fini_array_end+0x278>
    2ad8:	fff50537          	lui	a0,0xfff50
    2adc:	418000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2ae0:	cb1ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2ae4:	fff50537          	lui	a0,0xfff50
    2ae8:	324000ef          	jal	2e0c <neorv32_uart_available>
    2aec:	ca0502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2af0:	000035b7          	lui	a1,0x3
    2af4:	7b858593          	addi	a1,a1,1976 # 37b8 <__fini_array_end+0x350>
    2af8:	fff50537          	lui	a0,0xfff50
    2afc:	3f8000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2b00:	c91ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b04:	fff50537          	lui	a0,0xfff50
    2b08:	304000ef          	jal	2e0c <neorv32_uart_available>
    2b0c:	c80502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2b10:	000035b7          	lui	a1,0x3
    2b14:	7a858593          	addi	a1,a1,1960 # 37a8 <__fini_array_end+0x340>
    2b18:	fff50537          	lui	a0,0xfff50
    2b1c:	3d8000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2b20:	c71ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b24:	fff50537          	lui	a0,0xfff50
    2b28:	2e4000ef          	jal	2e0c <neorv32_uart_available>
    2b2c:	c60502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2b30:	000035b7          	lui	a1,0x3
    2b34:	79858593          	addi	a1,a1,1944 # 3798 <__fini_array_end+0x330>
    2b38:	fff50537          	lui	a0,0xfff50
    2b3c:	3b8000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2b40:	c51ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b44:	fff50537          	lui	a0,0xfff50
    2b48:	2c4000ef          	jal	2e0c <neorv32_uart_available>
    2b4c:	c40502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2b50:	000035b7          	lui	a1,0x3
    2b54:	78858593          	addi	a1,a1,1928 # 3788 <__fini_array_end+0x320>
    2b58:	fff50537          	lui	a0,0xfff50
    2b5c:	398000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2b60:	c31ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b64:	fff50537          	lui	a0,0xfff50
    2b68:	2a4000ef          	jal	2e0c <neorv32_uart_available>
    2b6c:	c20502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2b70:	000035b7          	lui	a1,0x3
    2b74:	77858593          	addi	a1,a1,1912 # 3778 <__fini_array_end+0x310>
    2b78:	fff50537          	lui	a0,0xfff50
    2b7c:	378000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2b80:	c11ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b84:	fff50537          	lui	a0,0xfff50
    2b88:	284000ef          	jal	2e0c <neorv32_uart_available>
    2b8c:	c00502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2b90:	000035b7          	lui	a1,0x3
    2b94:	76858593          	addi	a1,a1,1896 # 3768 <__fini_array_end+0x300>
    2b98:	fff50537          	lui	a0,0xfff50
    2b9c:	358000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2ba0:	bf1ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2ba4:	fff50537          	lui	a0,0xfff50
    2ba8:	264000ef          	jal	2e0c <neorv32_uart_available>
    2bac:	be0502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2bb0:	000035b7          	lui	a1,0x3
    2bb4:	75858593          	addi	a1,a1,1880 # 3758 <__fini_array_end+0x2f0>
    2bb8:	fff50537          	lui	a0,0xfff50
    2bbc:	338000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2bc0:	bd1ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2bc4:	fff50537          	lui	a0,0xfff50
    2bc8:	244000ef          	jal	2e0c <neorv32_uart_available>
    2bcc:	bc0502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2bd0:	000035b7          	lui	a1,0x3
    2bd4:	74858593          	addi	a1,a1,1864 # 3748 <__fini_array_end+0x2e0>
    2bd8:	fff50537          	lui	a0,0xfff50
    2bdc:	318000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2be0:	bb1ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2be4:	fff50537          	lui	a0,0xfff50
    2be8:	224000ef          	jal	2e0c <neorv32_uart_available>
    2bec:	ba0502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2bf0:	000035b7          	lui	a1,0x3
    2bf4:	73458593          	addi	a1,a1,1844 # 3734 <__fini_array_end+0x2cc>
    2bf8:	fff50537          	lui	a0,0xfff50
    2bfc:	2f8000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2c00:	b91ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c04:	fff50537          	lui	a0,0xfff50
    2c08:	204000ef          	jal	2e0c <neorv32_uart_available>
    2c0c:	b80502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2c10:	000035b7          	lui	a1,0x3
    2c14:	72458593          	addi	a1,a1,1828 # 3724 <__fini_array_end+0x2bc>
    2c18:	fff50537          	lui	a0,0xfff50
    2c1c:	2d8000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2c20:	b71ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c24:	fff50537          	lui	a0,0xfff50
    2c28:	1e4000ef          	jal	2e0c <neorv32_uart_available>
    2c2c:	b60502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2c30:	000035b7          	lui	a1,0x3
    2c34:	71458593          	addi	a1,a1,1812 # 3714 <__fini_array_end+0x2ac>
    2c38:	fff50537          	lui	a0,0xfff50
    2c3c:	2b8000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2c40:	b51ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c44:	fff50537          	lui	a0,0xfff50
    2c48:	1c4000ef          	jal	2e0c <neorv32_uart_available>
    2c4c:	b40502e3          	beqz	a0,2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2c50:	000035b7          	lui	a1,0x3
    2c54:	69c58593          	addi	a1,a1,1692 # 369c <__fini_array_end+0x234>
    2c58:	fff50537          	lui	a0,0xfff50
    2c5c:	298000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2c60:	b31ff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    2c64:	03000593          	li	a1,48
    2c68:	fff50537          	lui	a0,0xfff50
    2c6c:	02812c23          	sw	s0,56(sp)
    2c70:	270000ef          	jal	2ee0 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2c74:	07800593          	li	a1,120
    2c78:	fff50537          	lui	a0,0xfff50
    2c7c:	264000ef          	jal	2ee0 <neorv32_uart_putc>
    2c80:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    2c84:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2c88:	008957b3          	srl	a5,s2,s0
    2c8c:	00f7f793          	andi	a5,a5,15
    2c90:	02078793          	addi	a5,a5,32
    2c94:	002787b3          	add	a5,a5,sp
    2c98:	fec7c583          	lbu	a1,-20(a5)
    2c9c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2ca0:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2ca4:	23c000ef          	jal	2ee0 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2ca8:	ff3410e3          	bne	s0,s3,2c88 <__neorv32_rte_panic_halt+0x3bc>
    2cac:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2cb0:	00100993          	li	s3,1
    2cb4:	ae9ff06f          	j	279c <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    2cb8:	000045b7          	lui	a1,0x4
    2cbc:	80858593          	addi	a1,a1,-2040 # 3808 <__fini_array_end+0x3a0>
    2cc0:	fff50537          	lui	a0,0xfff50
    2cc4:	230000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2cc8:	b25ff06f          	j	27ec <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    2ccc:	03000593          	li	a1,48
    2cd0:	fff50537          	lui	a0,0xfff50
    2cd4:	02812c23          	sw	s0,56(sp)
    2cd8:	03512223          	sw	s5,36(sp)
    2cdc:	204000ef          	jal	2ee0 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2ce0:	07800593          	li	a1,120
    2ce4:	fff50537          	lui	a0,0xfff50
    2ce8:	1f8000ef          	jal	2ee0 <neorv32_uart_putc>
    2cec:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    2cf0:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2cf4:	008a57b3          	srl	a5,s4,s0
    2cf8:	00f7f793          	andi	a5,a5,15
    2cfc:	02078793          	addi	a5,a5,32
    2d00:	002787b3          	add	a5,a5,sp
    2d04:	fec7c583          	lbu	a1,-20(a5)
    2d08:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2d0c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2d10:	1d0000ef          	jal	2ee0 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2d14:	ff5410e3          	bne	s0,s5,2cf4 <__neorv32_rte_panic_halt+0x428>
    2d18:	03812403          	lw	s0,56(sp)
    2d1c:	02412a83          	lw	s5,36(sp)
    2d20:	ac1ff06f          	j	27e0 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    2d24:	000045b7          	lui	a1,0x4
    2d28:	80058593          	addi	a1,a1,-2048 # 3800 <__fini_array_end+0x398>
    2d2c:	fff50537          	lui	a0,0xfff50
    2d30:	1c4000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2d34:	a75ff06f          	j	27a8 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    2d38:	000045b7          	lui	a1,0x4
    2d3c:	82858593          	addi	a1,a1,-2008 # 3828 <__fini_array_end+0x3c0>
    2d40:	fff50537          	lui	a0,0xfff50
    2d44:	1b0000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2d48:	b85ff06f          	j	28cc <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    2d4c:	000045b7          	lui	a1,0x4
    2d50:	81058593          	addi	a1,a1,-2032 # 3810 <__fini_array_end+0x3a8>
    2d54:	fff50537          	lui	a0,0xfff50
    2d58:	19c000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2d5c:	b55ff06f          	j	28b0 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    2d60:	000035b7          	lui	a1,0x3
    2d64:	7ec58593          	addi	a1,a1,2028 # 37ec <__fini_array_end+0x384>
    2d68:	fff50537          	lui	a0,0xfff50
    2d6c:	188000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2d70:	9a5ff06f          	j	2714 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    2d74:	000035b7          	lui	a1,0x3
    2d78:	5b458593          	addi	a1,a1,1460 # 35b4 <__fini_array_end+0x14c>
    2d7c:	fff50537          	lui	a0,0xfff50
    2d80:	174000ef          	jal	2ef4 <neorv32_uart_puts>
}
    2d84:	a0dff06f          	j	2790 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2d88:	000035b7          	lui	a1,0x3
    2d8c:	59858593          	addi	a1,a1,1432 # 3598 <__fini_array_end+0x130>
    2d90:	fff50537          	lui	a0,0xfff50
    2d94:	160000ef          	jal	2ef4 <neorv32_uart_puts>
    2d98:	b7dff06f          	j	2914 <__neorv32_rte_panic_halt+0x48>

00002d9c <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2d9c:	000027b7          	lui	a5,0x2
    2da0:	80078793          	addi	a5,a5,-2048 # 1800 <run_conv_layer.constprop.0+0x2f8>
    2da4:	30079073          	csrw	mstatus,a5
    2da8:	00000793          	li	a5,0
    2dac:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    2db0:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    2db4:	04079063          	bnez	a5,2df4 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2db8:	000025b7          	lui	a1,0x2
    2dbc:	80006637          	lui	a2,0x80006
    2dc0:	5e458593          	addi	a1,a1,1508 # 25e4 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    2dc4:	00000713          	li	a4,0
    2dc8:	c6860613          	addi	a2,a2,-920 # 80005c68 <__neorv32_rte_vector_lut>
    2dcc:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2dd0:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2dd4:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2dd8:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2ddc:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2de0:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2de4:	00f607b3          	add	a5,a2,a5
    2de8:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    2dec:	00170713          	addi	a4,a4,1
    2df0:	fea710e3          	bne	a4,a0,2dd0 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    2df4:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    2df8:	000027b7          	lui	a5,0x2
    2dfc:	49878793          	addi	a5,a5,1176 # 2498 <__neorv32_rte_core>
    2e00:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2e04:	30579073          	csrw	mtvec,a5
}
    2e08:	00008067          	ret

00002e0c <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    2e0c:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    2e10:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    2e14:	02e50463          	beq	a0,a4,2e3c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    2e18:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    2e1c:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    2e20:	00e78463          	beq	a5,a4,2e28 <neorv32_uart_available+0x1c>
  }
}
    2e24:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    2e28:	fffe07b7          	lui	a5,0xfffe0
    2e2c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    2e30:	020007b7          	lui	a5,0x2000
    2e34:	00f57533          	and	a0,a0,a5
}
    2e38:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    2e3c:	fffe07b7          	lui	a5,0xfffe0
    2e40:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    2e44:	000207b7          	lui	a5,0x20
    2e48:	00f57533          	and	a0,a0,a5
    2e4c:	00008067          	ret

00002e50 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    2e50:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    2e54:	fffe07b7          	lui	a5,0xfffe0
    2e58:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    2e5c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    2e60:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    2e64:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    2e68:	00000693          	li	a3,0
    2e6c:	02f77c63          	bgeu	a4,a5,2ea4 <neorv32_uart_setup+0x54>
    2e70:	3ff00593          	li	a1,1023
    2e74:	0100006f          	j	2e84 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    2e78:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    2e7c:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    2e80:	00f5fe63          	bgeu	a1,a5,2e9c <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    2e84:	ffe68713          	addi	a4,a3,-2
    2e88:	ffd77713          	andi	a4,a4,-3
    2e8c:	fe0716e3          	bnez	a4,2e78 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    2e90:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    2e94:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    2e98:	fef5e6e3          	bltu	a1,a5,2e84 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    2e9c:	00369693          	slli	a3,a3,0x3
    2ea0:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2ea4:	fff78793          	addi	a5,a5,-1
    2ea8:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2eac:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2eb0:	00679793          	slli	a5,a5,0x6
    2eb4:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xc538>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2eb8:	00e67733          	and	a4,a2,a4
    2ebc:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2ec0:	00b7f7b3          	and	a5,a5,a1
    2ec4:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2ec8:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    2ecc:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2ed0:	00d50463          	beq	a0,a3,2ed8 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2ed4:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    2ed8:	00e52023          	sw	a4,0(a0)
}
    2edc:	00008067          	ret

00002ee0 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2ee0:	00052783          	lw	a5,0(a0)
    2ee4:	00c79713          	slli	a4,a5,0xc
    2ee8:	fe075ce3          	bgez	a4,2ee0 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2eec:	00b52223          	sw	a1,4(a0)
}
    2ef0:	00008067          	ret

00002ef4 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    2ef4:	0005c683          	lbu	a3,0(a1)
    2ef8:	00158613          	addi	a2,a1,1
    2efc:	02068663          	beqz	a3,2f28 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    2f00:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2f04:	00d00813          	li	a6,13
    if (c == '\n') {
    2f08:	02b68263          	beq	a3,a1,2f2c <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2f0c:	00052783          	lw	a5,0(a0)
    2f10:	00c79713          	slli	a4,a5,0xc
    2f14:	fe075ce3          	bgez	a4,2f0c <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2f18:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    2f1c:	00064683          	lbu	a3,0(a2)
    2f20:	00160613          	addi	a2,a2,1
    2f24:	fe0692e3          	bnez	a3,2f08 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    2f28:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2f2c:	00052783          	lw	a5,0(a0)
    2f30:	00c79713          	slli	a4,a5,0xc
    2f34:	fe075ce3          	bgez	a4,2f2c <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2f38:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2f3c:	fd1ff06f          	j	2f0c <neorv32_uart_puts+0x18>

00002f40 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    2f40:	fa010113          	addi	sp,sp,-96
    2f44:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    2f48:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    2f4c:	00012623          	sw	zero,12(sp)
    2f50:	00012823          	sw	zero,16(sp)
    2f54:	00012a23          	sw	zero,20(sp)
    2f58:	00012c23          	sw	zero,24(sp)
    2f5c:	00012e23          	sw	zero,28(sp)
    2f60:	02012023          	sw	zero,32(sp)
    2f64:	02012223          	sw	zero,36(sp)
    2f68:	02012423          	sw	zero,40(sp)
    2f6c:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    2f70:	0c070663          	beqz	a4,303c <neorv32_uart_vprintf+0xfc>
    2f74:	05212823          	sw	s2,80(sp)
    2f78:	05312623          	sw	s3,76(sp)
    2f7c:	00004937          	lui	s2,0x4
    2f80:	000049b7          	lui	s3,0x4
    2f84:	04812c23          	sw	s0,88(sp)
    2f88:	04912a23          	sw	s1,84(sp)
    2f8c:	05412423          	sw	s4,72(sp)
    2f90:	05512223          	sw	s5,68(sp)
    2f94:	00060813          	mv	a6,a2
    2f98:	05612023          	sw	s6,64(sp)
    2f9c:	03712e23          	sw	s7,60(sp)
    2fa0:	00050413          	mv	s0,a0
    2fa4:	00158613          	addi	a2,a1,1
    2fa8:	02500493          	li	s1,37
    2fac:	00a00a93          	li	s5,10
    2fb0:	98590913          	addi	s2,s2,-1659 # 3985 <_ctype_+0x1>
    2fb4:	00100a13          	li	s4,1
    2fb8:	92c98993          	addi	s3,s3,-1748 # 392c <__fini_array_end+0x4c4>
    if (c == '%') {
    2fbc:	2a971c63          	bne	a4,s1,3274 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    2fc0:	0015c783          	lbu	a5,1(a1)
    2fc4:	00258b13          	addi	s6,a1,2
    2fc8:	01278733          	add	a4,a5,s2
    2fcc:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    2fd0:	00377713          	andi	a4,a4,3
    2fd4:	09470c63          	beq	a4,s4,306c <neorv32_uart_vprintf+0x12c>
      switch (c) {
    2fd8:	02978063          	beq	a5,s1,2ff8 <neorv32_uart_vprintf+0xb8>
    2fdc:	f9d78713          	addi	a4,a5,-99
    2fe0:	01500693          	li	a3,21
    2fe4:	06e6e263          	bltu	a3,a4,3048 <neorv32_uart_vprintf+0x108>
    2fe8:	00271713          	slli	a4,a4,0x2
    2fec:	01370733          	add	a4,a4,s3
    2ff0:	00072703          	lw	a4,0(a4)
    2ff4:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2ff8:	00042783          	lw	a5,0(s0)
    2ffc:	00c79713          	slli	a4,a5,0xc
    3000:	fe075ce3          	bgez	a4,2ff8 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3004:	02500793          	li	a5,37
    3008:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    300c:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    3010:	0005c703          	lbu	a4,0(a1)
    3014:	00158613          	addi	a2,a1,1
    3018:	fa0712e3          	bnez	a4,2fbc <neorv32_uart_vprintf+0x7c>
    301c:	05812403          	lw	s0,88(sp)
    3020:	05412483          	lw	s1,84(sp)
    3024:	05012903          	lw	s2,80(sp)
    3028:	04c12983          	lw	s3,76(sp)
    302c:	04812a03          	lw	s4,72(sp)
    3030:	04412a83          	lw	s5,68(sp)
    3034:	04012b03          	lw	s6,64(sp)
    3038:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    303c:	05c12083          	lw	ra,92(sp)
    3040:	06010113          	addi	sp,sp,96
    3044:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3048:	00042703          	lw	a4,0(s0)
    304c:	00c71693          	slli	a3,a4,0xc
    3050:	fe06dce3          	bgez	a3,3048 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3054:	02500713          	li	a4,37
    3058:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    305c:	00042703          	lw	a4,0(s0)
    3060:	00c71693          	slli	a3,a4,0xc
    3064:	fe06dce3          	bgez	a3,305c <neorv32_uart_vprintf+0x11c>
    3068:	fa1ff06f          	j	3008 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    306c:	02078793          	addi	a5,a5,32
    3070:	0ff7f793          	zext.b	a5,a5
    3074:	f65ff06f          	j	2fd8 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    3078:	00082583          	lw	a1,0(a6)
    307c:	01000613          	li	a2,16
    3080:	00c10513          	addi	a0,sp,12
    3084:	00480b93          	addi	s7,a6,4
    3088:	b60ff0ef          	jal	23e8 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    308c:	00c10513          	addi	a0,sp,12
    3090:	34c000ef          	jal	33dc <strlen>
          while (i--) { // add leading zeros
    3094:	00700693          	li	a3,7
    3098:	00800793          	li	a5,8
    309c:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    30a0:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    30a4:	fff00613          	li	a2,-1
    30a8:	00f50e63          	beq	a0,a5,30c4 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    30ac:	00042783          	lw	a5,0(s0)
    30b0:	00c79713          	slli	a4,a5,0xc
    30b4:	fe075ce3          	bgez	a4,30ac <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    30b8:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    30bc:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    30c0:	fec696e3          	bne	a3,a2,30ac <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    30c4:	00c14683          	lbu	a3,12(sp)
    30c8:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    30cc:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    30d0:	00d00513          	li	a0,13
  while ((c = *s++)) {
    30d4:	02068263          	beqz	a3,30f8 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    30d8:	02b68663          	beq	a3,a1,3104 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    30dc:	00042783          	lw	a5,0(s0)
    30e0:	00c79713          	slli	a4,a5,0xc
    30e4:	fe075ce3          	bgez	a4,30dc <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    30e8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    30ec:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    30f0:	fff64683          	lbu	a3,-1(a2)
    30f4:	fe0692e3          	bnez	a3,30d8 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    30f8:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    30fc:	000b0593          	mv	a1,s6
    3100:	f11ff06f          	j	3010 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3104:	00042783          	lw	a5,0(s0)
    3108:	00c79713          	slli	a4,a5,0xc
    310c:	fe075ce3          	bgez	a4,3104 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3110:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3114:	fc9ff06f          	j	30dc <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    3118:	00082583          	lw	a1,0(a6)
    311c:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    3120:	1805c463          	bltz	a1,32a8 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    3124:	00a00613          	li	a2,10
    3128:	00c10513          	addi	a0,sp,12
    312c:	abcff0ef          	jal	23e8 <neorv32_aux_itoa>
  while ((c = *s++)) {
    3130:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    3134:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    3138:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    313c:	ec068ae3          	beqz	a3,3010 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    3140:	00a00593          	li	a1,10
  while ((c = *s++)) {
    3144:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3148:	00d00513          	li	a0,13
    if (c == '\n') {
    314c:	02b68263          	beq	a3,a1,3170 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3150:	00042783          	lw	a5,0(s0)
    3154:	00c79713          	slli	a4,a5,0xc
    3158:	fe075ce3          	bgez	a4,3150 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    315c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3160:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    3164:	fff64683          	lbu	a3,-1(a2)
    3168:	f80688e3          	beqz	a3,30f8 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    316c:	feb692e3          	bne	a3,a1,3150 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3170:	00042783          	lw	a5,0(s0)
    3174:	00c79713          	slli	a4,a5,0xc
    3178:	fe075ce3          	bgez	a4,3170 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    317c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3180:	fd1ff06f          	j	3150 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    3184:	00082683          	lw	a3,0(a6)
    3188:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    318c:	00042783          	lw	a5,0(s0)
    3190:	00c79713          	slli	a4,a5,0xc
    3194:	fe075ce3          	bgez	a4,318c <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3198:	0ff6f793          	zext.b	a5,a3
    319c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    31a0:	000b0593          	mv	a1,s6
}
    31a4:	e6dff06f          	j	3010 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    31a8:	00082583          	lw	a1,0(a6)
    31ac:	00a00613          	li	a2,10
    31b0:	00c10513          	addi	a0,sp,12
    31b4:	00480b93          	addi	s7,a6,4
    31b8:	a30ff0ef          	jal	23e8 <neorv32_aux_itoa>
  while ((c = *s++)) {
    31bc:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    31c0:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    31c4:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    31c8:	e40684e3          	beqz	a3,3010 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    31cc:	00a00593          	li	a1,10
  while ((c = *s++)) {
    31d0:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    31d4:	00d00513          	li	a0,13
    if (c == '\n') {
    31d8:	02b68263          	beq	a3,a1,31fc <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    31dc:	00042783          	lw	a5,0(s0)
    31e0:	00c79713          	slli	a4,a5,0xc
    31e4:	fe075ce3          	bgez	a4,31dc <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    31e8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    31ec:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    31f0:	fff64683          	lbu	a3,-1(a2)
    31f4:	f00682e3          	beqz	a3,30f8 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    31f8:	feb692e3          	bne	a3,a1,31dc <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    31fc:	00042783          	lw	a5,0(s0)
    3200:	00c79713          	slli	a4,a5,0xc
    3204:	fe075ce3          	bgez	a4,31fc <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3208:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    320c:	fd1ff06f          	j	31dc <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    3210:	00082503          	lw	a0,0(a6)
    3214:	00480893          	addi	a7,a6,4
    3218:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    321c:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    3220:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    3224:	00150513          	addi	a0,a0,1
    3228:	de0684e3          	beqz	a3,3010 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    322c:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3230:	00d00593          	li	a1,13
    if (c == '\n') {
    3234:	02c68663          	beq	a3,a2,3260 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3238:	00042783          	lw	a5,0(s0)
    323c:	00c79713          	slli	a4,a5,0xc
    3240:	fe075ce3          	bgez	a4,3238 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3244:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    3248:	00054683          	lbu	a3,0(a0)
    324c:	00150513          	addi	a0,a0,1
    3250:	fe0692e3          	bnez	a3,3234 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    3254:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    3258:	000b0593          	mv	a1,s6
    325c:	db5ff06f          	j	3010 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3260:	00042783          	lw	a5,0(s0)
    3264:	00c79713          	slli	a4,a5,0xc
    3268:	fe075ce3          	bgez	a4,3260 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    326c:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3270:	fc9ff06f          	j	3238 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    3274:	01570e63          	beq	a4,s5,3290 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3278:	00042783          	lw	a5,0(s0)
    327c:	00c79693          	slli	a3,a5,0xc
    3280:	fe06dce3          	bgez	a3,3278 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3284:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    3288:	00060593          	mv	a1,a2
}
    328c:	d85ff06f          	j	3010 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3290:	00042783          	lw	a5,0(s0)
    3294:	00c79693          	slli	a3,a5,0xc
    3298:	fe06dce3          	bgez	a3,3290 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    329c:	00d00793          	li	a5,13
    32a0:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    32a4:	fd5ff06f          	j	3278 <neorv32_uart_vprintf+0x338>
            n = -n;
    32a8:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    32ac:	00042783          	lw	a5,0(s0)
    32b0:	00c79713          	slli	a4,a5,0xc
    32b4:	fe075ce3          	bgez	a4,32ac <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    32b8:	02d00793          	li	a5,45
    32bc:	00f42223          	sw	a5,4(s0)
}
    32c0:	e65ff06f          	j	3124 <neorv32_uart_vprintf+0x1e4>

000032c4 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    32c4:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    32c8:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    32cc:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    32d0:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    32d4:	00112e23          	sw	ra,28(sp)
    32d8:	02d12623          	sw	a3,44(sp)
    32dc:	02e12823          	sw	a4,48(sp)
    32e0:	02f12a23          	sw	a5,52(sp)
    32e4:	03012c23          	sw	a6,56(sp)
    32e8:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    32ec:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    32f0:	c51ff0ef          	jal	2f40 <neorv32_uart_vprintf>
  va_end(args);
}
    32f4:	01c12083          	lw	ra,28(sp)
    32f8:	04010113          	addi	sp,sp,64
    32fc:	00008067          	ret

00003300 <memset>:
    3300:	00f00313          	li	t1,15
    3304:	00050713          	mv	a4,a0
    3308:	02c37e63          	bgeu	t1,a2,3344 <memset+0x44>
    330c:	00f77793          	andi	a5,a4,15
    3310:	0a079063          	bnez	a5,33b0 <memset+0xb0>
    3314:	08059263          	bnez	a1,3398 <memset+0x98>
    3318:	ff067693          	andi	a3,a2,-16
    331c:	00f67613          	andi	a2,a2,15
    3320:	00e686b3          	add	a3,a3,a4
    3324:	00b72023          	sw	a1,0(a4)
    3328:	00b72223          	sw	a1,4(a4)
    332c:	00b72423          	sw	a1,8(a4)
    3330:	00b72623          	sw	a1,12(a4)
    3334:	01070713          	addi	a4,a4,16
    3338:	fed766e3          	bltu	a4,a3,3324 <memset+0x24>
    333c:	00061463          	bnez	a2,3344 <memset+0x44>
    3340:	00008067          	ret
    3344:	40c306b3          	sub	a3,t1,a2
    3348:	00269693          	slli	a3,a3,0x2
    334c:	00000297          	auipc	t0,0x0
    3350:	005686b3          	add	a3,a3,t0
    3354:	00c68067          	jr	12(a3)
    3358:	00b70723          	sb	a1,14(a4)
    335c:	00b706a3          	sb	a1,13(a4)
    3360:	00b70623          	sb	a1,12(a4)
    3364:	00b705a3          	sb	a1,11(a4)
    3368:	00b70523          	sb	a1,10(a4)
    336c:	00b704a3          	sb	a1,9(a4)
    3370:	00b70423          	sb	a1,8(a4)
    3374:	00b703a3          	sb	a1,7(a4)
    3378:	00b70323          	sb	a1,6(a4)
    337c:	00b702a3          	sb	a1,5(a4)
    3380:	00b70223          	sb	a1,4(a4)
    3384:	00b701a3          	sb	a1,3(a4)
    3388:	00b70123          	sb	a1,2(a4)
    338c:	00b700a3          	sb	a1,1(a4)
    3390:	00b70023          	sb	a1,0(a4)
    3394:	00008067          	ret
    3398:	0ff5f593          	zext.b	a1,a1
    339c:	00859693          	slli	a3,a1,0x8
    33a0:	00d5e5b3          	or	a1,a1,a3
    33a4:	01059693          	slli	a3,a1,0x10
    33a8:	00d5e5b3          	or	a1,a1,a3
    33ac:	f6dff06f          	j	3318 <memset+0x18>
    33b0:	00279693          	slli	a3,a5,0x2
    33b4:	00000297          	auipc	t0,0x0
    33b8:	005686b3          	add	a3,a3,t0
    33bc:	00008293          	mv	t0,ra
    33c0:	fa0680e7          	jalr	-96(a3)
    33c4:	00028093          	mv	ra,t0
    33c8:	ff078793          	addi	a5,a5,-16
    33cc:	40f70733          	sub	a4,a4,a5
    33d0:	00f60633          	add	a2,a2,a5
    33d4:	f6c378e3          	bgeu	t1,a2,3344 <memset+0x44>
    33d8:	f3dff06f          	j	3314 <memset+0x14>

000033dc <strlen>:
    33dc:	00357793          	andi	a5,a0,3
    33e0:	00050713          	mv	a4,a0
    33e4:	04079c63          	bnez	a5,343c <strlen+0x60>
    33e8:	7f7f86b7          	lui	a3,0x7f7f8
    33ec:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    33f0:	fff00593          	li	a1,-1
    33f4:	00072603          	lw	a2,0(a4)
    33f8:	00470713          	addi	a4,a4,4
    33fc:	00d677b3          	and	a5,a2,a3
    3400:	00d787b3          	add	a5,a5,a3
    3404:	00c7e7b3          	or	a5,a5,a2
    3408:	00d7e7b3          	or	a5,a5,a3
    340c:	feb784e3          	beq	a5,a1,33f4 <strlen+0x18>
    3410:	ffc74683          	lbu	a3,-4(a4)
    3414:	40a707b3          	sub	a5,a4,a0
    3418:	04068463          	beqz	a3,3460 <strlen+0x84>
    341c:	ffd74683          	lbu	a3,-3(a4)
    3420:	02068c63          	beqz	a3,3458 <strlen+0x7c>
    3424:	ffe74503          	lbu	a0,-2(a4)
    3428:	00a03533          	snez	a0,a0
    342c:	00f50533          	add	a0,a0,a5
    3430:	ffe50513          	addi	a0,a0,-2
    3434:	00008067          	ret
    3438:	fa0688e3          	beqz	a3,33e8 <strlen+0xc>
    343c:	00074783          	lbu	a5,0(a4)
    3440:	00170713          	addi	a4,a4,1
    3444:	00377693          	andi	a3,a4,3
    3448:	fe0798e3          	bnez	a5,3438 <strlen+0x5c>
    344c:	40a70733          	sub	a4,a4,a0
    3450:	fff70513          	addi	a0,a4,-1
    3454:	00008067          	ret
    3458:	ffd78513          	addi	a0,a5,-3
    345c:	00008067          	ret
    3460:	ffc78513          	addi	a0,a5,-4
    3464:	00008067          	ret
