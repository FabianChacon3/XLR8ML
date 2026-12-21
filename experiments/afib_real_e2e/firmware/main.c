#include <stdint.h>
#include <neorv32.h>
#include "cnn1_real_model.h"

enum {
    KERNEL = 16,
    PAD_LEFT = 7,
    MAX_ACT = 4100,
    LANES = 32,
    OUT_CH = 2,
    MAX_POLLS = 2048,
    MAX_LAYER_POLLS = 16384,

    REG_STATUS       = 0x004 / 4,
    REG_SHAPE        = 0x00c / 4,
    REG_SPAD_IN      = 0x010 / 4,
    REG_SPAD_OUT     = 0x014 / 4,
    REG_LAYER_START  = 0x018 / 4,
    REG_SPAD_W       = 0x01c / 4,

    REG_VEC_ADD_CFG  = 0x118 / 4,
    REG_VDMEM_SRC_A  = 0x120 / 4,
    REG_VDMEM_SRC_B  = 0x124 / 4,
    REG_VDMEM_DST    = 0x128 / 4,
    REG_VDMEM_CTRL   = 0x12c / 4,

    REG_QBIAS        = 0x400 / 4,
    REG_QMULT        = 0x440 / 4,
    REG_QSHIFT       = 0x480 / 4,
    REG_QGLOB        = 0x4c0 / 4,
};

typedef union {
    int8_t bytes[MAX_ACT];
    uint32_t words[MAX_ACT / 4];
} act_tensor_t;

static act_tensor_t buf0, buf1, buf_skip;
static uint32_t dmem_conv_w[19][16]; // REG_SPAD_W exige direccion en DMEM (0x8000xxxx)
static int32_t q_bias[3];
static int32_t q_mult[3];
static int32_t q_exp[3];

static inline uint32_t cycle(void) {
    uint32_t value;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    return value;
}

static uint32_t fnv1a_i8(const int8_t *data, uint32_t count) {
    uint32_t hash = UINT32_C(2166136261);
    for (uint32_t i = 0; i < count; ++i)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    return hash;
}

static uint32_t isqrt_u64(uint64_t n) {
    if (n == 0U) return 0U;
    uint64_t x = n;
    uint64_t y = (x + 1U) >> 1;
    while (y < x) {
        x = y;
        y = (x + n / x) >> 1;
    }
    return (uint32_t)x;
}

// Normalizacion z-score 100% entera (Q12 -> INT8) con 1 sola division por trama (identica a Python).
static __attribute__((noinline)) void zscore_q12_to_int8(const int16_t *in_q12, int8_t *out_i8, uint32_t len) {
    int64_t sum = 0;
    for (uint32_t i = 0; i < len; ++i) {
        sum += (int64_t)in_q12[i];
    }
    const int32_t mean = (int32_t)(sum / (int64_t)len);

    uint64_t var_sum = 0;
    for (uint32_t i = 0; i < len; ++i) {
        const int32_t d = (int32_t)in_q12[i] - mean;
        var_sum += (uint64_t)((int64_t)d * (int64_t)d);
    }
    const uint64_t var = var_sum / (uint64_t)len;
    uint32_t sd = isqrt_u64(var);
    if (sd < 1U) sd = 1U;

    const uint64_t denom = 6ULL * (uint64_t)sd;
    const uint64_t inv_q20 = (((uint64_t)127U << 20) + (denom >> 1)) / denom;

    for (uint32_t i = 0; i < len; ++i) {
        const int64_t d = (int64_t)in_q12[i] - (int64_t)mean;
        const int64_t prod = d * (int64_t)inv_q20;
        int32_t q;
        if (prod >= 0) {
            q = (int32_t)((prod + (INT64_C(1) << 19)) >> 20);
        } else {
            q = -(int32_t)(((-prod) + (INT64_C(1) << 19)) >> 20);
        }
        if (q > 127) q = 127;
        else if (q < -127) q = -127;
        out_i8[i] = (int8_t)q;
    }
}

// Requantizacion bit-exacta a xlr8ml_vww_requant.vhd (soporta exp > 0 y exp <= 0).
static inline int8_t requant_sample(int32_t raw, uint32_t ch, int32_t clamp_min) {
    int32_t corrected = raw + q_bias[ch];
    uint32_t rshift = 0U;
    if (q_exp[ch] > 0) {
        corrected = (int32_t)((uint32_t)corrected << q_exp[ch]);
    } else {
        rshift = (uint32_t)(-q_exp[ch]);
    }
    const int64_t product = (int64_t)corrected * (int64_t)q_mult[ch];
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    int32_t q;
    if (rshift > 0U) {
        const uint32_t mask = (UINT32_C(1) << rshift) - 1U;
        const uint32_t threshold = (mask >> 1) + (uint32_t)(high < 0);
        q = (high >> rshift) + (int32_t)(((uint32_t)high & mask) > threshold);
    } else {
        q = high;
    }
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
}

static inline int32_t dot4(uint32_t activations, uint32_t weights) {
    int32_t result;
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
                      : "=r"(result) : "r"(activations), "r"(weights));
    return result;
}

static unsigned cfu_self_test(void) {
    const struct { uint32_t a, b; int32_t expected; } vectors[] = {
        {UINT32_C(0x00000000), UINT32_C(0xffffffff), 0},
        {UINT32_C(0x80808080), UINT32_C(0x80808080), 65536},
        {UINT32_C(0x7f7f7f7f), UINT32_C(0x80808080), -65024},
        {UINT32_C(0x0403fe01), UINT32_C(0x03ff0102), 9},
        {UINT32_C(0x817f8001), UINT32_C(0x01ff0280), -638},
        {UINT32_C(0xff010203), UINT32_C(0x7f00ff02), -123},
        {UINT32_C(0x80010000), UINT32_C(0x00010000), 1},
        {UINT32_C(0xfe030581), UINT32_C(0x01020304), -489},
    };
    const unsigned count = sizeof(vectors) / sizeof(vectors[0]);
    for (unsigned i = 0; i < count; ++i) {
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) return 0U;
    }
    return count;
}

static __attribute__((noinline)) void dense_3_cfu(
    const uint32_t *in_words, const uint32_t w_packed[3][257], int8_t *out, uint32_t flat_len) {
    const uint32_t full_words = flat_len >> 2;
    const uint32_t rem = flat_len & 3U;
    for (uint32_t c = 0; c < 3U; ++c) {
        int32_t sum = 0;
        const uint32_t *wc = w_packed[c];
        uint32_t wi = 0U;
        for (; wi + 3U < full_words; wi += 4U) {
            sum += dot4(in_words[wi],      wc[wi]);
            sum += dot4(in_words[wi + 1U], wc[wi + 1U]);
            sum += dot4(in_words[wi + 2U], wc[wi + 2U]);
            sum += dot4(in_words[wi + 3U], wc[wi + 3U]);
        }
        for (; wi < full_words; ++wi) {
            sum += dot4(in_words[wi], wc[wi]);
        }
        if (rem) {
            const uint32_t mask = (rem == 1U) ? UINT32_C(0x000000FF)
                                : (rem == 2U) ? UINT32_C(0x0000FFFF)
                                              : UINT32_C(0x00FFFFFF);
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
        }
        out[c] = requant_sample(sum, c, -128);
    }
}

static void load_qp(uint32_t idx, uint32_t ch) {
    for (uint32_t c = 0; c < ch; ++c) {
        q_bias[c] = kRealQParams[idx].bias[c];
        q_mult[c] = kRealQParams[idx].mult[c];
        q_exp[c]  = kRealQParams[idx].exp[c];
    }
}

static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
                         act_tensor_t *out, uint32_t len_in, uint32_t c_in, uint32_t c_out,
                         uint32_t stride, int32_t clamp_min) {
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
    for (uint32_t c = 0; c < c_out; ++c) {
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
        regs[REG_QSHIFT + c] = (uint32_t)q_exp[c]; // Signed exponent [-31..+30] directo al pipeline
    }
    regs[REG_QGLOB] = ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    __asm__ volatile ("fence" ::: "memory");
    regs[REG_SPAD_W]   = (uint32_t)(uintptr_t)w;
    regs[REG_SPAD_IN]  = (uint32_t)(uintptr_t)in;
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
    regs[REG_LAYER_START] = 0x0fU;
    uint32_t polls = 0, status = 0;
    do {
        status = regs[REG_STATUS];
        ++polls;
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
    __asm__ volatile ("fence" ::: "memory");
    return (status & 1U) == 0U;
}

static uint32_t vdmem_exec(volatile uint32_t *regs, const act_tensor_t *src_a,
                           const act_tensor_t *src_b, act_tensor_t *dst, uint32_t ctrl) {
    __asm__ volatile ("fence" ::: "memory");
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
    if (src_b) regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
    regs[REG_VDMEM_DST]  = (uint32_t)(uintptr_t)dst;
    regs[REG_VDMEM_CTRL] = ctrl;
    uint32_t polls = 0, status = 0;
    do {
        status = regs[REG_VDMEM_CTRL];
        ++polls;
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    __asm__ volatile ("fence" ::: "memory");
    return polls;
}

static void preact_relu_dmem(volatile uint32_t *regs, const act_tensor_t *in,
                             act_tensor_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t c = 0; c < ch; ++c) {
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
        regs[REG_QSHIFT + c] = (uint32_t)q_exp[c];
    }
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    (void)vdmem_exec(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
}

static void pool_2ch_dmem(volatile uint32_t *regs, const act_tensor_t *in,
                          act_tensor_t *out, uint32_t len_in, uint32_t stride, uint32_t op_avg) {
    const uint32_t op = op_avg ? 3U : 2U;
    (void)vdmem_exec(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
}

static void residual_add_dmem_cfg(volatile uint32_t *regs, const act_tensor_t *a,
                                  const act_tensor_t *b, act_tensor_t *out,
                                  uint32_t count, uint16_t add_cfg) {
    regs[REG_VEC_ADD_CFG] = (uint32_t)add_cfg;
    (void)vdmem_exec(regs, a, b, out, 1U | (count << 8));
}

static int run_cnn1_real(volatile uint32_t *regs, int8_t logits[3]) {
    act_tensor_t *p_main = &buf0;
    act_tensor_t *p_next = &buf1;
    uint32_t wi = 0, qi = 0, ai = 0;

    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    load_qp(qi++, 2U);
    if (conv1d_hw_min(regs, p_main, dmem_conv_w[wi++], p_next, 2049U, 1U, 2U, 1U, 0)) return 1;
    p_main = &buf1; p_next = &buf0;

    // Red 2: (2049 -> 1025, 2->2)
    pool_2ch_dmem(regs, p_main, &buf_skip, 2049U, 2U, 0U);
    load_qp(qi++, 2U);
    if (conv1d_hw_min(regs, p_main, dmem_conv_w[wi++], p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
    load_qp(qi++, 2U);
    if (conv1d_hw_min(regs, p_next, dmem_conv_w[wi++], p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
    residual_add_dmem_cfg(regs, p_main, &buf_skip, p_next, 1025U * 2U, kRealAddCfg[ai++]);
    { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }

    // 8 Blue residual blocks
    uint32_t cur_len = 1025U;
    for (uint32_t b = 0; b < 8U; ++b) {
        const uint32_t ds = (b == 0U) ? 2U : 1U;
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
        pool_2ch_dmem(regs, p_main, &buf_skip, cur_len, ds, 0U);
        load_qp(qi++, 2U);
        preact_relu_dmem(regs, p_main, p_next, cur_len, 2U);
        load_qp(qi++, 2U);
        if (conv1d_hw_min(regs, p_next, dmem_conv_w[wi++], p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
        load_qp(qi++, 2U);
        if (conv1d_hw_min(regs, p_main, dmem_conv_w[wi++], p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
        pool_2ch_dmem(regs, p_next, p_main, cur_len, ds, 1U);
        residual_add_dmem_cfg(regs, p_main, &buf_skip, p_next, next_len * 2U, kRealAddCfg[ai++]);
        { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }
        cur_len = next_len;
    }

    // Head: PreAct ReLU + Dense(1026 -> 3) via Xcfu dot4
    load_qp(qi++, 2U);
    preact_relu_dmem(regs, p_main, p_next, 513U, 2U);
    load_qp(qi++, 3U);
    dense_3_cfu(p_next->words, kRealDenseWPacked, logits, 1026U);
    return 0;
}

static int argmax3(const int8_t *v) {
    int best = 0;
    if (v[1] > v[best]) best = 1;
    if (v[2] > v[best]) best = 2;
    return best;
}

int main(void) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    neorv32_uart0_setup(19200, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);

    const unsigned cfu_vectors = cfu_self_test();
    if (cfu_vectors == 0U) {
        neorv32_uart0_printf("REAL_E2E_ERROR,CFU_SELFTEST\n");
        return 1;
    }

    // Copiar 19 kernels Conv1D (1216 B) a DMEM compartida para acceso del acelerador por puerto B
    for (uint32_t k = 0; k < 19U; ++k) {
        for (uint32_t w = 0; w < 16U; ++w) {
            dmem_conv_w[k][w] = kRealConvW[k][w];
        }
    }

    uint32_t z_errors = 0, l_errors = 0, pred_correct = 0;
    for (uint32_t s = 0; s < NUM_REAL_SAMPLES; ++s) {
        const uint32_t t0 = cycle();
        zscore_q12_to_int8(kRealSampleRawQ12[s], buf0.bytes, REAL_ECG_LEN);
        const uint32_t t1 = cycle();
        const uint32_t z_cyc = t1 - t0;

        // Verificacion de hash z-score fuera de la ventana de inferencia
        const uint32_t z_hash = fnv1a_i8(buf0.bytes, REAL_ECG_LEN);
        const uint32_t z_err = (z_hash != kRealSampleRefZHash[s]) ? 1U : 0U;
        z_errors += z_err;

        int8_t logits[3] = {0, 0, 0};
        const uint32_t t2 = cycle();
        if (run_cnn1_real(regs, logits)) {
            neorv32_uart0_printf("REAL_E2E_ERROR,HW_TIMEOUT,%u\n", s);
            return 1;
        }
        const uint32_t t3 = cycle();
        const uint32_t inf_cyc = t3 - t2;

        uint32_t l_err = 0;
        for (int c = 0; c < 3; ++c) {
            if (logits[c] != kRealSampleRefLogits[s][c]) ++l_err;
        }
        l_errors += l_err;
        const int pred = argmax3(logits);
        const int y_true = (int)kRealSampleTrue[s];
        if (pred == y_true) ++pred_correct;

        neorv32_uart0_printf("REAL_SAMPLE,%u,%s,%u,%u,%u,%d,%d,%d,%d,%d,%d,%d,%d,%u,%u\n",
            s, kRealSampleName[s], z_cyc, inf_cyc, (z_cyc + inf_cyc),
            (int)logits[0], (int)logits[1], (int)logits[2],
            (int)kRealSampleRefLogits[s][0], (int)kRealSampleRefLogits[s][1], (int)kRealSampleRefLogits[s][2],
            pred, y_true, z_err, l_err);
    }

    neorv32_uart0_printf("REAL_E2E_SUMMARY,samples=%u,zscore_errors=%u,logit_errors=%u,pred_correct=%u,cfu_vectors=%u\n",
        NUM_REAL_SAMPLES, z_errors, l_errors, pred_correct, cfu_vectors);
    neorv32_uart0_printf("END_REAL_E2E\n");
    return (z_errors != 0U) || (l_errors != 0U);
}
