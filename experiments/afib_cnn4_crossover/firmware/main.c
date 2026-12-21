#include <stdint.h>
#include <neorv32.h>

enum {
    KERNEL = 16,
    PAD_LEFT = 7,
    MAX_ACT = 4100,
    MAX_W = 4096,    // 16 * 16 * 16 bytes max for CNN4
    LANES = 32,
    OUT_CH = 2,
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

static act_t buf_in, buf_sw, buf_hw;
static union {
    int8_t bytes[MAX_W];
    uint32_t words[MAX_W / 4];
} w_buf;

static int32_t q_bias[16];
static int32_t q_mult[16];
static int32_t q_exp[16];
static uint32_t dense_w_packed[3][260];

static inline uint32_t cycle(void) {
    uint32_t v;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(v) : : "memory");
    return v;
}

static inline uint32_t lcg_u32(uint32_t *st) {
    *st = UINT32_C(1664525) * *st + UINT32_C(1013904223);
    return *st;
}

static void fill_i8(int8_t *dst, uint32_t n, uint32_t *st) {
    for (uint32_t i = 0; i < n; ++i)
        dst[i] = (int8_t)((int32_t)(lcg_u32(st) >> 24) - 128);
}

static void fill_qparams(uint32_t ch, uint32_t *st) {
    for (uint32_t c = 0; c < ch; ++c) {
        q_bias[c] = (int32_t)(lcg_u32(st) >> 20) - 2048;
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(st) & UINT32_C(0x3fffffff));
        q_exp[c]  = -(int32_t)(5U + ((lcg_u32(st) >> 24) & 7U));
    }
}

static inline int8_t requant_sample(int32_t raw, uint32_t ch, int32_t clamp_min) {
    int32_t corrected = raw + q_bias[ch];
    uint32_t rshift = 0U;
    if (q_exp[ch] > 0) corrected = (int32_t)((uint32_t)corrected << q_exp[ch]);
    else rshift = (uint32_t)(-q_exp[ch]);
    const int64_t product = (int64_t)corrected * (int64_t)q_mult[ch];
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

static uint32_t log2_u32(uint32_t v) {
    uint32_t r = 0;
    while ((1U << r) < v) ++r;
    return r;
}

static __attribute__((noinline)) void conv1d_sw_slice(
    const int8_t *in, const int8_t *w, int8_t *out,
    uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride,
    uint32_t pos_start, uint32_t pos_end, int32_t clamp_min) {
    int32_t sums[16];
    for (uint32_t pos = pos_start; pos < pos_end; ++pos) {
        const int32_t first_in = (int32_t)(pos * stride) - PAD_LEFT;
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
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
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
    }
}

static __attribute__((noinline, noclone)) void copy_words(
    volatile uint32_t *dst, const uint32_t *src, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i) dst[i] = src[i];
}

static int conv1d_hw_mmio(
    volatile uint32_t *regs, const act_t *in, const uint32_t *w_words_ptr, act_t *out,
    uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride, int32_t clamp_min,
    uint32_t *cfg_cyc, uint32_t *push_cyc, uint32_t *run_cyc, uint32_t *core_cyc,
    uint32_t *read_cyc) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t n_og = c_out / 2U;
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
    const uint32_t cin_l2 = log2_u32(c_in);
    const uint32_t cout_l2 = log2_u32(c_out);

    *cfg_cyc = 0; *push_cyc = 0; *run_cyc = 0; *core_cyc = 0; *read_cyc = 0;

    const uint32_t t0 = cycle();
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
    regs[REG_QGLOB] = ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    copy_words(regs + REG_WEIGHT, w_words_ptr, w_words);
    *cfg_cyc = cycle() - t0;

    uint32_t pushed_steps = 0;
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
        const uint32_t tp0 = cycle();
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
        if (need_end > len_in) need_end = len_in;
        if (pushed_steps < need_end) {
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
            const uint32_t nw = need_words - start_word;
            if (nw > 0U) copy_words(regs + REG_PUSH, in->words + start_word, nw);
            pushed_steps = (need_words << 2) / c_in;
        }
        *push_cyc += cycle() - tp0;

        const uint32_t valid = (len_out - out_pos < LANES) ? (len_out - out_pos) : LANES;
        const uint32_t res_words = (valid * 2U + 3U) >> 2;
        for (uint32_t og = 0; og < n_og; ++og) {
            const uint32_t tr0 = cycle();
            const uint32_t c0 = og * 2U;
            regs[REG_QBIAS + 0]  = (uint32_t)q_bias[c0];
            regs[REG_QMULT + 0]  = (uint32_t)q_mult[c0];
            regs[REG_QSHIFT + 0] = (uint32_t)q_exp[c0];
            regs[REG_QBIAS + 1]  = (uint32_t)q_bias[c0 + 1U];
            regs[REG_QMULT + 1]  = (uint32_t)q_mult[c0 + 1U];
            regs[REG_QSHIFT + 1] = (uint32_t)q_exp[c0 + 1U];
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
            uint32_t polls = 0, st = 0;
            do { st = regs[REG_STATUS]; ++polls; } while ((st & 1U) == 0U && polls < MAX_POLLS);
            if ((st & 1U) == 0U) return 1;
            const uint32_t tr1 = cycle();
            *run_cyc += tr1 - tr0;
            *core_cyc += regs[REG_CYCLES];

            const uint32_t td0 = cycle();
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
            *read_cyc += cycle() - td0;
        }
    }
    return 0;
}

static inline int32_t dot4(uint32_t a, uint32_t b) {
    int32_t r;
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2" : "=r"(r) : "r"(a), "r"(b));
    return r;
}

static __attribute__((noinline)) void dense_3_sw(const int8_t *in, const int8_t *w, int8_t *out, uint32_t n) {
    for (uint32_t c = 0; c < 3U; ++c) {
        int32_t s = 0;
        const int8_t *wc = w + c * n;
        for (uint32_t i = 0; i < n; ++i) s += (int32_t)in[i] * (int32_t)wc[i];
        out[c] = requant_sample(s, c, -128);
    }
}

static __attribute__((noinline)) void dense_3_cfu(const uint32_t *in_w, const uint32_t w_p[3][260], int8_t *out, uint32_t n) {
    const uint32_t fw = n >> 2;
    const uint32_t rem = n & 3U;
    for (uint32_t c = 0; c < 3U; ++c) {
        int32_t s = 0;
        const uint32_t *wc = w_p[c];
        for (uint32_t wi = 0; wi < fw; ++wi) s += dot4(in_w[wi], wc[wi]);
        if (rem) {
            const uint32_t mask = (rem == 1U) ? 0xFFU : (rem == 2U) ? 0xFFFFU : 0xFFFFFFU;
            s += dot4(in_w[fw] & mask, wc[fw]);
        }
        out[c] = requant_sample(s, c, -128);
    }
}

typedef struct {
    const char *group;
    uint32_t len_in, c_in, c_out, stride;
    uint32_t sw_steps; // 0 = full layer
} conv_case_t;

int main(void) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    neorv32_uart0_setup(19200, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);

    static const conv_case_t cases[] = {
        // Calibracion (CNN1)
        {"cnn1", 2049, 1, 2, 1, 32},
        {"cnn1", 2049, 2, 2, 1, 32},
        {"cnn1", 2049, 2, 2, 2, 32},
        {"cnn1", 1025, 2, 2, 1, 32},
        {"cnn1",  513, 2, 2, 1, 32},
        // Validacion fuera de muestra (CNN4 multicanal)
        {"cnn4",  513, 2, 4, 1, 32},
        {"cnn4",  257, 4, 4, 1, 32},
        {"cnn4",  257, 4, 8, 1, 32},
        {"cnn4",  129, 8, 8, 1, 16},
        {"cnn4",  129, 8, 16, 1, 16},
        {"cnn4",  129, 16, 16, 1, 8},
        // Frontera pequena (donde SW compite/gana)
        {"small",   8, 2, 2, 1, 0},
        {"small",  16, 2, 2, 1, 0},
        {"small",  32, 2, 2, 1, 0},
        {"small",  16, 4, 4, 1, 0},
        {"small",  32, 8, 8, 1, 0},
    };
    const uint32_t n_cases = sizeof(cases) / sizeof(cases[0]);
    uint32_t rng = UINT32_C(0x20261219);
    uint32_t total_err = 0;

#ifndef CASE_START
#define CASE_START 0
#endif

    for (uint32_t i = CASE_START; i < n_cases; ++i) {
        const conv_case_t *cs = &cases[i];
        const uint32_t len_out = (cs->len_in + cs->stride - 1U) / cs->stride;
        const uint32_t in_bytes = cs->len_in * cs->c_in;
        const uint32_t w_bytes = KERNEL * cs->c_in * cs->c_out;
        fill_i8(buf_in.bytes, in_bytes, &rng);
        fill_i8(w_buf.bytes, w_bytes, &rng);
        fill_qparams(cs->c_out, &rng);

        // Medir HW MMIO en la capa COMPLETA
        uint32_t cfg_c = 0, push_c = 0, run_c = 0, core_c = 0, read_c = 0;
        const uint32_t th0 = cycle();
        if (conv1d_hw_mmio(regs, &buf_in, w_buf.words, &buf_hw, cs->len_in, cs->c_in, cs->c_out, cs->stride, -128,
                           &cfg_c, &push_c, &run_c, &core_c, &read_c)) {
            neorv32_uart0_printf("CONV_ERR_TIMEOUT,%u\n", i);
            return 1;
        }
        const uint32_t hw_total = cycle() - th0;

        // Verificar paridad SW bit-a-bit y medir ciclos SW (completa si sw_steps==0; si no, slice)
        const uint32_t p_start = (cs->sw_steps == 0U || len_out <= cs->sw_steps) ? 0U : 16U;
        const uint32_t p_end   = (cs->sw_steps == 0U || len_out <= cs->sw_steps) ? len_out : (p_start + cs->sw_steps);
        const uint32_t sw_cnt  = p_end - p_start;
        const uint32_t ts0 = cycle();
        conv1d_sw_slice(buf_in.bytes, w_buf.bytes, buf_sw.bytes, cs->len_in, cs->c_in, cs->c_out, cs->stride,
                        p_start, p_end, -128);
        const uint32_t sw_cyc = cycle() - ts0;

        uint32_t errs = 0;
        for (uint32_t p = p_start; p < p_end; ++p) {
            for (uint32_t c = 0; c < cs->c_out; ++c) {
                if (buf_hw.bytes[p * cs->c_out + c] != buf_sw.bytes[p * cs->c_out + c]) ++errs;
            }
        }
        total_err += errs;
        neorv32_uart0_printf("CONV_MEAS,%s,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
            cs->group, cs->len_in, cs->c_in, cs->c_out, cs->stride, len_out,
            sw_cnt, sw_cyc, hw_total, cfg_c, push_c, run_c, core_c, read_c, errs);
    }

    // Dense: CNN4 head (1040->3) y caso pequeno (64->3)
    const uint32_t dense_lens[2] = {1040U, 64U};
    for (uint32_t d = 0; d < 2U; ++d) {
        const uint32_t n = dense_lens[d];
        fill_i8(buf_in.bytes, n, &rng);
        fill_i8(w_buf.bytes, n * 3U, &rng);
        fill_qparams(3U, &rng);
        const uint32_t words = (n + 3U) >> 2;
        for (uint32_t c = 0; c < 3U; ++c) {
            for (uint32_t wi = 0; wi < words; ++wi) {
                uint32_t pk = 0;
                for (uint32_t b = 0; b < 4U; ++b)
                    if ((wi << 2) + b < n) pk |= (uint32_t)(uint8_t)w_buf.bytes[c * n + (wi << 2) + b] << (8U * b);
                dense_w_packed[c][wi] = pk;
            }
        }
        int8_t o_sw[3], o_cfu[3];
        const uint32_t t0 = cycle();
        dense_3_sw(buf_in.bytes, w_buf.bytes, o_sw, n);
        const uint32_t sw_c = cycle() - t0;
        const uint32_t t1 = cycle();
        dense_3_cfu(buf_in.words, dense_w_packed, o_cfu, n);
        const uint32_t cfu_c = cycle() - t1;
        uint32_t errs = (o_sw[0] != o_cfu[0]) + (o_sw[1] != o_cfu[1]) + (o_sw[2] != o_cfu[2]);
        total_err += errs;
        neorv32_uart0_printf("DENSE_MEAS,%u,%u,%u,%u\n", n, sw_c, cfu_c, errs);
    }

    neorv32_uart0_printf("CROSSOVER_SUMMARY,start=%u,cases=%u,total_errors=%u\n", (uint32_t)CASE_START, (n_cases - (uint32_t)CASE_START) + 2U, total_err);
    neorv32_uart0_printf("END_CROSSOVER\n");
    return total_err != 0U;
}
