#include <stdint.h>
#include <neorv32.h>

// Focused fast gate-level post-route SDF verification image (~0.25 ms runtime @ 100 MHz, 1 Mbaud UART).
enum {
    REG_START       = 0x000 / 4,
    REG_STATUS      = 0x004 / 4,
    REG_SHAPE       = 0x00c / 4,
    REG_SPAD_IN     = 0x010 / 4,
    REG_SPAD_OUT    = 0x014 / 4,
    REG_LAYER_START = 0x018 / 4,
    REG_SPAD_W      = 0x01c / 4,
    REG_VEC_ADD_CFG = 0x118 / 4,
    REG_VDMEM_SRC_A = 0x120 / 4,
    REG_VDMEM_SRC_B = 0x124 / 4,
    REG_VDMEM_DST   = 0x128 / 4,
    REG_VDMEM_CTRL  = 0x12c / 4,
    REG_QBIAS       = 0x400 / 4,
    REG_QMULT       = 0x440 / 4,
    REG_QSHIFT      = 0x480 / 4,
    REG_QGLOB       = 0x4c0 / 4,
};

static uint32_t act_in[16];
static uint32_t act_out[16];
static uint32_t vec_a[8], vec_b[8], vec_o[8];
static uint32_t conv_w[16];

static uint32_t fnv1a_words(const uint32_t *w, uint32_t n) {
    uint32_t h = UINT32_C(2166136261);
    for (uint32_t i = 0; i < n; ++i) {
        for (uint32_t b = 0; b < 4U; ++b)
            h = (h ^ ((w[i] >> (8U * b)) & 0xFFU)) * UINT32_C(16777619);
    }
    return h;
}

static inline int32_t dot4(uint32_t a, uint32_t b) {
    int32_t r;
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2" : "=r"(r) : "r"(a), "r"(b));
    return r;
}

int main(void) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    neorv32_uart0_setup(5000000, 0); // 5 Mbaud for fast SDF gate-level UART decoding (~20 cycles/bit)

    int errs = 0;
    // 1. RV32M + Xcfu dot4
    volatile int32_t m1 = -12345, m2 = 6789;
    if (m1 * m2 != -83810205) ++errs;
    if (dot4(UINT32_C(0x0403fe01), UINT32_C(0x03ff0102)) != 9) ++errs;

    // 2. +Vec DMEM Residual Add with dynamic REG_VEC_ADD_CFG
    for (uint32_t i = 0; i < 8U; ++i) {
        vec_a[i] = UINT32_C(0x01020304) + i * UINT32_C(0x05050505);
        vec_b[i] = UINT32_C(0x10f020e0) ^ (i * UINT32_C(0x01020304));
    }
    regs[REG_VEC_ADD_CFG] = UINT32_C(0x00530037); // wa=55, wb=83
    __asm__ volatile ("fence" ::: "memory");
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)vec_a;
    regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)vec_b;
    regs[REG_VDMEM_DST]   = (uint32_t)(uintptr_t)vec_o;
    regs[REG_VDMEM_CTRL]  = 1U | (32U << 8);
    while ((regs[REG_VDMEM_CTRL] & 1U) == 0U) {}
    __asm__ volatile ("fence" ::: "memory");
    const uint32_t vh = fnv1a_words(vec_o, 8U);

    // 3. Conv1D AutoTile (L=32, 2->2, K=16) via shared DMEM Port B
    for (uint32_t i = 0; i < 16U; ++i) {
        act_in[i] = UINT32_C(0x030201ff) + i * UINT32_C(0x02010101);
        conv_w[i] = UINT32_C(0x01ff0203) ^ (i * UINT32_C(0x01010101));
    }
    regs[REG_SHAPE] = 1U | (1U << 3) | (15U << 8) | (32U << 12);
    regs[REG_QBIAS + 0] = 10; regs[REG_QMULT + 0] = INT32_C(0x40000000); regs[REG_QSHIFT + 0] = (uint32_t)(-6);
    regs[REG_QBIAS + 1] = -5; regs[REG_QMULT + 1] = INT32_C(0x40000000); regs[REG_QSHIFT + 1] = (uint32_t)(-6);
    regs[REG_QGLOB] = (UINT32_C(0x80) << 8) | (UINT32_C(127) << 16);
    __asm__ volatile ("fence" ::: "memory");
    regs[REG_SPAD_W]      = (uint32_t)(uintptr_t)conv_w;
    regs[REG_SPAD_IN]     = (uint32_t)(uintptr_t)act_in;
    regs[REG_SPAD_OUT]    = (uint32_t)(uintptr_t)act_out;
    regs[REG_LAYER_START] = 0x0fU;
    while ((regs[REG_STATUS] & 1U) == 0U) {}
    __asm__ volatile ("fence" ::: "memory");
    const uint32_t ch = fnv1a_words(act_out, 16U);

    // Emit short summary (1 Mbaud -> ~0.8 ms total)
    neorv32_uart0_printf("SDF_RES,err=%d,vh=%x,ch=%x\n", errs, vh, ch);
    if (errs == 0) {
        neorv32_uart0_printf("END_SDF_VAL_OK!\n");
    } else {
        neorv32_uart0_printf("END_SDF_VAL_ERR\n");
    }
    return errs;
}
