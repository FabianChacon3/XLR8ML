/* Comprehensive 10-test ISA -> CPU -> SoC ecosystem validation firmware for XLR8ML.
 * Runs directly on the final production RTL (experiments/afib_real_e2e/xlr8ml_axi_conv1d_target.vhd,
 * 100 MHz, NEORV32 6232d44c, RV32IM + Zicntr + Xcfu, CPU_FAST_MUL_EN=true, CPU_FAST_SHIFT_EN=true).
 *
 * All arithmetic golden values and FNV-1a signatures come from an external host Python oracle
 * (generate_oracle.py -> val_oracle.h + oracle_expected.json), eliminating circular self-checks.
 *
 * Tests:
 *   1. TEST_ISA_CSR           : misa, mxisa, marchid, mimpid, mcycle & minstret monotonicity
 *   2. TEST_RV32I_ALU_MEM     : ALU/shifts (0,1,31) + branches + lb/lbu/lh/lhu/lw/sb/sh/sw
 *   3. TEST_RV32M_MULDIV      : All 8 RV32M ops x 4 pairs + 6 spec edge cases vs host literals
 *   4. TEST_TRAPS_CPU         : Illegal instr (2), ecall (11), misaligned lw (4) + clean RTE recovery
 *   5. TEST_FENCE_ORDERING    : fence / fence.i ordering without traps or corruption
 *   6. TEST_CFU_DOT4          : Xcfu dot4 custom-0 (0x0b) across 8 INT8 edge vectors vs host literals
 *   7. TEST_AXI_SLVERR_TRAP   : Unmapped MMIO read/write (0xF00003FC) -> AXI SLVERR -> mcause 5/7
 *   8. TEST_SHARED_DMEM_GUARD : +Vec DMEM with 0xA5 canaries, 7-byte wstrb tail & SLVERR guards
 *   9. TEST_VEC_ADD_CFG       : REG_VEC_ADD_CFG (0x118) & VD_RES_MUL w/ real afib_real_e2e weights
 *  10. TEST_BUS_DETERMINISM   : Repeated +Vec DMEM & Conv1D Auto-Tile+WDMA cycles + golden FNV-1a
 */
#include <stdint.h>
#include <neorv32.h>
#include "val_oracle.h"

#define AFIB_BASE        UINT32_C(0xf0000000)
#define REG_START        (0x000 / 4)
#define REG_STATUS       (0x004 / 4)
#define REG_CYCLES       (0x008 / 4)
#define REG_SHAPE        (0x00c / 4)
#define REG_SPAD_IN      (0x010 / 4)
#define REG_SPAD_OUT     (0x014 / 4)
#define REG_LAYER_START  (0x018 / 4)
#define REG_SPAD_W       (0x01c / 4)
#define REG_VEC_ADD_CFG  (0x118 / 4)
#define REG_VDMEM_SRC_A  (0x120 / 4)
#define REG_VDMEM_SRC_B  (0x124 / 4)
#define REG_VDMEM_DST    (0x128 / 4)
#define REG_VDMEM_CTRL   (0x12c / 4)
#define REG_VDMEM_CYCLES (0x130 / 4)
#define REG_QBIAS        (0x400 / 4)
#define REG_QMULT        (0x440 / 4)
#define REG_QSHIFT       (0x480 / 4)
#define REG_QGLOB        (0x4c0 / 4)
#define REG_INVALID_OFF  (0x3fc / 4) /* unmapped -> AXI SLVERR */

static volatile uint32_t *const REGS = (volatile uint32_t *)(uintptr_t)AFIB_BASE;

static volatile uint32_t g_trap_count  = 0;
static volatile uint32_t g_last_mcause = 0;
static volatile uint32_t g_last_mtval  = 0;
static volatile uint32_t g_last_mepc   = 0;

static void generic_trap_handler(void) {
  g_trap_count++;
  g_last_mcause = neorv32_cpu_csr_read(CSR_MCAUSE);
  g_last_mtval  = neorv32_cpu_csr_read(CSR_MTVAL);
  g_last_mepc   = neorv32_cpu_csr_read(CSR_MEPC);
  /* neorv32_rte advances mepc past the faulting instruction automatically */
}

static inline uint32_t rd_mcycle(void) {
  return neorv32_cpu_csr_read(CSR_MCYCLE);
}

static inline uint32_t rd_minstret(void) {
  return neorv32_cpu_csr_read(CSR_MINSTRET);
}

static inline uint32_t fnv1a_update_u32(uint32_t h, uint32_t w) {
  h = (h ^ (w & 0xffU)) * UINT32_C(16777619);
  h = (h ^ ((w >> 8) & 0xffU)) * UINT32_C(16777619);
  h = (h ^ ((w >> 16) & 0xffU)) * UINT32_C(16777619);
  h = (h ^ ((w >> 24) & 0xffU)) * UINT32_C(16777619);
  return h;
}

static uint32_t fnv1a_bytes(const int8_t *data, uint32_t count) {
  uint32_t h = UINT32_C(2166136261);
  for (uint32_t i = 0; i < count; i++) {
    h = (h ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
  }
  return h;
}

static inline int32_t cfu_dot4(uint32_t a, uint32_t b) {
  int32_t result;
  __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
                    : "=r"(result) : "r"(a), "r"(b));
  return result;
}

static int8_t __attribute__((aligned(4))) buf_a[64];
static int8_t __attribute__((aligned(4))) buf_b[64];
static int8_t __attribute__((aligned(4))) buf_out[64];
static int8_t __attribute__((aligned(4))) buf_w[64];
static volatile uint8_t __attribute__((aligned(4))) mem_scratch[16];

static int wait_vdmem(void) {
  for (uint32_t i = 0; i < 4096; i++) {
    if (REGS[REG_VDMEM_CTRL] & 1U) return 0;
  }
  return -1;
}

static int wait_conv(void) {
  for (uint32_t i = 0; i < 16384; i++) {
    if (REGS[REG_STATUS] & 1U) return 0;
  }
  return -1;
}

static int test_isa_csr(void) {
  uint32_t misa    = neorv32_cpu_csr_read(CSR_MISA);
  uint32_t marchid = neorv32_cpu_csr_read(CSR_MARCHID);
  uint32_t mimpid  = neorv32_cpu_csr_read(CSR_MIMPID);
  uint32_t mxisa   = neorv32_cpu_csr_read(CSR_MXISA);
  int err = 0;

  if (((misa >> 30) & 3U) != 1U)           err |= 1;   /* RV32 */
  if (!(misa & (1U << 8)))                 err |= 2;   /* I */
  if (!(misa & (1U << 12)))                err |= 4;   /* M */
  if (!(misa & (1U << 23)))                err |= 8;   /* X */
  if (!(mxisa & (1U << CSR_MXISA_ZICNTR))) err |= 16;  /* Zicntr */
  if (!(mxisa & (1U << CSR_MXISA_XCFU)))   err |= 32;  /* Xcfu */

  uint32_t c0 = rd_mcycle();
  uint32_t c1 = rd_mcycle();
  uint32_t empty_cyc = c1 - c0;

  uint32_t i0 = rd_minstret();
  uint32_t acc = 0;
  c0 = rd_mcycle();
  for (volatile uint32_t k = 0; k < 32; k++) acc += k;
  c1 = rd_mcycle();
  uint32_t i1 = rd_minstret();
  uint32_t loop_cyc = c1 - c0;
  uint32_t loop_ins = i1 - i0;
  if (loop_cyc <= empty_cyc) err |= 64;
  if (loop_ins < 32U)        err |= 128;

  neorv32_uart0_printf("TEST_ISA_CSR,%s,misa=0x%x,mxisa=0x%x,marchid=0x%x,mimpid=0x%x,empty=%u,loop=%u,instret=%u,err=0x%x\n",
                       err == 0 ? "PASS" : "FAIL", misa, mxisa, marchid, mimpid, empty_cyc, loop_cyc, loop_ins, err);
  return err;
}

static int test_rv32i_alu_mem(void) {
  int err = 0;
  volatile int32_t  s_neg = -0x12345678;
  volatile uint32_t u_val = 0x87654321U;
  volatile uint32_t sh0 = 0U, sh1 = 1U, sh31 = 31U;
  volatile int32_t  a = 0x7fffffff, b = -1;

  if ((a + b) != 0x7ffffffe)                 err |= 1;
  if ((b - a) != (int32_t)0x80000000)        err |= 2;
  if ((b < a) != 1)                          err |= 4;
  if (((uint32_t)b > (uint32_t)a) != 1)      err |= 8;
  if ((u_val ^ 0xaaaaaaaaU) != 0x2dcfe98bU)  err |= 16;
  if ((u_val | 0x0f0f0f0fU) != 0x8f6f4f2fU)  err |= 32;
  if ((u_val & 0x0f0f0f0fU) != 0x07050301U)  err |= 64;

  if ((u_val << sh0)  != 0x87654321U)        err |= 128;
  if ((u_val << sh1)  != 0x0eca8642U)        err |= 256;
  if ((u_val << sh31) != 0x80000000U)        err |= 512;
  if ((u_val >> sh0)  != 0x87654321U)        err |= 1024;
  if ((u_val >> sh31) != 0x00000001U)        err |= 2048;
  if ((s_neg >> sh1)  != (int32_t)0xf6e5d4c4) err |= 4096;
  if ((s_neg >> sh31) != -1)                 err |= 8192;

  volatile uint32_t *wptr = (volatile uint32_t *)mem_scratch;
  wptr[0] = 0x807fff01U;
  volatile int8_t   *bptr_s = (volatile int8_t *)mem_scratch;
  volatile uint8_t  *bptr_u = (volatile uint8_t *)mem_scratch;
  volatile int16_t  *hptr_s = (volatile int16_t *)mem_scratch;
  volatile uint16_t *hptr_u = (volatile uint16_t *)mem_scratch;
  if (bptr_s[0] != 1 || bptr_s[1] != -1 || bptr_s[3] != -128) err |= 16384;
  if (bptr_u[1] != 0xffU || bptr_u[3] != 0x80U)               err |= 32768;
  if (hptr_s[0] != -255 || hptr_u[0] != 0xff01U)              err |= 65536;
  if (hptr_s[1] != (int16_t)0x807f || hptr_u[1] != 0x807fU)   err |= 131072;
  bptr_u[2] = 0x5aU;
  hptr_u[0] = 0x1234U;
  if (wptr[0] != 0x805a1234U)                                 err |= 262144;

  neorv32_uart0_printf("TEST_RV32I_ALU_MEM,%s,err=0x%x\n", err == 0 ? "PASS" : "FAIL", err);
  return err;
}

/* Non-circular RV32M test: every instruction is checked against host Python golden literals. */
static int test_rv32m_muldiv(void) {
  int err = 0;
  uint32_t h = UINT32_C(2166136261);

  for (uint32_t i = 0; i < ORACLE_RV32M_COUNT; i++) {
    volatile uint32_t sa = kOracleRv32m[i].sa;
    volatile uint32_t sb = kOracleRv32m[i].sb;
    volatile uint32_t ua = kOracleRv32m[i].ua;
    volatile uint32_t ub = kOracleRv32m[i].ub;
    uint32_t r_mul, r_mulh, r_mulhsu, r_mulhu, r_div, r_rem, r_divu, r_remu;

    __asm__ volatile ("mul    %0, %1, %2" : "=r"(r_mul)    : "r"(sa), "r"(sb));
    __asm__ volatile ("mulh   %0, %1, %2" : "=r"(r_mulh)   : "r"(sa), "r"(sb));
    __asm__ volatile ("mulhsu %0, %1, %2" : "=r"(r_mulhsu) : "r"(sa), "r"(ua));
    __asm__ volatile ("mulhu  %0, %1, %2" : "=r"(r_mulhu)  : "r"(ua), "r"(ub));
    __asm__ volatile ("div    %0, %1, %2" : "=r"(r_div)    : "r"(sa), "r"(sb));
    __asm__ volatile ("rem    %0, %1, %2" : "=r"(r_rem)    : "r"(sa), "r"(sb));
    __asm__ volatile ("divu   %0, %1, %2" : "=r"(r_divu)   : "r"(ua), "r"(ub));
    __asm__ volatile ("remu   %0, %1, %2" : "=r"(r_remu)   : "r"(ua), "r"(ub));

    if (r_mul    != kOracleRv32m[i].mul)    err |= (1 << 0);
    if (r_mulh   != kOracleRv32m[i].mulh)   err |= (1 << 1);
    if (r_mulhsu != kOracleRv32m[i].mulhsu) err |= (1 << 2);
    if (r_mulhu  != kOracleRv32m[i].mulhu)  err |= (1 << 3);
    if (r_div    != kOracleRv32m[i].div)    err |= (1 << 4);
    if (r_rem    != kOracleRv32m[i].rem)    err |= (1 << 5);
    if (r_divu   != kOracleRv32m[i].divu)   err |= (1 << 6);
    if (r_remu   != kOracleRv32m[i].remu)   err |= (1 << 7);

    h = fnv1a_update_u32(h, r_mul);
    h = fnv1a_update_u32(h, r_mulh);
    h = fnv1a_update_u32(h, r_mulhsu);
    h = fnv1a_update_u32(h, r_mulhu);
    h = fnv1a_update_u32(h, r_div);
    h = fnv1a_update_u32(h, r_rem);
    h = fnv1a_update_u32(h, r_divu);
    h = fnv1a_update_u32(h, r_remu);
  }

  /* RISC-V spec corner cases checked against host literals */
  volatile uint32_t vmin = UINT32_C(0x80000000), vm1 = UINT32_C(0xffffffff), v0 = 0U;
  volatile uint32_t s_a = kOracleRv32m[0].sa, u_a = kOracleRv32m[0].ua;
  uint32_t d_ovf, r_ovf, d_z, r_z, du_z, ru_z;
  __asm__ volatile ("div  %0, %1, %2" : "=r"(d_ovf) : "r"(vmin), "r"(vm1));
  __asm__ volatile ("rem  %0, %1, %2" : "=r"(r_ovf) : "r"(vmin), "r"(vm1));
  __asm__ volatile ("div  %0, %1, %2" : "=r"(d_z)   : "r"(s_a),  "r"(v0));
  __asm__ volatile ("rem  %0, %1, %2" : "=r"(r_z)   : "r"(s_a),  "r"(v0));
  __asm__ volatile ("divu %0, %1, %2" : "=r"(du_z)  : "r"(u_a),  "r"(v0));
  __asm__ volatile ("remu %0, %1, %2" : "=r"(ru_z)  : "r"(u_a),  "r"(v0));

  if (d_ovf != ORACLE_RV32M_EDGE_DIV_OVF || r_ovf != ORACLE_RV32M_EDGE_REM_OVF) err |= (1 << 8);
  if (d_z   != ORACLE_RV32M_EDGE_DIV_Z   || r_z   != ORACLE_RV32M_EDGE_REM_Z)   err |= (1 << 9);
  if (du_z  != ORACLE_RV32M_EDGE_DIVU_Z  || ru_z  != ORACLE_RV32M_EDGE_REMU_Z)  err |= (1 << 10);

  h = fnv1a_update_u32(h, d_ovf);
  h = fnv1a_update_u32(h, r_ovf);
  h = fnv1a_update_u32(h, d_z);
  h = fnv1a_update_u32(h, r_z);
  h = fnv1a_update_u32(h, du_z);
  h = fnv1a_update_u32(h, ru_z);
  if (h != ORACLE_RV32M_HASH) err |= (1 << 11);

  neorv32_uart0_printf("TEST_RV32M_MULDIV,%s,vecs=%u,ops=8,hash=0x%x,err=0x%x\n",
                       err == 0 ? "PASS" : "FAIL", ORACLE_RV32M_COUNT, h, err);
  return err;
}

static int test_traps_cpu(void) {
  int err = 0;
  g_trap_count = 0; g_last_mcause = 0;
  __asm__ volatile (".word 0x00000000");
  uint32_t t_ill = g_trap_count, c_ill = g_last_mcause;
  if (t_ill != 1 || c_ill != TRAP_CODE_I_ILLEGAL) err |= 1;

  g_trap_count = 0; g_last_mcause = 0;
  __asm__ volatile ("ecall");
  uint32_t t_ec = g_trap_count, c_ec = g_last_mcause;
  if (t_ec != 1 || c_ec != TRAP_CODE_MENV_CALL) err |= 2;

  g_trap_count = 0; g_last_mcause = 0;
  volatile uint32_t mis_addr = ((uint32_t)(uintptr_t)mem_scratch) + 1U;
  volatile uint32_t dummy;
  __asm__ volatile ("lw %0, 0(%1)" : "=r"(dummy) : "r"(mis_addr));
  (void)dummy;
  uint32_t t_ml = g_trap_count, c_ml = g_last_mcause;
  if (t_ml != 1 || c_ml != TRAP_CODE_L_MISALIGNED) err |= 4;

  neorv32_uart0_printf("TEST_TRAPS_CPU,%s,ill=%u/%u,ecall=%u/%u,misal_ld=%u/%u,err=0x%x\n",
                       err == 0 ? "PASS" : "FAIL",
                       t_ill, c_ill, t_ec, c_ec, t_ml, c_ml, err);
  return err;
}

static int test_fence_ordering(void) {
  int err = 0;
  volatile uint32_t *p = (volatile uint32_t *)mem_scratch;
  g_trap_count = 0;
  p[0] = 0x01234567U;
  __asm__ volatile ("fence rw, rw" ::: "memory");
  __asm__ volatile ("fence.i" ::: "memory");
  p[0] += 0x76543210U;
  __asm__ volatile ("fence rw, rw" ::: "memory");
  __asm__ volatile ("fence.i" ::: "memory");
  p[0] += 0x11111111U;
  if (p[0] != 0x88888888U || g_trap_count != 0) err |= 1;

  neorv32_uart0_printf("TEST_FENCE_ORDERING,%s,val=0x%x,traps=%u,err=0x%x\n",
                       err == 0 ? "PASS" : "FAIL", p[0], g_trap_count, err);
  return err;
}

static int test_cfu_dot4(void) {
  int err = 0;
  uint32_t h = UINT32_C(2166136261);
  for (uint32_t i = 0; i < ORACLE_CFU_COUNT; i++) {
    int32_t got = cfu_dot4(kOracleCfu[i].a, kOracleCfu[i].b);
    if (got != kOracleCfu[i].expected) err++;
    h = fnv1a_update_u32(h, (uint32_t)got);
  }
  if (h != ORACLE_CFU_HASH) err++;
  neorv32_uart0_printf("TEST_CFU_DOT4,%s,vectors=%u,hash=0x%x,errors=%d\n",
                       err == 0 ? "PASS" : "FAIL", ORACLE_CFU_COUNT, h, err);
  return err;
}

static int test_axi_slverr_trap(void) {
  int err = 0;
  g_trap_count = 0; g_last_mcause = 0; g_last_mtval = 0;
  volatile uint32_t dummy_rd = REGS[REG_INVALID_OFF];
  (void)dummy_rd;
  uint32_t rd_traps = g_trap_count, rd_cause = g_last_mcause, rd_tval = g_last_mtval;

  g_trap_count = 0; g_last_mcause = 0; g_last_mtval = 0;
  REGS[REG_INVALID_OFF] = UINT32_C(0xdeadbeef);
  uint32_t wr_traps = g_trap_count, wr_cause = g_last_mcause, wr_tval = g_last_mtval;

  if (rd_traps != 1 || rd_cause != TRAP_CODE_L_ACCESS || rd_tval != (AFIB_BASE + 0x3fcU)) err |= 1;
  if (wr_traps != 1 || wr_cause != TRAP_CODE_S_ACCESS || wr_tval != (AFIB_BASE + 0x3fcU)) err |= 2;

  (void)REGS[REG_STATUS];
  neorv32_uart0_printf("TEST_AXI_SLVERR_TRAP,%s,rd=%u/%u/0x%x,wr=%u/%u/0x%x,err=0x%x\n",
                       err == 0 ? "PASS" : "FAIL",
                       rd_traps, rd_cause, rd_tval, wr_traps, wr_cause, wr_tval, err);
  return err;
}

static int test_shared_dmem_guard(void) {
  int err = 0;
  for (int i = 0; i < 64; i++) {
    buf_a[i]   = (int8_t)((i * 17 - 60) & 0xff);
    buf_b[i]   = (int8_t)((i * 29 - 95) & 0xff);
    buf_out[i] = (int8_t)0xa5;
  }
  buf_a[0] = -128; buf_b[0] = -128;
  buf_a[1] =  127; buf_b[1] =  127;
  buf_a[6] = -100; buf_b[6] =  110;

  REGS[REG_VEC_ADD_CFG] = (59U << 8) | 69U; /* default weights */
  __asm__ volatile ("fence rw, rw" ::: "memory");
  REGS[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)buf_a;
  REGS[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)buf_b;
  REGS[REG_VDMEM_DST]   = (uint32_t)(uintptr_t)buf_out;
  REGS[REG_VDMEM_CTRL]  = (7U << 8) | 1U;
  if (wait_vdmem() != 0) err |= 1;
  __asm__ volatile ("fence rw, rw" ::: "memory");

  for (int i = 0; i < 7; i++) {
    if (buf_out[i] != kOracleGuardTail[i]) err |= 2;
  }
  for (int i = 7; i < 64; i++) {
    if ((uint8_t)buf_out[i] != 0xa5U) err |= 4;
  }
  uint32_t h = fnv1a_bytes(buf_out, 64);
  if (h != ORACLE_GUARD_HASH) err |= 32;

  g_trap_count = 0; g_last_mcause = 0;
  REGS[REG_VDMEM_SRC_A] = ((uint32_t)(uintptr_t)buf_a) + 1U;
  if (g_trap_count != 1 || g_last_mcause != TRAP_CODE_S_ACCESS) err |= 8;

  g_trap_count = 0; g_last_mcause = 0;
  REGS[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)buf_a;
  REGS[REG_VDMEM_CTRL]  = 1U;
  if (g_trap_count != 1 || g_last_mcause != TRAP_CODE_S_ACCESS) err |= 16;

  neorv32_uart0_printf("TEST_SHARED_DMEM_GUARD,%s,tail=7,canary_ok=%d,misalign_slverr=%d,zero_cnt_slverr=%d,hash=0x%x,err=0x%x\n",
                       err == 0 ? "PASS" : "FAIL",
                       (err & 4) == 0, (err & 8) == 0, (err & 16) == 0, h, err);
  return err;
}

/* Test #9: validates dynamic REG_VEC_ADD_CFG (0x118) + VD_RES_MUL pipeline from afib_real_e2e. */
static int test_vec_add_cfg(void) {
  int err = 0;
  uint32_t h = UINT32_C(2166136261);

  for (uint32_t i = 0; i < ORACLE_VEC_ADD_CFG_LEN; i++) {
    buf_a[i] = kOracleAddCfgInA[i];
    buf_b[i] = kOracleAddCfgInB[i];
  }
  for (uint32_t c = 0; c < ORACLE_VEC_ADD_CFG_CASES; c++) {
    uint32_t cfg = ((uint32_t)kOracleAddCfgWb[c] << 8) | (uint32_t)kOracleAddCfgWa[c];
    for (uint32_t i = 0; i < ORACLE_VEC_ADD_CFG_LEN; i++) buf_out[i] = (int8_t)0x5a;
    REGS[REG_VEC_ADD_CFG] = cfg;
    if ((REGS[REG_VEC_ADD_CFG] & 0xffffU) != cfg) err |= 1;

    __asm__ volatile ("fence rw, rw" ::: "memory");
    REGS[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)buf_a;
    REGS[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)buf_b;
    REGS[REG_VDMEM_DST]   = (uint32_t)(uintptr_t)buf_out;
    REGS[REG_VDMEM_CTRL]  = (ORACLE_VEC_ADD_CFG_LEN << 8) | 1U;
    if (wait_vdmem() != 0) err |= 2;
    __asm__ volatile ("fence rw, rw" ::: "memory");

    for (uint32_t i = 0; i < ORACLE_VEC_ADD_CFG_LEN; i++) {
      if (buf_out[i] != kOracleAddCfgOut[c][i]) err |= (4U << c);
      h = (h ^ (uint32_t)(uint8_t)buf_out[i]) * UINT32_C(16777619);
    }
  }
  if (h != ORACLE_VEC_ADD_CFG_HASH) err |= 16;

  /* Restore reset default weights (w_a=69, w_b=59) */
  REGS[REG_VEC_ADD_CFG] = (59U << 8) | 69U;

  neorv32_uart0_printf("TEST_VEC_ADD_CFG,%s,cases=%u,hash=0x%x,err=0x%x\n",
                       err == 0 ? "PASS" : "FAIL", ORACLE_VEC_ADD_CFG_CASES, h, err);
  return err;
}

static int run_vec_once(uint32_t count, uint32_t *cpu_cyc, uint32_t *rtl_cyc, uint32_t *out_hash) {
  for (uint32_t i = 0; i < count; i++) buf_out[i] = 0;
  __asm__ volatile ("fence rw, rw" ::: "memory");
  uint32_t t0 = rd_mcycle();
  REGS[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)buf_a;
  REGS[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)buf_b;
  REGS[REG_VDMEM_DST]   = (uint32_t)(uintptr_t)buf_out;
  REGS[REG_VDMEM_CTRL]  = (count << 8) | 1U;
  int rc = wait_vdmem();
  uint32_t t1 = rd_mcycle();
  __asm__ volatile ("fence rw, rw" ::: "memory");
  *cpu_cyc = t1 - t0;
  *rtl_cyc = REGS[REG_VDMEM_CYCLES];
  *out_hash = fnv1a_bytes(buf_out, count);
  return rc;
}

static int run_conv_once(uint32_t *cpu_cyc, uint32_t *rtl_cyc, uint32_t *out_hash) {
  for (uint32_t i = 0; i < 64; i++) buf_out[i] = 0;
  /* Correct bit layout: cin_log2[2:0]=0, cout_log2[5:3]=1, stride2[6]=0, kernel_m1[11:8]=15, len_in[23:12]=32 */
  REGS[REG_SHAPE]    = (0U) | (1U << 3) | (0U << 6) | (15U << 8) | (32U << 12);
  /* Full INT8 range [-128, 127], zero_point=0 */
  REGS[REG_QGLOB]    = ((uint32_t)(uint8_t)(-128) << 8) | (UINT32_C(127) << 16);
  REGS[REG_QBIAS+0]  = 0; REGS[REG_QBIAS+1] = 0;
  REGS[REG_QMULT+0]  = 0x40000000U; REGS[REG_QMULT+1] = 0x40000000U;
  REGS[REG_QSHIFT+0] = 0; REGS[REG_QSHIFT+1] = 0;
  REGS[REG_SPAD_IN]  = (uint32_t)(uintptr_t)buf_a;
  REGS[REG_SPAD_OUT] = (uint32_t)(uintptr_t)buf_out;
  REGS[REG_SPAD_W]   = (uint32_t)(uintptr_t)buf_w;
  __asm__ volatile ("fence rw, rw" ::: "memory");
  uint32_t t0 = rd_mcycle();
  REGS[REG_LAYER_START] = 0x0fU;
  int rc = wait_conv();
  uint32_t t1 = rd_mcycle();
  __asm__ volatile ("fence rw, rw" ::: "memory");
  *cpu_cyc = t1 - t0;
  *rtl_cyc = REGS[REG_CYCLES];
  *out_hash = fnv1a_bytes(buf_out, 64);
  return rc;
}

static int test_bus_determinism(void) {
  int err = 0;
  for (int i = 0; i < 64; i++) {
    buf_a[i] = (int8_t)(i - 32);
    buf_b[i] = (int8_t)(31 - i);
    buf_w[i] = (int8_t)((i % 7) - 3);
  }
  uint32_t v_cpu1 = 0, v_rtl1 = 0, v_cpu2 = 0, v_rtl2 = 0, v_h1 = 0, v_h2 = 0;
  uint32_t c_cpu1 = 0, c_rtl1 = 0, c_cpu2 = 0, c_rtl2 = 0, c_h1 = 0, c_h2 = 0;
  if (run_vec_once(64, &v_cpu1, &v_rtl1, &v_h1) != 0) err |= 1;
  if (run_vec_once(64, &v_cpu2, &v_rtl2, &v_h2) != 0) err |= 2;
  if (v_rtl1 != v_rtl2 || v_cpu1 != v_cpu2)           err |= 4;
  if (v_h1 != v_h2 || v_h1 != ORACLE_DET_VEC_HASH)    err |= 64;
  if (run_conv_once(&c_cpu1, &c_rtl1, &c_h1) != 0)    err |= 8;
  if (run_conv_once(&c_cpu2, &c_rtl2, &c_h2) != 0)    err |= 16;
  if (c_rtl1 != c_rtl2 || c_cpu1 != c_cpu2)           err |= 32;
  if (c_h1 != c_h2 || c_h1 != ORACLE_DET_CONV_HASH)   err |= 128;

  neorv32_uart0_printf("TEST_BUS_DETERMINISM,%s,vec_cpu=%u/%u,vec_rtl=%u/%u,vec_hash=0x%x,conv_cpu=%u/%u,conv_rtl=%u/%u,conv_hash=0x%x,err=0x%x\n",
                       err == 0 ? "PASS" : "FAIL",
                       v_cpu1, v_cpu2, v_rtl1, v_rtl2, v_h1,
                       c_cpu1, c_cpu2, c_rtl1, c_rtl2, c_h1, err);
  return err;
}

int main(void) {
  neorv32_rte_setup();
  neorv32_uart0_setup(19200, 0);

  neorv32_rte_handler_install(TRAP_CODE_I_ILLEGAL,    generic_trap_handler);
  neorv32_rte_handler_install(TRAP_CODE_L_MISALIGNED, generic_trap_handler);
  neorv32_rte_handler_install(TRAP_CODE_L_ACCESS,     generic_trap_handler);
  neorv32_rte_handler_install(TRAP_CODE_S_ACCESS,     generic_trap_handler);
  neorv32_rte_handler_install(TRAP_CODE_MENV_CALL,    generic_trap_handler);

  int fails = 0;
  neorv32_uart0_printf("START_ECOSYSTEM_VAL\n");
  if (test_isa_csr() != 0)           fails++;
  if (test_rv32i_alu_mem() != 0)     fails++;
  if (test_rv32m_muldiv() != 0)      fails++;
  if (test_traps_cpu() != 0)         fails++;
  if (test_fence_ordering() != 0)    fails++;
  if (test_cfu_dot4() != 0)          fails++;
  if (test_axi_slverr_trap() != 0)   fails++;
  if (test_shared_dmem_guard() != 0) fails++;
  if (test_vec_add_cfg() != 0)       fails++;
  if (test_bus_determinism() != 0)   fails++;
  neorv32_uart0_printf("END_ECOSYSTEM_VAL,fails=%d\n", fails);
  return fails;
}
