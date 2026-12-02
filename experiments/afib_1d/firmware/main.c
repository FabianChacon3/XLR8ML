#include <stdint.h>
#include <neorv32.h>

enum {
    KERNEL = 16,
    PAD_LEFT = 7,
    MAX_ACT = 4100,
    MAX_ACC = 1028, // max L in C sweep = 513 * 2 = 1026
    MAX_W = 4096,
    MAX_C = 16,
    LANES = 16,
    MAX_POLLS = 2048,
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

static union {
    int8_t bytes[MAX_ACT];
    uint32_t words[MAX_ACT / 4];
} act_buf, out_buf;

static union {
    int8_t bytes[MAX_W];
    uint32_t words[MAX_W / 4];
} w_buf;

static union {
    int8_t bytes[64];
    uint32_t words[16];
} strip_buf;

static int32_t acc_buf[MAX_ACC];
static int32_t q_bias[MAX_C];
static int32_t q_mult[MAX_C];
static uint32_t q_shift[MAX_C];

static inline uint32_t lcg_u32(uint32_t *state) {
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    return *state;
}

static inline int8_t lcg_i8(uint32_t *state) {
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
}

static void fill_i8(int8_t *dst, uint32_t count, uint32_t *state) {
    for (uint32_t i = 0; i < count; ++i)
        dst[i] = lcg_i8(state);
}

static void fill_qparams(uint32_t ch, uint32_t *state) {
    for (uint32_t c = 0; c < ch; ++c) {
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    }
}

static uint32_t fnv1a(const int8_t *data, uint32_t count) {
    uint32_t hash = UINT32_C(2166136261);
    for (uint32_t i = 0; i < count; ++i)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    return hash;
}

static inline uint32_t cycle(void) {
    uint32_t value;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    return value;
}

static __attribute__((noinline, noclone)) void copy_words(
    volatile uint32_t *dst, const uint32_t *src, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i)
        dst[i] = src[i];
}

static __attribute__((noinline)) void conv1d_c(
    const int8_t *in, const int8_t *w, int32_t *acc, int8_t *out,
    uint32_t len_in, uint32_t c_in, uint32_t c_out, int32_t clamp_min) {
    for (uint32_t pos = 0; pos < len_in; ++pos) {
        const int32_t first_in = (int32_t)pos - PAD_LEFT;
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
        int32_t sums[2] = {0, 0};
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
            const int8_t *in_ptr = in + (uint32_t)(first_in + (int32_t)tap) * c_in;
            const int8_t *w_ptr = w + tap * c_in * c_out;
            for (uint32_t ic = 0; ic < c_in; ++ic) {
                const int32_t a = in_ptr[ic];
                for (uint32_t oc = 0; oc < c_out; ++oc)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
            }
        }
        for (uint32_t oc = 0; oc < c_out; ++oc)
            acc[pos * c_out + oc] = sums[oc];
    }
    for (uint32_t pos = 0; pos < len_in; ++pos) {
        for (uint32_t c = 0; c < c_out; ++c) {
            const int32_t corrected = acc[pos * c_out + c] + q_bias[c];
            const int64_t product = (int64_t)corrected * q_mult[c];
            const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
            const uint32_t shift = q_shift[c];
            const uint32_t mask = (UINT32_C(1) << shift) - 1U;
            const uint32_t threshold = (mask >> 1) + (high < 0);
            const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
            out[pos * c_out + c] = q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
        }
    }
}

static uint32_t log2_pow2(uint32_t v) {
    uint32_t l = 0;
    while ((1U << l) < v) ++l;
    return l;
}

static void cfg_layer(volatile uint32_t *regs, uint32_t len_in, uint32_t c_in, uint32_t c_out,
                      uint32_t stride, int32_t clamp_min) {
    const uint32_t cin_l2 = log2_pow2(c_in);
    const uint32_t cout_l2 = log2_pow2(c_out);
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) |
                      ((KERNEL - 1U) << 8) | (len_in << 12);
    for (uint32_t c = 0; c < c_out; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    }
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
}

static int wait_done(volatile uint32_t *regs, uint32_t *polls_out) {
    uint32_t polls = 0;
    uint32_t status;
    do {
        status = regs[REG_STATUS];
        ++polls;
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    *polls_out += polls;
    return (status & 1U) == 0U;
}

static void read_packed_out(volatile uint32_t *regs, uint32_t out_pos, uint32_t len_out,
                            uint32_t c_out, uint32_t og) {
    const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    const uint32_t n_words = (valid + 1U) >> 1;
    if (c_out == 2U) {
        const uint32_t full_words = valid >> 1;
        for (uint32_t w = 0; w < full_words; ++w)
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
        if (valid & 1U) {
            const uint32_t last = regs[REG_RES + full_words];
            out_buf.bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
            out_buf.bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
        }
    } else {
        for (uint32_t w = 0; w < n_words; ++w) {
            const uint32_t word = regs[REG_RES + w];
            const uint32_t p0 = out_pos + 2U * w;
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
            if (2U * w + 1U < valid) {
                const uint32_t p1 = p0 + 1U;
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
            }
        }
    }
}

static int run_axi_sliding(volatile uint32_t *regs, uint32_t len_in, uint32_t c_in,
                           uint32_t c_out, uint32_t stride, int32_t clamp_min,
                           uint32_t *setup_cyc, uint32_t *push_cyc,
                           uint32_t *wait_cyc, uint32_t *read_cyc,
                           uint32_t *hw_cyc, uint32_t *act_words_out, uint32_t *w_words_out) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
    uint32_t setup = 0, push = 0, wait = 0, rd = 0, hw = 0, polls = 0, act_w = 0;
    uint32_t pushed_steps = 0;

    const uint32_t t0 = cycle();
    cfg_layer(regs, len_in, c_in, c_out, stride, clamp_min);
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    setup = cycle() - t0;

    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
        const uint32_t tail = out_pos + LANES - 1U;
        uint32_t need_end = tail * stride - PAD_LEFT + KERNEL;
        if (need_end > len_in) need_end = len_in;

        const uint32_t tp0 = cycle();
        if (pushed_steps < need_end) {
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
            const uint32_t nw = need_words - start_word;
            if (nw > 0) {
                copy_words(regs + REG_PUSH, act_buf.words + start_word, nw);
                act_w += nw;
            }
            pushed_steps = (need_words << 2) / c_in;
        }
        const uint32_t tp1 = cycle();
        push += tp1 - tp0;

        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
            const uint32_t ts0 = cycle();
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
            if (wait_done(regs, &polls)) return 1;
            const uint32_t ts1 = cycle();
            read_packed_out(regs, out_pos, len_out, c_out, og);
            const uint32_t ts2 = cycle();
            wait += ts1 - ts0;
            rd += ts2 - ts1;
            hw += regs[REG_CYCLES];
        }
    }
    *setup_cyc = setup; *push_cyc = push; *wait_cyc = wait; *read_cyc = rd;
    *hw_cyc = hw; *act_words_out = act_w; *w_words_out = w_words;
    return 0;
}

// Non-sliding AXI comparison for C_in=2, C_out=2, stride=1: reloads weights + full 31-step window per tile
static int run_axi_noslide(volatile uint32_t *regs, uint32_t len_in, int32_t clamp_min,
                           uint32_t *tot_cyc, uint32_t *act_words_out, uint32_t *w_words_out) {
    uint32_t tot = 0, act_w = 0, w_w = 0, polls = 0;
    const uint32_t w_words = (KERNEL * 2U * 2U) >> 2; // 16 words
    const uint32_t t_cfg0 = cycle();
    for (uint32_t c = 0; c < 2U; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    }
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    tot += cycle() - t_cfg0;

    for (uint32_t out_pos = 0; out_pos < len_in; out_pos += LANES) {
        const uint32_t t0 = cycle();
        const int32_t start_in = (int32_t)out_pos - PAD_LEFT;
        const uint32_t strip_len = 31U; // holds [out_pos-7 .. out_pos+23]
        for (uint32_t s = 0; s < strip_len; ++s) {
            const int32_t idx = start_in + (int32_t)s;
            if (idx >= 0 && idx < (int32_t)len_in) {
                strip_buf.bytes[2U * s]     = act_buf.bytes[2U * (uint32_t)idx];
                strip_buf.bytes[2U * s + 1U] = act_buf.bytes[2U * (uint32_t)idx + 1U];
            } else {
                strip_buf.bytes[2U * s] = 0;
                strip_buf.bytes[2U * s + 1U] = 0;
            }
        }
        strip_buf.bytes[62] = 0;
        strip_buf.bytes[63] = 0;
        regs[REG_SHAPE] = 1U | (1U << 3) | ((KERNEL - 1U) << 8) | (strip_len << 12);
        copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
        copy_words(regs + REG_PUSH, strip_buf.words, 16U);
        act_w += 16U;
        w_w += w_words;
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (7U << 8);
        if (wait_done(regs, &polls)) return 1;
        read_packed_out(regs, out_pos, len_in, 2U, 0);
        tot += cycle() - t0;
    }
    *tot_cyc = tot; *act_words_out = act_w; *w_words_out = w_w;
    return 0;
}

static void run_sweep_point(volatile uint32_t *regs, uint32_t len_in) {
    uint32_t state = UINT32_C(0x51000000) + len_in;
    fill_i8(act_buf.bytes, len_in * 2U, &state);
    fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &state);
    fill_qparams(2U, &state);

    const uint32_t tc0 = cycle();
    conv1d_c(act_buf.bytes, w_buf.bytes, acc_buf, out_buf.bytes, len_in, 2U, 2U, 0);
    const uint32_t c_cyc = cycle() - tc0;
    const uint32_t h_ref = fnv1a(out_buf.bytes, len_in * 2U);

    uint32_t ns_cyc = 0, ns_aw = 0, ns_ww = 0;
    if (run_axi_noslide(regs, len_in, 0, &ns_cyc, &ns_aw, &ns_ww)) {
        neorv32_uart0_puts("AFIB1D_ERROR,NOSLIDE\n");
        return;
    }
    const uint32_t h_ns = fnv1a(out_buf.bytes, len_in * 2U);

    uint32_t sc, pc, wc, rc, hc, aw, ww;
    if (run_axi_sliding(regs, len_in, 2U, 2U, 1U, 0, &sc, &pc, &wc, &rc, &hc, &aw, &ww)) {
        neorv32_uart0_puts("AFIB1D_ERROR,SLIDE\n");
        return;
    }
    const uint32_t h_sl = fnv1a(out_buf.bytes, len_in * 2U);
    const uint32_t sl_cyc = sc + pc + wc + rc;
    neorv32_uart0_printf("SWEEP_1D,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
                         len_in, c_cyc, ns_cyc, sl_cyc, sc, pc, wc, rc, aw, ww,
                         ns_aw + ns_ww, (h_ref != h_ns) + (h_ref != h_sl), h_sl);
}

static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
                           uint32_t c_in, uint32_t c_out, uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    uint32_t state = UINT32_C(0x6432a567) + id;
    fill_i8(act_buf.bytes, len_in * c_in, &state);
    fill_i8(w_buf.bytes, KERNEL * c_in * c_out, &state);
    fill_qparams(c_out, &state);

    uint32_t sc, pc, wc, rc, hc, aw, ww;
    if (run_axi_sliding(regs, len_in, c_in, c_out, stride, clamp_min,
                        &sc, &pc, &wc, &rc, &hc, &aw, &ww)) {
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
        return;
    }
    const uint32_t h = fnv1a(out_buf.bytes, len_out * c_out);
    neorv32_uart0_printf("LAYER_1D,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
                         id, len_in, len_out, c_in, c_out, stride,
                         sc + pc + wc + rc, sc, pc, wc, rc, hc, aw + ww, h);
}

int main(void) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    neorv32_uart0_setup(19200, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);

    static const uint32_t sweep_lens[] = {1, 2, 4, 8, 16, 32, 64, 128, 257, 513};
    for (uint32_t i = 0; i < sizeof(sweep_lens) / sizeof(sweep_lens[0]); ++i)
        run_sweep_point(regs, sweep_lens[i]);

    // All 13 unique Conv1D layers of CNN1 & CNN4 (using identical seeds to afib_profile/reference.py)
    run_afib_layer(regs, 0,  2049, 1,  2,  1, 0);
    run_afib_layer(regs, 1,  2049, 2,  2,  1, 0);
    run_afib_layer(regs, 2,  2049, 2,  2,  2, -128);
    run_afib_layer(regs, 3,  1025, 2,  2,  1, 0);
    run_afib_layer(regs, 4,  513,  2,  2,  1, 0);
    run_afib_layer(regs, 5,  513,  2,  4,  1, 0);
    run_afib_layer(regs, 6,  513,  4,  4,  1, -128);
    run_afib_layer(regs, 7,  257,  4,  4,  1, 0);
    run_afib_layer(regs, 8,  257,  4,  8,  1, 0);
    run_afib_layer(regs, 9,  257,  8,  8,  1, -128);
    run_afib_layer(regs, 10, 129,  8,  8,  1, 0);
    run_afib_layer(regs, 11, 129,  8,  16, 1, 0);
    run_afib_layer(regs, 12, 129,  16, 16, 1, -128);

    neorv32_uart0_puts("AFIB1D_DONE\n");
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    return 0;
}
