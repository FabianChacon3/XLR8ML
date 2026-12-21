#include <stdint.h>
#include <neorv32.h>
#include "har_real_model.h"

enum {
    MAX_ACT = 2048,
    MAX_W   = 1280,
    LANES   = 32,
    MAX_POLLS = 4096,

    REG_START  = 0x000 / 4,
    REG_STATUS = 0x004 / 4,
    REG_CYCLES = 0x008 / 4,
    REG_SHAPE  = 0x00c / 4,
    REG_RES    = 0x300 / 4,
    REG_QBIAS  = 0x400 / 4,
    REG_QMULT  = 0x440 / 4,
    REG_QSHIFT = 0x480 / 4,
    REG_QGLOB  = 0x4c0 / 4,
    REG_PUSH   = 0x800 / 4,
    REG_WEIGHT = 0x1000 / 4,
};

typedef union {
    int8_t bytes[MAX_ACT];
    uint32_t words[MAX_ACT / 4];
} act_t;

static act_t buf_a, buf_b, buf_sw;
static union {
    int8_t bytes[MAX_W];
    uint32_t words[MAX_W / 4];
} w_buf;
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

static __attribute__((noinline, noclone)) void copy_words(
    volatile uint32_t *dst, const uint32_t *src, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i) dst[i] = src[i];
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

static __attribute__((noinline)) void conv1d_sw_slice(
    const int8_t *in, const int8_t *w,
    const int32_t *qb, const int32_t *qm, const int32_t *qe,
    int8_t *out, uint32_t len_in, uint32_t kernel, uint32_t c_in, uint32_t c_out,
    uint32_t pos_start, uint32_t pos_end, int32_t clamp_min) {
    const int32_t pad_left = (int32_t)((kernel - 1U) >> 1);
    int32_t sums[16];
    for (uint32_t pos = pos_start; pos < pos_end; ++pos) {
        const int32_t first_in = (int32_t)pos - pad_left;
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
        const uint32_t end_tap = first_in + (int32_t)kernel > (int32_t)len_in
            ? (uint32_t)((int32_t)len_in - first_in) : kernel;
        for (uint32_t oc = 0; oc < c_out; ++oc) sums[oc] = 0;
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
            const int8_t *in_ptr = in + (uint32_t)(first_in + (int32_t)tap) * c_in;
            const int8_t *w_ptr = w + tap * c_in * c_out;
            for (uint32_t ic = 0; ic < c_in; ++ic) {
                const int32_t a = in_ptr[ic];
                const int8_t *wp = w_ptr + ic * c_out;
                for (uint32_t oc = 0; oc < c_out; ++oc) sums[oc] += a * wp[oc];
            }
        }
        for (uint32_t oc = 0; oc < c_out; ++oc)
            out[pos * c_out + oc] = requant_sample(sums[oc], qb[oc], qm[oc], qe[oc], clamp_min);
    }
}

static int conv1d_hw_mmio(
    volatile uint32_t *regs, const act_t *in, const int8_t *w_src,
    const int32_t *qb, const int32_t *qm, const int32_t *qe,
    act_t *out, uint32_t len_in, uint32_t kernel, uint32_t c_in, uint32_t c_out,
    int32_t clamp_min, uint32_t *core_cyc_out) {
    const uint32_t len_out = len_in;
    const uint32_t n_og = c_out / 2U;
    const uint32_t w_bytes = kernel * c_in * c_out;
    const uint32_t w_words = (w_bytes + 3U) >> 2;
    const uint32_t cin_l2 = log2_u32(c_in);
    const uint32_t cout_l2 = log2_u32(c_out);
    const uint32_t pad_left = (kernel - 1U) >> 1;

    load_bytes(w_buf.bytes, w_src, w_bytes);
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((kernel - 1U) << 8) | (len_in << 12);
    regs[REG_QGLOB] = ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);

    uint32_t pushed_steps = 0;
    *core_cyc_out = 0;
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
        int32_t need_end_s = (int32_t)(out_pos + LANES - 1U) - (int32_t)pad_left + (int32_t)kernel;
        if (need_end_s < 0) need_end_s = 0;
        uint32_t need_end = (uint32_t)need_end_s;
        if (need_end > len_in) need_end = len_in;
        if (pushed_steps < need_end) {
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
            const uint32_t nw = need_words - start_word;
            if (nw > 0U) copy_words(regs + REG_PUSH, in->words + start_word, nw);
            pushed_steps = (need_words << 2) / c_in;
        }

        const uint32_t valid = (len_out - out_pos < LANES) ? (len_out - out_pos) : LANES;
        const uint32_t res_words = (valid * 2U + 3U) >> 2;
        for (uint32_t og = 0; og < n_og; ++og) {
            const uint32_t c0 = og * 2U;
            regs[REG_QBIAS + 0]  = (uint32_t)qb[c0];
            regs[REG_QMULT + 0]  = (uint32_t)qm[c0];
            regs[REG_QSHIFT + 0] = (uint32_t)qe[c0];
            regs[REG_QBIAS + 1]  = (uint32_t)qb[c0 + 1U];
            regs[REG_QMULT + 1]  = (uint32_t)qm[c0 + 1U];
            regs[REG_QSHIFT + 1] = (uint32_t)qe[c0 + 1U];
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
            uint32_t polls = 0, st = 0;
            do { st = regs[REG_STATUS]; ++polls; } while ((st & 1U) == 0U && polls < MAX_POLLS);
            if ((st & 1U) == 0U) return 1;
            *core_cyc_out += regs[REG_CYCLES];

            for (uint32_t rw = 0; rw < res_words; ++rw) {
                const uint32_t packed = regs[REG_RES + rw];
                const uint32_t base_l = out_pos + rw * 2U;
                for (uint32_t s = 0; s < 2U; ++s) {
                    const uint32_t pos = base_l + s;
                    if (pos < out_pos + valid) {
                        out->bytes[pos * c_out + c0]      = (int8_t)(packed >> (16U * s));
                        out->bytes[pos * c_out + c0 + 1U] = (int8_t)(packed >> (16U * s + 8U));
                    }
                }
            }
        }
    }
    return 0;
}

static __attribute__((noinline)) void maxpool2_sw(const int8_t *in, int8_t *out, uint32_t len_in, uint32_t ch) {
    const uint32_t len_out = len_in >> 1;
    for (uint32_t t = 0; t < len_out; ++t) {
        const int8_t *a = in + (t * 2U) * ch;
        const int8_t *b = a + ch;
        int8_t *o = out + t * ch;
        for (uint32_t c = 0; c < ch; ++c) o[c] = (a[c] > b[c]) ? a[c] : b[c];
    }
}

static __attribute__((noinline)) void dense_sw(
    const int8_t *in, const int8_t *w,
    const int32_t *qb, const int32_t *qm, const int32_t *qe,
    int8_t *out, uint32_t n_in, uint32_t n_out, int32_t clamp_min) {
    for (uint32_t oc = 0; oc < n_out; ++oc) {
        const int8_t *wc = w + oc * n_in;
        int32_t s = 0;
        for (uint32_t i = 0; i < n_in; ++i) s += (int32_t)in[i] * (int32_t)wc[i];
        out[oc] = requant_sample(s, qb[oc], qm[oc], qe[oc], clamp_min);
    }
}

static __attribute__((noinline)) void dense_cfu_fc1(const uint32_t *in_w, int8_t *out) {
    for (uint32_t oc = 0; oc < HAR_FC1; ++oc) {
        const uint32_t *wc = kHarWf1Packed[oc];
        int32_t s = 0;
        for (uint32_t wi = 0; wi < 64U; ++wi) s += dot4(in_w[wi], wc[wi]);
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

    uint32_t conv_sw_errs = 0, logit_errs = 0, pred_ok = 0;

    for (uint32_t si = 0; si < HAR_N_SAMPLES; ++si) {
        load_bytes(buf_a.bytes, kHarInputs[si], 128U * 8U);

        uint32_t core1 = 0, core2 = 0, core3 = 0;
        uint32_t t0, hw1, hw2, hw3, pool_c = 0;

        // Conv1 (128, K=7, 8->16)
        t0 = cycle();
        if (conv1d_hw_mmio(regs, &buf_a, kHarW1, kHarB1, kHarM1, kHarE1, &buf_b, 128U, 7U, 8U, 16U, 0, &core1)) {
            neorv32_uart0_printf("HAR_ERR_TIMEOUT,conv1\n");
            return 1;
        }
        hw1 = cycle() - t0;

        if (si == 0U) {
            const uint32_t ts = cycle();
            conv1d_sw_slice(buf_a.bytes, kHarW1, kHarB1, kHarM1, kHarE1, buf_sw.bytes, 128U, 7U, 8U, 16U, 16U, 32U, 0);
            const uint32_t sw_c = cycle() - ts;
            uint32_t e = 0;
            for (uint32_t i = 16U * 16U; i < 32U * 16U; ++i)
                if (buf_b.bytes[i] != buf_sw.bytes[i]) ++e;
            conv_sw_errs += e;
            neorv32_uart0_printf("HAR_CONV_MEAS,conv1,128,7,8,16,16,%u,%u,%u,%u\n", sw_c, hw1, core1, e);
        }

        t0 = cycle();
        maxpool2_sw(buf_b.bytes, buf_a.bytes, 128U, 16U);
        pool_c += cycle() - t0;

        // Conv2 (64, K=5, 16->16)
        t0 = cycle();
        if (conv1d_hw_mmio(regs, &buf_a, kHarW2, kHarB2, kHarM2, kHarE2, &buf_b, 64U, 5U, 16U, 16U, 0, &core2)) {
            neorv32_uart0_printf("HAR_ERR_TIMEOUT,conv2\n");
            return 1;
        }
        hw2 = cycle() - t0;

        if (si == 0U) {
            const uint32_t ts = cycle();
            conv1d_sw_slice(buf_a.bytes, kHarW2, kHarB2, kHarM2, kHarE2, buf_sw.bytes, 64U, 5U, 16U, 16U, 16U, 32U, 0);
            const uint32_t sw_c = cycle() - ts;
            uint32_t e = 0;
            for (uint32_t i = 16U * 16U; i < 32U * 16U; ++i)
                if (buf_b.bytes[i] != buf_sw.bytes[i]) ++e;
            conv_sw_errs += e;
            neorv32_uart0_printf("HAR_CONV_MEAS,conv2,64,5,16,16,16,%u,%u,%u,%u\n", sw_c, hw2, core2, e);
        }

        t0 = cycle();
        maxpool2_sw(buf_b.bytes, buf_a.bytes, 64U, 16U);
        pool_c += cycle() - t0;

        // Conv3 (32, K=5, 16->16)
        t0 = cycle();
        if (conv1d_hw_mmio(regs, &buf_a, kHarW3, kHarB3, kHarM3, kHarE3, &buf_b, 32U, 5U, 16U, 16U, 0, &core3)) {
            neorv32_uart0_printf("HAR_ERR_TIMEOUT,conv3\n");
            return 1;
        }
        hw3 = cycle() - t0;

        if (si == 0U) {
            const uint32_t ts = cycle();
            conv1d_sw_slice(buf_a.bytes, kHarW3, kHarB3, kHarM3, kHarE3, buf_sw.bytes, 32U, 5U, 16U, 16U, 8U, 24U, 0);
            const uint32_t sw_c = cycle() - ts;
            uint32_t e = 0;
            for (uint32_t i = 8U * 16U; i < 24U * 16U; ++i)
                if (buf_b.bytes[i] != buf_sw.bytes[i]) ++e;
            conv_sw_errs += e;
            neorv32_uart0_printf("HAR_CONV_MEAS,conv3,32,5,16,16,16,%u,%u,%u,%u\n", sw_c, hw3, core3, e);
        }

        t0 = cycle();
        maxpool2_sw(buf_b.bytes, buf_a.bytes, 32U, 16U); // output: 16 * 16 = 256 B
        pool_c += cycle() - t0;

        // Mode 1: Dense SW
        int8_t o_sw[6], o_cfu[6];
        t0 = cycle();
        dense_sw(buf_a.bytes, kHarWf1, kHarBf1, kHarMf1, kHarEf1, fc1_out.bytes, 256U, 32U, 0);
        dense_sw(fc1_out.bytes, kHarWf2, kHarBf2, kHarMf2, kHarEf2, o_sw, 32U, 6U, -128);
        const uint32_t dense_sw_c = cycle() - t0;

        // Mode 2: Dense Xcfu dot4
        t0 = cycle();
        dense_cfu_fc1(buf_a.words, fc1_out.bytes);
        dense_cfu_fc2(fc1_out.words, o_cfu);
        const uint32_t dense_cfu_c = cycle() - t0;

        uint32_t errs = 0;
        for (uint32_t c = 0; c < 6U; ++c) {
            if (o_sw[c] != kHarGoldenLogits[si][c]) ++errs;
            if (o_cfu[c] != kHarGoldenLogits[si][c]) ++errs;
        }
        logit_errs += errs;
        const uint32_t pred = argmax6(o_cfu);
        if (pred == (uint32_t)kHarLabels[si]) ++pred_ok;

        const uint32_t conv_hw = hw1 + hw2 + hw3;
        const uint32_t core_tot = core1 + core2 + core3;
        const uint32_t e2e_dsw = conv_hw + pool_c + dense_sw_c;
        const uint32_t e2e_dcfu = conv_hw + pool_c + dense_cfu_c;

        neorv32_uart0_printf("HAR_SAMPLE,%u,%s,%u,%u,%u,%u,%u,%u,%u,%u,%d,%u,%u\n",
            si, kHarClassNames[si], conv_hw, core_tot, pool_c, dense_sw_c, dense_cfu_c,
            e2e_dsw, e2e_dcfu, pred, (int)kHarLabels[si], errs,
            (uint32_t)(o_cfu[pred] & 0xFF));
    }

    neorv32_uart0_printf("HAR_SUMMARY,samples=%u,conv_sw_errors=%u,logit_errors=%u,pred_correct=%u\n",
        (uint32_t)HAR_N_SAMPLES, conv_sw_errs, logit_errs, pred_ok);
    neorv32_uart0_printf("END_HAR\n");
    return (conv_sw_errs != 0U || logit_errs != 0U || pred_ok != HAR_N_SAMPLES);
}
