#include <stdint.h>
#include <neorv32.h>
#include "har_real_model.h"

enum {
    MAX_ACT = 2048,
    MAX_W   = 1280,
    MAX_LAYER_POLLS = 16384,

    REG_STATUS      = 0x004 / 4,
    REG_SHAPE       = 0x00c / 4,
    REG_SPAD_IN     = 0x010 / 4,
    REG_SPAD_OUT    = 0x014 / 4,
    REG_LAYER_START = 0x018 / 4,
    REG_SPAD_W      = 0x01c / 4,
    REG_VDMEM_SRC_A = 0x120 / 4,
    REG_VDMEM_DST   = 0x128 / 4,
    REG_VDMEM_CTRL  = 0x12c / 4,
    REG_QBIAS       = 0x400 / 4,
    REG_QMULT       = 0x440 / 4,
    REG_QSHIFT      = 0x480 / 4,
    REG_QGLOB       = 0x4c0 / 4,
};

typedef union {
    int8_t bytes[MAX_ACT];
    uint32_t words[MAX_ACT / 4];
} act_t;

static act_t buf_a, buf_b;
static union {
    int8_t bytes[MAX_W];
    uint32_t words[MAX_W / 4];
} dmem_w;
static union {
    int8_t bytes[32];
    uint32_t words[8];
} fc1_out;

static inline uint32_t cycle(void) {
    uint32_t v;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(v) : : "memory");
    return v;
}

static inline int32_t dot4(uint32_t a, uint32_t b) {
    int32_t r;
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2" : "=r"(r) : "r"(a), "r"(b));
    return r;
}

static uint32_t log2_u32(uint32_t v) {
    uint32_t r = 0;
    while ((1U << r) < v) ++r;
    return r;
}

static void load_bytes(int8_t *dst, const int8_t *src, uint32_t n) {
    for (uint32_t i = 0; i < n; ++i) dst[i] = src[i];
}

static inline int8_t requant_sample(int32_t raw, int32_t bias, int32_t mult, int32_t exp, int32_t clamp_min) {
    int32_t corrected = raw + bias;
    uint32_t rshift = 0U;
    if (exp > 0) corrected = (int32_t)((uint32_t)corrected << exp);
    else rshift = (uint32_t)(-exp);
    const int64_t product = (int64_t)corrected * (int64_t)mult;
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    int32_t q;
    if (rshift > 0U) {
        const uint32_t mask = (UINT32_C(1) << rshift) - 1U;
        const uint32_t thr = (mask >> 1) + (uint32_t)(high < 0);
        q = (high >> rshift) + (int32_t)(((uint32_t)high & mask) > thr);
    } else {
        q = high;
    }
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
}

static int conv1d_hw_autotile(
    volatile uint32_t *regs, const act_t *in, const int8_t *w_src,
    const int32_t *qb, const int32_t *qm, const int32_t *qe,
    act_t *out, uint32_t len_in, uint32_t kernel, uint32_t c_in, uint32_t c_out,
    int32_t clamp_min) {
    const uint32_t w_bytes = kernel * c_in * c_out;
    load_bytes(dmem_w.bytes, w_src, w_bytes);
    const uint32_t cin_l2 = log2_u32(c_in);
    const uint32_t cout_l2 = log2_u32(c_out);

    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((kernel - 1U) << 8) | (len_in << 12);
    for (uint32_t c = 0; c < c_out; ++c) {
        regs[REG_QBIAS + c]  = (uint32_t)qb[c];
        regs[REG_QMULT + c]  = (uint32_t)qm[c];
        regs[REG_QSHIFT + c] = (uint32_t)qe[c];
    }
    regs[REG_QGLOB] = ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    __asm__ volatile ("fence" ::: "memory");
    regs[REG_SPAD_W]   = (uint32_t)(uintptr_t)dmem_w.words;
    regs[REG_SPAD_IN]  = (uint32_t)(uintptr_t)in;
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
    regs[REG_LAYER_START] = 0x0fU;
    uint32_t polls = 0, st = 0;
    do { st = regs[REG_STATUS]; ++polls; } while ((st & 1U) == 0U && polls < MAX_LAYER_POLLS);
    __asm__ volatile ("fence" ::: "memory");
    return (st & 1U) == 0U;
}

static void maxpool2_hw(volatile uint32_t *regs, const act_t *in, act_t *out, uint32_t len_in, uint32_t ch) {
    __asm__ volatile ("fence" ::: "memory");
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)in;
    regs[REG_VDMEM_DST]   = (uint32_t)(uintptr_t)out;
    regs[REG_VDMEM_CTRL]  = 2U | (1U << 3) | (log2_u32(ch) << 4) | (len_in << 8);
    uint32_t polls = 0, st = 0;
    do { st = regs[REG_VDMEM_CTRL]; ++polls; } while ((st & 1U) == 0U && polls < MAX_LAYER_POLLS);
    __asm__ volatile ("fence" ::: "memory");
}

static __attribute__((noinline)) void dense_cfu_fc1(const uint32_t *in_w, int8_t *out) {
    for (uint32_t oc = 0; oc < HAR_FC1; ++oc) {
        const uint32_t *wc = kHarWf1Packed[oc];
        int32_t s = 0;
        uint32_t wi = 0;
        for (; wi + 3U < 64U; wi += 4U) {
            s += dot4(in_w[wi], wc[wi]) + dot4(in_w[wi+1U], wc[wi+1U]) +
                 dot4(in_w[wi+2U], wc[wi+2U]) + dot4(in_w[wi+3U], wc[wi+3U]);
        }
        out[oc] = requant_sample(s, kHarBf1[oc], kHarMf1[oc], kHarEf1[oc], 0);
    }
}

static __attribute__((noinline)) void dense_cfu_fc2(const uint32_t *in_w, int8_t *out) {
    for (uint32_t oc = 0; oc < HAR_FC2; ++oc) {
        const uint32_t *wc = kHarWf2Packed[oc];
        int32_t s = 0;
        for (uint32_t wi = 0; wi < 8U; ++wi) s += dot4(in_w[wi], wc[wi]);
        out[oc] = requant_sample(s, kHarBf2[oc], kHarMf2[oc], kHarEf2[oc], -128);
    }
}

static uint32_t argmax6(const int8_t *x) {
    uint32_t bi = 0;
    for (uint32_t i = 1; i < 6U; ++i)
        if (x[i] > x[bi]) bi = i;
    return bi;
}

int main(void) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    neorv32_uart0_setup(19200, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);

    uint32_t logit_errs = 0, pred_ok = 0;
    for (uint32_t si = 0; si < HAR_N_SAMPLES; ++si) {
        load_bytes(buf_a.bytes, kHarInputs[si], 128U * 8U);

        uint32_t t0, hw1, hw2, hw3, pool_c = 0, dense_c = 0;

        t0 = cycle();
        if (conv1d_hw_autotile(regs, &buf_a, kHarW1, kHarB1, kHarM1, kHarE1, &buf_b, 128U, 7U, 8U, 16U, 0)) {
            neorv32_uart0_printf("HAR_AT_ERR,conv1\n"); return 1;
        }
        hw1 = cycle() - t0;

        t0 = cycle();
        maxpool2_hw(regs, &buf_b, &buf_a, 128U, 16U);
        pool_c += cycle() - t0;

        t0 = cycle();
        if (conv1d_hw_autotile(regs, &buf_a, kHarW2, kHarB2, kHarM2, kHarE2, &buf_b, 64U, 5U, 16U, 16U, 0)) {
            neorv32_uart0_printf("HAR_AT_ERR,conv2\n"); return 1;
        }
        hw2 = cycle() - t0;

        t0 = cycle();
        maxpool2_hw(regs, &buf_b, &buf_a, 64U, 16U);
        pool_c += cycle() - t0;

        t0 = cycle();
        if (conv1d_hw_autotile(regs, &buf_a, kHarW3, kHarB3, kHarM3, kHarE3, &buf_b, 32U, 5U, 16U, 16U, 0)) {
            neorv32_uart0_printf("HAR_AT_ERR,conv3\n"); return 1;
        }
        hw3 = cycle() - t0;

        t0 = cycle();
        maxpool2_hw(regs, &buf_b, &buf_a, 32U, 16U);
        pool_c += cycle() - t0;

        int8_t o_cfu[6];
        t0 = cycle();
        dense_cfu_fc1(buf_a.words, fc1_out.bytes);
        dense_cfu_fc2(fc1_out.words, o_cfu);
        dense_c = cycle() - t0;

        uint32_t errs = 0;
        for (uint32_t c = 0; c < 6U; ++c) {
            if (o_cfu[c] != kHarGoldenLogits[si][c]) ++errs;
        }
        logit_errs += errs;
        const uint32_t pred = argmax6(o_cfu);
        if (pred == (uint32_t)kHarLabels[si]) ++pred_ok;

        const uint32_t conv_tot = hw1 + hw2 + hw3;
        const uint32_t e2e_tot = conv_tot + pool_c + dense_c;
        neorv32_uart0_printf("HAR_AT_SAMPLE,%u,%s,%u,%u,%u,%u,%u,%u,%u,%u,%d,%u\n",
            si, kHarClassNames[si], hw1, hw2, hw3, conv_tot, pool_c, dense_c, e2e_tot,
            pred, (int)kHarLabels[si], errs);
    }
    neorv32_uart0_printf("HAR_AT_SUMMARY,samples=%u,logit_errors=%u,pred_correct=%u\n",
        (uint32_t)HAR_N_SAMPLES, logit_errs, pred_ok);
    neorv32_uart0_printf("END_HAR_AT\n");
    return (logit_errs != 0U || pred_ok != HAR_N_SAMPLES);
}
