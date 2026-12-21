#include <stdint.h>
#include <neorv32.h>
#include "cnn4_real_model.h"

enum {
    KERNEL = 16,
    MAX_ACT = 4100,
    MAX_W_WORDS = 1024, // 4096 B max (blue12_conv2: 16*16*16)
    MAX_POLLS = 8192,
    MAX_LAYER_POLLS = 32768,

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

typedef union {
    int8_t bytes[MAX_ACT];
    uint32_t words[MAX_ACT / 4];
} act_tensor_t;

static act_tensor_t buf0, buf1, buf_skip;
static uint32_t dmem_w[MAX_W_WORDS];

static inline uint32_t cycle(void) {
    uint32_t v;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(v) : : "memory");
    return v;
}

static uint32_t fnv1a_i8(const int8_t *data, uint32_t count) {
    uint32_t h = UINT32_C(2166136261);
    for (uint32_t i = 0; i < count; ++i)
        h = (h ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    return h;
}

static uint32_t log2_u32(uint32_t v) {
    uint32_t r = 0;
    while ((1U << r) < v) ++r;
    return r;
}

static inline int32_t dot4(uint32_t a, uint32_t b) {
    int32_t r;
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2" : "=r"(r) : "r"(a), "r"(b));
    return r;
}

static inline int8_t requant_sample(int32_t raw, const cnn4_qp_t *qp, int32_t clamp_min) {
    int32_t corrected = raw + qp->b;
    uint32_t rshift = 0U;
    if (qp->e > 0) corrected = (int32_t)((uint32_t)corrected << qp->e);
    else rshift = (uint32_t)(-qp->e);
    const int64_t product = (int64_t)corrected * (int64_t)qp->m;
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

static int conv1d_at_cnn4(volatile uint32_t *regs, uint32_t conv_idx,
                          const act_tensor_t *in, act_tensor_t *out,
                          uint32_t len_in, uint32_t stride, int32_t clamp_min) {
    const cnn4_conv_meta_t *mt = &kCnn4ConvMeta[conv_idx];
    const uint32_t cin = mt->cin, cout = mt->cout;
    const uint32_t ww = mt->w_words;
    const uint32_t *src = &kCnn4ConvW[mt->w_off];
    for (uint32_t i = 0; i < ww; ++i) dmem_w[i] = src[i];

    regs[REG_SHAPE] = log2_u32(cin) | (log2_u32(cout) << 3) | ((stride == 2U) << 6) |
                      ((KERNEL - 1U) << 8) | (len_in << 12);
    const cnn4_qp_t *qp = &kCnn4QP[mt->q_off];
    for (uint32_t c = 0; c < cout; ++c) {
        regs[REG_QBIAS + c]  = (uint32_t)qp[c].b;
        regs[REG_QMULT + c]  = (uint32_t)qp[c].m;
        regs[REG_QSHIFT + c] = (uint32_t)(int32_t)qp[c].e;
    }
    regs[REG_QGLOB] = ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    __asm__ volatile ("fence" ::: "memory");
    regs[REG_SPAD_W]      = (uint32_t)(uintptr_t)dmem_w;
    regs[REG_SPAD_IN]     = (uint32_t)(uintptr_t)in;
    regs[REG_SPAD_OUT]    = (uint32_t)(uintptr_t)out;
    regs[REG_LAYER_START] = 0x0fU;
    uint32_t polls = 0, st = 0;
    do { st = regs[REG_STATUS]; ++polls; } while ((st & 1U) == 0U && polls < MAX_LAYER_POLLS);
    __asm__ volatile ("fence" ::: "memory");
    return (st & 1U) == 0U;
}

static void vdmem_exec(volatile uint32_t *regs, const act_tensor_t *a,
                       const act_tensor_t *b, act_tensor_t *dst, uint32_t ctrl) {
    __asm__ volatile ("fence" ::: "memory");
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)a;
    if (b) regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)b;
    regs[REG_VDMEM_DST]   = (uint32_t)(uintptr_t)dst;
    regs[REG_VDMEM_CTRL]  = ctrl;
    uint32_t polls = 0, st = 0;
    do { st = regs[REG_VDMEM_CTRL]; ++polls; } while ((st & 1U) == 0U && polls < MAX_POLLS);
    __asm__ volatile ("fence" ::: "memory");
}

static void residual_add_any(volatile uint32_t *regs, const act_tensor_t *a,
                             const act_tensor_t *b, act_tensor_t *out,
                             uint32_t count, uint16_t add_cfg) {
    regs[REG_VEC_ADD_CFG] = (uint32_t)add_cfg;
    vdmem_exec(regs, a, b, out, 1U | (count << 8));
}

static void preact_any(volatile uint32_t *regs, uint32_t pa_idx,
                       const act_tensor_t *in, act_tensor_t *out,
                       uint32_t len, uint32_t ch) {
    const cnn4_qp_t *qp = &kCnn4QP[kCnn4PaQOff[pa_idx]];
    for (uint32_t c = 0; c < ch; ++c) {
        regs[REG_QBIAS + c]  = (uint32_t)qp[c].b;
        regs[REG_QMULT + c]  = (uint32_t)qp[c].m;
        regs[REG_QSHIFT + c] = (uint32_t)(int32_t)qp[c].e;
    }
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    vdmem_exec(regs, in, 0, out, 0U | (log2_u32(ch) << 4) | ((len * ch) << 8));
}

static void maxpool_any(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
                        uint32_t len_in, uint32_t ch_in, uint32_t ch_out, uint32_t ds) {
    const uint32_t zpad = (ch_out == ch_in * 2U) ? 1U : 0U;
    vdmem_exec(regs, in, 0, out, 2U | ((ds == 2U) << 3) | (log2_u32(ch_in) << 4) | (zpad << 7) | (len_in << 8));
}

static void avgpool_any(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
                        uint32_t len_in, uint32_t ch, uint32_t ds) {
    vdmem_exec(regs, in, 0, out, 3U | ((ds == 2U) << 3) | (log2_u32(ch) << 4) | (len_in << 8));
}

static __attribute__((noinline)) void dense_3_cfu(const uint32_t *in_w, int8_t *out) {
    const cnn4_qp_t *qp = &kCnn4QP[CNN4_DENSE_Q_OFF];
    for (uint32_t c = 0; c < 3U; ++c) {
        int32_t s = 0;
        const uint32_t *wc = kCnn4DenseWPacked[c];
        for (uint32_t wi = 0; wi < 260U; wi += 4U) {
            s += dot4(in_w[wi], wc[wi]) + dot4(in_w[wi+1U], wc[wi+1U]) +
                 dot4(in_w[wi+2U], wc[wi+2U]) + dot4(in_w[wi+3U], wc[wi+3U]);
        }
        out[c] = requant_sample(s, &qp[c], -128);
    }
}

static int argmax3(const int8_t *v) {
    int b = 0;
    if (v[1] > v[b]) b = 1;
    if (v[2] > v[b]) b = 2;
    return b;
}

int main(void) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    neorv32_uart0_setup(19200, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);

    uint32_t l_errors = 0, pred_ok = 0;
    for (uint32_t s = 0; s < CNN4_N_SAMPLES; ++s) {
        for (uint32_t w = 0; w < 513U; ++w) buf0.words[w] = kCnn4SampleZ[s][w];

        act_tensor_t *p_main = &buf0, *p_next = &buf1;
        uint32_t wi = 0, pi = 0, ai = 0;
        uint32_t conv_cyc = 0, vec_cyc = 0, dense_cyc = 0;
        const uint32_t t_all = cycle();

        // Red1: (2049, 1 -> 2, s=1)
        uint32_t t0 = cycle();
        if (conv1d_at_cnn4(regs, wi++, p_main, p_next, 2049U, 1U, 0)) { neorv32_uart0_printf("CNN4_ERR,r1\n"); return 1; }
        conv_cyc += cycle() - t0;
        p_main = &buf1; p_next = &buf0;

        // Red2: (2049 -> 1025, 2 -> 2)
        t0 = cycle();
        maxpool_any(regs, p_main, &buf_skip, 2049U, 2U, 2U, 2U);
        vec_cyc += cycle() - t0;
        t0 = cycle();
        if (conv1d_at_cnn4(regs, wi++, p_main, p_next, 2049U, 1U, 0)) { neorv32_uart0_printf("CNN4_ERR,r2c1\n"); return 1; }
        if (conv1d_at_cnn4(regs, wi++, p_next, p_main, 2049U, 2U, -128)) { neorv32_uart0_printf("CNN4_ERR,r2c2\n"); return 1; }
        conv_cyc += cycle() - t0;
        t0 = cycle();
        residual_add_any(regs, p_main, &buf_skip, p_next, 1025U * 2U, kCnn4AddCfg[ai++]);
        vec_cyc += cycle() - t0;
        { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }

        // 13 Blue blocks
        uint32_t cur_len = 1025U;
        for (uint32_t b = 0; b < 13U; ++b) {
            const uint32_t ds = (b % 4U == 0U) ? 2U : 1U;
            const uint32_t next_len = (cur_len + ds - 1U) / ds;
            const uint32_t cin = kCnn4ConvMeta[wi].cin;
            const uint32_t cout = kCnn4ConvMeta[wi].cout;

            t0 = cycle();
            maxpool_any(regs, p_main, &buf_skip, cur_len, cin, cout, ds);
            preact_any(regs, pi++, p_main, p_next, cur_len, cin);
            vec_cyc += cycle() - t0;

            t0 = cycle();
            if (conv1d_at_cnn4(regs, wi++, p_next, p_main, cur_len, 1U, 0)) { neorv32_uart0_printf("CNN4_ERR,b%uc1\n", b); return 1; }
            if (conv1d_at_cnn4(regs, wi++, p_main, p_next, cur_len, 1U, -128)) { neorv32_uart0_printf("CNN4_ERR,b%uc2\n", b); return 1; }
            conv_cyc += cycle() - t0;

            t0 = cycle();
            avgpool_any(regs, p_next, p_main, cur_len, cout, ds);
            residual_add_any(regs, p_main, &buf_skip, p_next, next_len * cout, kCnn4AddCfg[ai++]);
            vec_cyc += cycle() - t0;

            { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }
            cur_len = next_len;
        }

        // Head PreAct + Dense(1040 -> 3)
        t0 = cycle();
        preact_any(regs, pi++, p_main, p_next, 65U, 16U);
        vec_cyc += cycle() - t0;
        int8_t logits[3];
        t0 = cycle();
        dense_3_cfu(p_next->words, logits);
        dense_cyc = cycle() - t0;
        const uint32_t total_cyc = cycle() - t_all;

        uint32_t err = 0;
        for (int c = 0; c < 3; ++c) {
            if (logits[c] != kCnn4RefLogits[s][c]) ++err;
        }
        l_errors += err;
        const int pred = argmax3(logits);
        const int yt = (int)kCnn4SampleTrue[s];
        if (pred == yt) ++pred_ok;

        neorv32_uart0_printf("CNN4_SAMPLE,%u,%s,%u,%u,%u,%u,%d,%d,%d,%d,%d,%d,%d,%d,%u\n",
            s, kCnn4SampleName[s], conv_cyc, vec_cyc, dense_cyc, total_cyc,
            (int)logits[0], (int)logits[1], (int)logits[2],
            (int)kCnn4RefLogits[s][0], (int)kCnn4RefLogits[s][1], (int)kCnn4RefLogits[s][2],
            pred, yt, err);
    }
    neorv32_uart0_printf("CNN4_AT_SUMMARY,samples=%u,logit_errors=%u,pred_correct=%u\n",
        (uint32_t)CNN4_N_SAMPLES, l_errors, pred_ok);
    neorv32_uart0_printf("END_CNN4_AT\n");
    return (l_errors != 0U || pred_ok != CNN4_N_SAMPLES);
}
