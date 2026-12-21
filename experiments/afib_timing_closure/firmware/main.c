#include <stdint.h>
#ifndef AFIB_HOST_CHECK
#include <neorv32.h>
#endif

#ifndef AFIB_LANES
#define AFIB_LANES 16
#endif
#ifndef AFIB_OUT_CH
#define AFIB_OUT_CH 2
#endif
#ifndef AFIB_VEC_ACCEL
#define AFIB_VEC_ACCEL 0
#endif
#ifndef AFIB_SCRATCHPAD
#define AFIB_SCRATCHPAD 0
#endif

#if AFIB_SCRATCHPAD && (AFIB_OUT_CH != 2 || AFIB_LANES > 32)
#error The scratchpad transport requires two output channels and at most 32 lanes
#endif

#ifdef AFIB_DDR2_CNN1
#define INPUT_SAMPLES 2049U
#define INPUT_WORDS ((INPUT_SAMPLES + 3U) / 4U)
#endif

enum {
    KERNEL = 16,
    PAD_LEFT = 7,
    MAX_ACT = 4100,
    MAX_W = 64, // CNN1 max Conv1D weights = 16 * 2 * 2 = 64 B
    DENSE_W = 1026 * 3,
    LANES = AFIB_LANES,
    OUT_CH = AFIB_OUT_CH,
    MAX_POLLS = 2048,
    REG_START  = 0x000 / 4,
    REG_STATUS = 0x004 / 4,
    REG_CYCLES = 0x008 / 4,
    REG_SHAPE  = 0x00c / 4,
    REG_SPAD_IN  = 0x010 / 4,
    REG_SPAD_OUT = 0x014 / 4,
    REG_LAYER_START = 0x018 / 4,
    REG_SPAD_W      = 0x01c / 4,
    MAX_LAYER_POLLS = 16384,
    REG_VEC_A      = 0x100 / 4,
    REG_VEC_B      = 0x104 / 4,
    REG_VEC_PCFG   = 0x108 / 4,
    REG_VEC_PMAX   = 0x10c / 4,
    REG_VEC_PAVG   = 0x110 / 4,
    REG_VEC_PREACT = 0x114 / 4,
    REG_VDMEM_SRC_A  = 0x120 / 4,
    REG_VDMEM_SRC_B  = 0x124 / 4,
    REG_VDMEM_DST    = 0x128 / 4,
    REG_VDMEM_CTRL   = 0x12c / 4,
    REG_VDMEM_CYCLES = 0x130 / 4,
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
} act_tensor_t;

static act_tensor_t buf0, buf1, buf_skip, buf_verify;
static union {
    int8_t bytes[DENSE_W];
    uint32_t words[DENSE_W / 4 + 1];
} w_buf;
static int32_t q_bias[3];
static int32_t q_mult[3];
static uint32_t q_shift[3];

typedef struct {
    uint32_t setup, move_in, move_out_wait, core, mmio_r, mmio_w, polls;
} profile_t;

typedef struct {
    profile_t p;
    uint32_t kind, index, len, ch, stride, total, other, hash, errors;
} metric_t;

static profile_t prof;
static metric_t metrics[64];
static uint32_t metric_count, verify_cycles, verify_mmio_r, verify_mmio_w;
static uint32_t total_mmio_r, total_mmio_w;

#define PROF_WRITE(reg, value) do { \
    ++total_mmio_w; ++prof.mmio_w; (reg) = (value); \
} while (0)
#define PROF_READ(reg) (++total_mmio_r, ++prof.mmio_r, (reg))

static void profile_reset(void) {
    prof = (profile_t){0};
}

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
#ifdef AFIB_HOST_CHECK
    return 0U;
#else
    uint32_t value;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    return value;
#endif
}

static uint32_t hash_outside(const int8_t *data, uint32_t count) {
    const uint32_t t0 = cycle();
    const uint32_t h = fnv1a(data, count);
    verify_cycles += cycle() - t0;
    return h;
}

static uint32_t bytes_diff(const int8_t *a, const int8_t *b, uint32_t count) {
    uint32_t errors = 0;
    for (uint32_t i = 0; i < count; ++i)
        errors += a[i] != b[i];
    return errors;
}

static void metric_add(uint32_t kind, uint32_t len, uint32_t ch, uint32_t stride,
                       uint32_t total, uint32_t hash, uint32_t errors, profile_t chosen) {
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    metric_t *m = &metrics[metric_count];
    m->kind = kind;
    m->index = metric_count;
    m->len = len;
    m->ch = ch;
    m->stride = stride;
    m->total = total;
    m->hash = hash;
    m->errors = errors;
    m->p = chosen;
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    m->other = total > accounted ? total - accounted : 0U;
    ++metric_count;
}

static void finish_verify(uint32_t t0, uint32_t mmio_r0, uint32_t mmio_w0) {
    verify_mmio_r += total_mmio_r - mmio_r0;
    verify_mmio_w += total_mmio_w - mmio_w0;
    verify_cycles += cycle() - t0;
}

static inline int8_t requant_sample(int32_t raw, uint32_t ch, int32_t clamp_min) {
    const int32_t corrected = raw + q_bias[ch];
    const int64_t product = (int64_t)corrected * q_mult[ch];
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    const uint32_t shift = q_shift[ch];
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    const uint32_t threshold = (mask >> 1) + (high < 0);
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
}

#ifndef AFIB_DDR2_CNN1
static __attribute__((noinline)) void conv1d_sw(
    const int8_t *in, const int8_t *w, int8_t *out,
    uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    for (uint32_t pos = 0; pos < len_out; ++pos) {
        const int32_t first_in = (int32_t)(pos * stride) - PAD_LEFT;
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
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
    }
}
#endif

#ifndef AFIB_HOST_CHECK
static __attribute__((noinline, noclone)) void copy_words(
    volatile uint32_t *dst, const uint32_t *src, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i) {
        ++total_mmio_w;
        ++prof.mmio_w;
        dst[i] = src[i];
    }
}

#ifdef AFIB_DDR2_CNN1
static int input_from_ddr2(uint32_t mode, uint32_t *request_cycles) {
    volatile uint32_t *const dma = (volatile uint32_t *)(uintptr_t)UINT32_C(0xe0000000);
    const volatile uint32_t *const staging = (const volatile uint32_t *)(uintptr_t)UINT32_C(0xe0003000);
    const uint32_t direct = mode == 3U;
    const uint32_t t_request = cycle();
    dma[1] = 0x2000;
    dma[2] = direct ? (uint32_t)(uintptr_t)&buf0 - UINT32_C(0x80000000) : 0x1000;
    dma[3] = INPUT_WORDS * sizeof(uint32_t);
    dma[0] = 1U | ((mode == 1U) << 2) | (direct << 3);
    uint32_t status, remaining = 16384;
    do {
        status = dma[0];
    } while ((status & 1U) && --remaining);
    *request_cycles = cycle() - t_request;
    if (status != 2U) return 1;
    if (direct) {
        __asm__ volatile ("fence" ::: "memory");
        return 0;
    }
    for (uint32_t i = 0; i < INPUT_WORDS; ++i) {
        buf0.words[i] = staging[i];
    }
    return 0;
}
#endif

static int conv1d_hw(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
                     uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    profile_reset();
    const uint32_t setup0 = cycle();
    PROF_WRITE(regs[REG_SHAPE], cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12));
    for (uint32_t c = 0; c < c_out; ++c) {
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    }
    PROF_WRITE(regs[REG_QGLOB], (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16));
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
#if AFIB_SCRATCHPAD
    __asm__ volatile ("fence" ::: "memory");
    PROF_WRITE(regs[REG_SPAD_IN], (uint32_t)(uintptr_t)in);
    PROF_WRITE(regs[REG_SPAD_OUT], (uint32_t)(uintptr_t)out);
#endif
    prof.setup += cycle() - setup0;

    uint32_t pushed_steps = 0;
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
        const uint32_t input0 = cycle();
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
        if (need_end > len_in) need_end = len_in;
#if AFIB_SCRATCHPAD
        uint32_t input_words = 0;
#endif
        if (pushed_steps < need_end) {
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
            const uint32_t nw = need_words - start_word;
#if AFIB_SCRATCHPAD
            input_words = nw;
#else
            if (nw > 0)
                copy_words(regs + REG_PUSH, in->words + start_word, nw);
#endif
            pushed_steps = (need_words << 2) / c_in;
        }
        prof.move_in += cycle() - input0;
        const uint32_t wait0 = cycle();
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
#if AFIB_OUT_CH == 1
        for (uint32_t og = 0; og < c_out; ++og) {
            PROF_WRITE(regs[REG_START], 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8));
            uint32_t polls = 0, status = 0;
            do {
                status = PROF_READ(regs[REG_STATUS]);
                ++polls;
                ++prof.polls;
            } while ((status & 1U) == 0U && polls < MAX_POLLS);
            if ((status & 1U) == 0U) return 1;

            const uint32_t words = (valid + 3U) >> 2;
            for (uint32_t w = 0; w < words; ++w) {
                const uint32_t v = regs[REG_RES + w];
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
                    out->bytes[(out_pos + 4U * w + b) * c_out + og] = (int8_t)(v >> (8U * b));
            }
        }
#else
        uint32_t start = 1U | (1U << 1) | (1U << 2) | (out_pos << 8);
#if AFIB_SCRATCHPAD
        start |= (input_words << 20) | (valid << 26);
#endif
        PROF_WRITE(regs[REG_START], start);
        uint32_t polls = 0, status = 0;
        do {
            status = PROF_READ(regs[REG_STATUS]);
            ++polls;
            ++prof.polls;
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
        if ((status & 1U) == 0U) return 1;

#if !AFIB_SCRATCHPAD
        const uint32_t full_words = valid >> 1;
        for (uint32_t w = 0; w < full_words; ++w)
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
        if (valid & 1U) {
            const uint32_t last = regs[REG_RES + full_words];
            out->bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
            out->bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
        }
#endif
#endif
        prof.core += PROF_READ(regs[REG_CYCLES]);
        prof.move_out_wait += cycle() - wait0;
    }
#if AFIB_SCRATCHPAD
    __asm__ volatile ("fence" ::: "memory");
#endif
    return 0;
}
#endif

#if !defined(AFIB_HOST_CHECK)
#if AFIB_VEC_ACCEL == 2
static void vdmem_exec(volatile uint32_t *regs, const act_tensor_t *src_a,
                       const act_tensor_t *src_b, act_tensor_t *dst, uint32_t ctrl) {
    const uint32_t setup0 = cycle();
    __asm__ volatile ("fence" ::: "memory");
    PROF_WRITE(regs[REG_VDMEM_SRC_A], (uint32_t)(uintptr_t)src_a);
    if (src_b) {
        PROF_WRITE(regs[REG_VDMEM_SRC_B], (uint32_t)(uintptr_t)src_b);
    }
    PROF_WRITE(regs[REG_VDMEM_DST], (uint32_t)(uintptr_t)dst);
    prof.setup += cycle() - setup0;
    const uint32_t wait0 = cycle();
    PROF_WRITE(regs[REG_VDMEM_CTRL], ctrl);
    uint32_t polls = 0, status = 0;
    do {
        status = PROF_READ(regs[REG_VDMEM_CTRL]);
        ++polls;
        ++prof.polls;
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    prof.core += PROF_READ(regs[REG_VDMEM_CYCLES]);
    __asm__ volatile ("fence" ::: "memory");
    prof.move_out_wait += cycle() - wait0;
}

static void preact_relu_dmem(volatile uint32_t *regs, const act_tensor_t *in,
                             act_tensor_t *out, uint32_t len, uint32_t ch) {
    profile_reset();
    const uint32_t setup0 = cycle();
    for (uint32_t c = 0; c < ch; ++c) {
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    }
    PROF_WRITE(regs[REG_QGLOB], UINT32_C(0x007f0000));
    prof.setup += cycle() - setup0;
    const uint32_t ctrl = 0U | ((ch == 1U) << 3) | ((len * ch) << 8);
    vdmem_exec(regs, in, 0, out, ctrl);
}

static void pool_2ch_dmem(volatile uint32_t *regs, const act_tensor_t *in,
                          act_tensor_t *out, uint32_t len_in, uint32_t stride, uint32_t reg_out) {
    profile_reset();
    const uint32_t op = (reg_out == REG_VEC_PAVG) ? 3U : 2U;
    const uint32_t ctrl = op | ((stride == 2U) << 3) | (len_in << 8);
    vdmem_exec(regs, in, 0, out, ctrl);
}

static void residual_add_dmem(volatile uint32_t *regs, const act_tensor_t *a,
                              const act_tensor_t *b, act_tensor_t *out, uint32_t count) {
    profile_reset();
    const uint32_t ctrl = 1U | (count << 8);
    vdmem_exec(regs, a, b, out, ctrl);
}
#else
static void preact_relu_hw(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out, uint32_t len, uint32_t ch) {
    profile_reset();
    const uint32_t setup0 = cycle();
    for (uint32_t c = 0; c < ch; ++c) {
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    }
    PROF_WRITE(regs[REG_QGLOB], UINT32_C(0x007f0000));
    prof.setup += cycle() - setup0;
    const uint32_t total_bytes = len * ch;
    const uint32_t full_words = total_bytes >> 2;
    for (uint32_t w = 0; w < full_words; ++w) {
        uint32_t t0 = cycle();
        PROF_WRITE(regs[REG_VEC_PREACT], in->words[w]);
        prof.move_in += cycle() - t0;
        t0 = cycle();
        out->words[w] = PROF_READ(regs[REG_VEC_PREACT]);
        prof.move_out_wait += cycle() - t0;
    }
    const uint32_t rem = total_bytes & 3U;
    if (rem) {
        uint32_t t0 = cycle();
        PROF_WRITE(regs[REG_VEC_PREACT], in->words[full_words]);
        prof.move_in += cycle() - t0;
        t0 = cycle();
        const uint32_t v = PROF_READ(regs[REG_VEC_PREACT]);
        for (uint32_t b = 0; b < rem; ++b)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
        prof.move_out_wait += cycle() - t0;
    }
}

static void pool_2ch_hw(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
                        uint32_t len_in, uint32_t stride, uint32_t reg_out) {
    profile_reset();
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    if (stride == 2U) {
        const uint32_t setup0 = cycle();
        PROF_WRITE(regs[REG_VEC_PCFG], 1U);
        prof.setup += cycle() - setup0;
        const uint32_t full_words = (len_in >> 2);
        for (uint32_t ow = 0; ow < full_words; ++ow) {
            uint32_t t0 = cycle();
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[2U * ow]);
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[2U * ow + 1U]);
            prof.move_in += cycle() - t0;
            t0 = cycle();
            out->words[ow] = PROF_READ(regs[reg_out]);
            prof.move_out_wait += cycle() - t0;
        }
        if (len_in & 1U) {
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
        }
    } else {
        const uint32_t setup0 = cycle();
        PROF_WRITE(regs[REG_VEC_PCFG], 0U);
        prof.setup += cycle() - setup0;
        uint32_t t0 = cycle();
        PROF_WRITE(regs[REG_VEC_PMAX], in->words[0]);
        prof.move_in += cycle() - t0;
        const uint32_t pairs_w = len_in >> 1;
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
            t0 = cycle();
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[k]);
            prof.move_in += cycle() - t0;
            t0 = cycle();
            out->words[k - 1U] = PROF_READ(regs[reg_out]);
            prof.move_out_wait += cycle() - t0;
        }
        out->bytes[(len_in - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
        out->bytes[(len_in - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    }
}

static void residual_add_hw(volatile uint32_t *regs, const act_tensor_t *a, const act_tensor_t *b,
                            act_tensor_t *out, uint32_t count) {
    profile_reset();
    const uint32_t full_words = count >> 2;
    for (uint32_t w = 0; w < full_words; ++w) {
        uint32_t t0 = cycle();
        PROF_WRITE(regs[REG_VEC_A], a->words[w]);
        PROF_WRITE(regs[REG_VEC_B], b->words[w]);
        prof.move_in += cycle() - t0;
        t0 = cycle();
        out->words[w] = PROF_READ(regs[REG_VEC_B]);
        prof.move_out_wait += cycle() - t0;
    }
    const uint32_t rem = count & 3U;
    if (rem) {
        uint32_t t0 = cycle();
        PROF_WRITE(regs[REG_VEC_A], a->words[full_words]);
        PROF_WRITE(regs[REG_VEC_B], b->words[full_words]);
        prof.move_in += cycle() - t0;
        t0 = cycle();
        const uint32_t v = PROF_READ(regs[REG_VEC_B]);
        for (uint32_t k = 0; k < rem; ++k)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
        prof.move_out_wait += cycle() - t0;
    }
}
#endif
#endif

static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t pos = 0; pos < len; ++pos) {
        for (uint32_t c = 0; c < ch; ++c)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    }
}

static void avgpool_2ch(const int8_t *in, int8_t *out, uint32_t len_in, uint32_t stride) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    for (uint32_t pos = 0; pos < len_out; ++pos) {
        const uint32_t i0 = pos * stride;
        if (i0 + 1U < len_in) {
            for (uint32_t c = 0; c < 2U; ++c)
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
        } else {
            out[pos * 2U] = in[i0 * 2U];
            out[pos * 2U + 1U] = in[i0 * 2U + 1U];
        }
    }
}

static void maxpool_2ch(const int8_t *in, int8_t *out, uint32_t len_in, uint32_t stride) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    for (uint32_t pos = 0; pos < len_out; ++pos) {
        const uint32_t i0 = pos * stride;
        const int has_next = i0 + 1U < len_in;
        for (uint32_t c = 0; c < 2U; ++c) {
            int8_t v = in[i0 * 2U + c];
            if (has_next) {
                const int8_t v1 = in[(i0 + 1U) * 2U + c];
                if (v1 > v) v = v1;
            }
            out[pos * 2U + c] = v;
        }
    }
}

static void residual_add(const int8_t *a, const int8_t *b, int8_t *out, uint32_t count) {
    const int32_t ma = INT32_C(0x45000000), mb = INT32_C(0x3b000000);
    for (uint32_t i = 0; i < count; ++i) {
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    }
}

static void dense_3(const int8_t *in, const int8_t *w, int8_t *out, uint32_t flat_len) {
    for (uint32_t c = 0; c < 3U; ++c) {
        int32_t sum = 0;
        const int8_t *wc = w + c * flat_len;
        for (uint32_t i = 0; i < flat_len; ++i)
            sum += (int32_t)in[i] * (int32_t)wc[i];
        out[c] = requant_sample(sum, c, -128);
    }
}

#ifdef AFIB_DENSE_CFU
static inline int32_t dot4(uint32_t activations, uint32_t weights) {
    int32_t result;
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
                      : "=r"(result) : "r"(activations), "r"(weights));
    return result;
}

static unsigned cfu_self_test(void) {
    const struct {
        uint32_t a, b;
        int32_t expected;
    } vectors[] = {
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
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
            return 0U;
        }
    }
    return count;
}

static uint32_t dense_w_packed[3][257];

static void pack_dense_weights(const int8_t *w, uint32_t flat_len) {
    const uint32_t words = (flat_len + 3U) >> 2;
    for (uint32_t c = 0; c < 3U; ++c) {
        const int8_t *wc = w + c * flat_len;
        for (uint32_t wi = 0; wi < words; ++wi) {
            uint32_t packed = 0U;
            const uint32_t base = wi << 2;
            for (uint32_t b = 0; b < 4U; ++b) {
                if (base + b < flat_len)
                    packed |= (uint32_t)(uint8_t)wc[base + b] << (8U * b);
            }
            dense_w_packed[c][wi] = packed;
        }
    }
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
#endif

#ifndef AFIB_HOST_CHECK
enum { METRIC_CONV, METRIC_MAXPOOL, METRIC_AVGPOOL, METRIC_PREACT, METRIC_ADD, METRIC_DENSE };

static void run_preact(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
                       uint32_t len, uint32_t ch) {
    profile_reset();
    const uint32_t t0 = cycle();
#if AFIB_VEC_ACCEL == 2
    preact_relu_dmem(regs, in, out, len, ch);
#elif AFIB_VEC_ACCEL == 1
    preact_relu_hw(regs, in, out, len, ch);
#else
    preact_relu(in->bytes, out->bytes, len, ch);
#endif
    const uint32_t total = cycle() - t0;
    const profile_t chosen = prof;
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
    const uint32_t h = fnv1a(out->bytes, len * ch);
#if AFIB_VEC_ACCEL
    preact_relu(in->bytes, buf_verify.bytes, len, ch);
#else
    preact_relu_hw(regs, in, &buf_verify, len, ch);
#endif
    const uint32_t errors = bytes_diff(out->bytes, buf_verify.bytes, len * ch);
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_PREACT, len, ch, 1U, total, h, errors, chosen);
}

static void run_pool(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
                     uint32_t len_in, uint32_t stride, uint32_t reg_out) {
    const uint32_t is_avg = reg_out == REG_VEC_PAVG;
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    profile_reset();
    const uint32_t t0 = cycle();
#if AFIB_VEC_ACCEL == 2
    pool_2ch_dmem(regs, in, out, len_in, stride, reg_out);
#elif AFIB_VEC_ACCEL == 1
    pool_2ch_hw(regs, in, out, len_in, stride, reg_out);
#else
    if (is_avg) avgpool_2ch(in->bytes, out->bytes, len_in, stride);
    else maxpool_2ch(in->bytes, out->bytes, len_in, stride);
#endif
    const uint32_t total = cycle() - t0;
    const profile_t chosen = prof;
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
    const uint32_t h = fnv1a(out->bytes, len_out * 2U);
#if AFIB_VEC_ACCEL
    if (is_avg) avgpool_2ch(in->bytes, buf_verify.bytes, len_in, stride);
    else maxpool_2ch(in->bytes, buf_verify.bytes, len_in, stride);
#else
    pool_2ch_hw(regs, in, &buf_verify, len_in, stride, reg_out);
#endif
    const uint32_t errors = bytes_diff(out->bytes, buf_verify.bytes, len_out * 2U);
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(is_avg ? METRIC_AVGPOOL : METRIC_MAXPOOL, len_in, 2U, stride, total, h, errors, chosen);
}

static void run_residual(volatile uint32_t *regs, const act_tensor_t *a, const act_tensor_t *b,
                         act_tensor_t *out, uint32_t len, uint32_t ch) {
    const uint32_t count = len * ch;
    profile_reset();
    const uint32_t t0 = cycle();
#if AFIB_VEC_ACCEL == 2
    residual_add_dmem(regs, a, b, out, count);
#elif AFIB_VEC_ACCEL == 1
    residual_add_hw(regs, a, b, out, count);
#else
    residual_add(a->bytes, b->bytes, out->bytes, count);
#endif
    const uint32_t total = cycle() - t0;
    const profile_t chosen = prof;
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
    const uint32_t h = fnv1a(out->bytes, count);
#if AFIB_VEC_ACCEL
    residual_add(a->bytes, b->bytes, buf_verify.bytes, count);
#else
    residual_add_hw(regs, a, b, &buf_verify, count);
#endif
    const uint32_t errors = bytes_diff(out->bytes, buf_verify.bytes, count);
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_ADD, len, ch, 1U, total, h, errors, chosen);
}

static void run_dense(const int8_t *in, const int8_t *w, int8_t *out, uint32_t flat_len) {
    profile_reset();
    const uint32_t t0 = cycle();
    dense_3(in, w, out, flat_len);
    const uint32_t total = cycle() - t0;
    const profile_t chosen = prof;
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
    const uint32_t h = fnv1a(out, 3U);
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_DENSE, flat_len, 3U, 1U, total, h, 0U, chosen);
}
#endif

static int run_conv_layer(
    volatile void *regs_ptr, uint32_t *rng, const act_tensor_t *in, act_tensor_t *out,
    uint32_t len_in, uint32_t c_in, uint32_t stride, int32_t clamp_min, uint32_t *conv_cyc) {
    fill_i8(w_buf.bytes, KERNEL * c_in * 2U, rng);
    fill_qparams(2U, rng);
    const uint32_t t0 = cycle();
#ifdef AFIB_HOST_CHECK
    (void)regs_ptr;
    conv1d_sw(in->bytes, w_buf.bytes, out->bytes, len_in, c_in, 2U, stride, clamp_min);
#else
    if (conv1d_hw((volatile uint32_t *)regs_ptr, in, out, len_in, c_in, 2U, stride, clamp_min))
        return 1;
#endif
    const uint32_t total = cycle() - t0;
    *conv_cyc += total;
#ifndef AFIB_HOST_CHECK
    const profile_t chosen = prof;
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t h = fnv1a(out->bytes, len_out * 2U);
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_CONV, len_in, 2U, stride, total, h, 0U, chosen);
#endif
    return 0;
}

#if (defined(AFIB_MINIMAL_BENCH) || defined(AFIB_SWEEP_BENCH)) && !defined(AFIB_HOST_CHECK)
static __attribute__((noinline, noclone)) void copy_words_min(
    volatile uint32_t *dst, const uint32_t *src, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i)
        dst[i] = src[i];
}

static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
                         act_tensor_t *out, uint32_t len_in, uint32_t c_in, uint32_t c_out,
                         uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
    for (uint32_t c = 0; c < c_out; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    }
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
#ifdef AFIB_HIGH_UTIL
    (void)w_words;
    __asm__ volatile ("fence" ::: "memory");
    regs[REG_SPAD_W] = (uint32_t)(uintptr_t)w;
#else
    copy_words_min(regs + REG_WEIGHT, w, w_words);
    __asm__ volatile ("fence" ::: "memory");
#endif
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;

#ifdef AFIB_AUTOTILE
    (void)len_out;
#ifdef AFIB_HIGH_UTIL
    regs[REG_LAYER_START] = 0x0fU;
#else
    regs[REG_LAYER_START] = 7U;
#endif
    uint32_t polls = 0, status = 0;
    do {
        status = regs[REG_STATUS];
        ++polls;
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
    if ((status & 1U) == 0U) return 1;
#else
    uint32_t pushed_steps = 0;
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
        if (need_end > len_in) need_end = len_in;
        uint32_t input_words = 0;
        if (pushed_steps < need_end) {
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
            input_words = need_words - start_word;
            pushed_steps = (need_words << 2) / c_in;
        }
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
        uint32_t polls = 0, status = 0;
        do {
            status = regs[REG_STATUS];
            ++polls;
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
        if ((status & 1U) == 0U) return 1;
    }
#endif
    __asm__ volatile ("fence" ::: "memory");
    return 0;
}

static void preact_relu_mmio_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out, uint32_t len, uint32_t ch) {
    if (ch == 1U) {
        for (uint32_t c = 0; c < 2U; ++c) {
            regs[REG_QBIAS + c] = (uint32_t)q_bias[0];
            regs[REG_QMULT + c] = (uint32_t)q_mult[0];
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[0]);
        }
    } else {
        for (uint32_t c = 0; c < ch; ++c) {
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
        }
    }
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    const uint32_t total_bytes = len * ch;
    const uint32_t full_words = total_bytes >> 2;
    for (uint32_t w = 0; w < full_words; ++w) {
        regs[REG_VEC_PREACT] = in->words[w];
        out->words[w] = regs[REG_VEC_PREACT];
    }
    const uint32_t rem = total_bytes & 3U;
    if (rem) {
        regs[REG_VEC_PREACT] = in->words[full_words];
        const uint32_t v = regs[REG_VEC_PREACT];
        for (uint32_t b = 0; b < rem; ++b)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    }
}

static void pool_2ch_mmio_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
                              uint32_t len_in, uint32_t stride, uint32_t reg_out) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    if (stride == 2U) {
        regs[REG_VEC_PCFG] = 1U;
        const uint32_t full_words = (len_in >> 2);
        for (uint32_t ow = 0; ow < full_words; ++ow) {
            regs[REG_VEC_PMAX] = in->words[2U * ow];
            regs[REG_VEC_PMAX] = in->words[2U * ow + 1U];
            out->words[ow] = regs[reg_out];
        }
        if (len_in & 1U) {
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
        }
    } else {
        regs[REG_VEC_PCFG] = 0U;
        regs[REG_VEC_PMAX] = in->words[0];
        const uint32_t pairs_w = len_in >> 1;
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
            regs[REG_VEC_PMAX] = in->words[k];
            out->words[k - 1U] = regs[reg_out];
        }
        out->bytes[(len_in - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
        out->bytes[(len_in - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    }
}

static void residual_add_mmio_min(volatile uint32_t *regs, const act_tensor_t *a, const act_tensor_t *b,
                                  act_tensor_t *out, uint32_t count) {
    const uint32_t full_words = count >> 2;
    for (uint32_t w = 0; w < full_words; ++w) {
        regs[REG_VEC_A] = a->words[w];
        regs[REG_VEC_B] = b->words[w];
        out->words[w] = regs[REG_VEC_B];
    }
    const uint32_t rem = count & 3U;
    if (rem) {
        regs[REG_VEC_A] = a->words[full_words];
        regs[REG_VEC_B] = b->words[full_words];
        const uint32_t v = regs[REG_VEC_B];
        for (uint32_t k = 0; k < rem; ++k)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
    }
}

static uint32_t vdmem_exec_min(volatile uint32_t *regs, const act_tensor_t *src_a,
                               const act_tensor_t *src_b, act_tensor_t *dst, uint32_t ctrl) {
    __asm__ volatile ("fence" ::: "memory");
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
    if (src_b) {
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
    }
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
    regs[REG_VDMEM_CTRL] = ctrl;
    uint32_t polls = 0, status = 0;
    do {
        status = regs[REG_VDMEM_CTRL];
        ++polls;
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    __asm__ volatile ("fence" ::: "memory");
    return polls;
}

static uint32_t preact_relu_dmem_min(volatile uint32_t *regs, const act_tensor_t *in,
                                     act_tensor_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t c = 0; c < ch; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    }
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    return vdmem_exec_min(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
}

static uint32_t pool_2ch_dmem_min(volatile uint32_t *regs, const act_tensor_t *in,
                                  act_tensor_t *out, uint32_t len_in, uint32_t stride, uint32_t reg_out) {
    const uint32_t op = (reg_out == REG_VEC_PAVG) ? 3U : 2U;
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
}

static uint32_t residual_add_dmem_min(volatile uint32_t *regs, const act_tensor_t *a,
                                      const act_tensor_t *b, act_tensor_t *out, uint32_t count) {
    return vdmem_exec_min(regs, a, b, out, 1U | (count << 8));
}
#endif

#ifdef AFIB_HOST_CHECK
#include <stdio.h>
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    neorv32_uart0_setup(19200, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
#endif
#if defined(AFIB_CNN4_ONLY) && !defined(AFIB_HOST_CHECK)
    uint32_t cnn4_state = UINT32_C(0x73000004);
    fill_i8(buf0.bytes, 65U * 16U, &cnn4_state);
    fill_i8(buf1.bytes, 65U * 16U, &cnn4_state);
    run_residual(regs, &buf0, &buf1, &buf_skip, 65U, 16U);
    const metric_t *cnn4 = &metrics[0];
    LOG("AFIB_CNN4_ADD4,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
        cnn4->total, cnn4->p.setup, cnn4->p.move_in, cnn4->p.move_out_wait,
        cnn4->other, cnn4->p.mmio_r, cnn4->p.mmio_w, cnn4->hash, cnn4->errors, verify_cycles);
    LOG("AFIB_CNN4_EXTRA,%u,%u\n", cnn4->p.core, cnn4->p.polls);
    LOG("AFIB_MMIO_SW,%u,%u,%u,%u\n", total_mmio_r, total_mmio_w, verify_mmio_r, verify_mmio_w);
    LOG("END_AFIB_CNN4\n");
    return cnn4->errors != 0U;
#elif defined(AFIB_MINIMAL_BENCH) && !defined(AFIB_HOST_CHECK)
    typedef struct {
        int32_t bias[3];
        int32_t mult[3];
        uint32_t shift[3];
    } min_qparam_t;
    typedef union {
        int8_t bytes[MAX_W];
        uint32_t words[MAX_W / 4];
    } min_conv_w_t;
    static min_conv_w_t min_conv_w[19];
    static min_qparam_t min_qparams[29];

    uint32_t rng = UINT32_C(0x20261201);
    fill_i8(buf0.bytes, 2049U, &rng);

    // Pre-generate all CNN1 weights and quantization parameters in DMEM before t_start
    // so the timed window measures only inference (zero synthetic RNG overhead).
    {
        uint32_t wi = 0, qi = 0;
        // Red 1
        fill_i8(min_conv_w[wi++].bytes, KERNEL * 1U * 2U, &rng);
        fill_qparams(2U, &rng);
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
        ++qi;
        // Red 2
        for (uint32_t k = 0; k < 2U; ++k) {
            fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
            ++qi;
        }
        // 8 Blue residual blocks
        for (uint32_t b = 0; b < 8U; ++b) {
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
            ++qi;
            for (uint32_t k = 0; k < 2U; ++k) {
                fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
                fill_qparams(2U, &rng);
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
                ++qi;
            }
        }
        // Head: PreAct + Dense
        fill_qparams(2U, &rng);
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
        ++qi;
        fill_i8(w_buf.bytes, DENSE_W, &rng);
        fill_qparams(3U, &rng);
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
        ++qi;
    }

#ifdef AFIB_DENSE_CFU
    const unsigned cfu_vectors = cfu_self_test();
    if (cfu_vectors == 0U) {
        LOG("AFIB_MIN_ERROR,CFU_SELFTEST\n");
        return 1;
    }
    pack_dense_weights(w_buf.bytes, 1026U);
#endif

#define LOAD_MIN_QP(idx, ch) do { \
    for (uint32_t _c = 0; _c < (ch); ++_c) { \
        q_bias[_c] = min_qparams[(idx)].bias[_c]; \
        q_mult[_c] = min_qparams[(idx)].mult[_c]; \
        q_shift[_c] = min_qparams[(idx)].shift[_c]; \
    } \
} while (0)

    act_tensor_t *p_main = &buf0;
    act_tensor_t *p_next = &buf1;
    int8_t logits[3];
    uint32_t wi = 0, qi = 0;

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    LOAD_MIN_QP(qi, 2U); ++qi;
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 1U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
#endif
    ++wi;
    p_main = &buf1; p_next = &buf0;

    // Red 2: (2049 -> 1025, 2->2)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
    maxpool_2ch(p_main->bytes, buf_skip.bytes, 2049U, 2U);
#elif AFIB_VEC_ACCEL == 1
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    LOAD_MIN_QP(qi, 2U); ++qi;
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
#endif
    ++wi;
    LOAD_MIN_QP(qi, 2U); ++qi;
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
#else
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
#endif
    ++wi;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
    residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, 1025U * 2U);
#elif AFIB_VEC_ACCEL == 1
    residual_add_mmio_min(regs, p_main, &buf_skip, p_next, 1025U * 2U);
#else
    residual_add_dmem_min(regs, p_main, &buf_skip, p_next, 1025U * 2U);
#endif
    { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }

    // 8 Blue residual blocks
    uint32_t cur_len = 1025U;
    for (uint32_t b = 0; b < 8U; ++b) {
        const uint32_t ds = (b == 0U) ? 2U : 1U;
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        maxpool_2ch(p_main->bytes, buf_skip.bytes, cur_len, ds);
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
#elif AFIB_VEC_ACCEL == 1
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
#else
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
#ifdef AFIB_C_PURE
        conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
#else
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
#endif
        ++wi;
        LOAD_MIN_QP(qi, 2U); ++qi;
#ifdef AFIB_C_PURE
        conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
#else
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
#endif
        ++wi;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        avgpool_2ch(p_next->bytes, p_main->bytes, cur_len, ds);
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
#else
        pool_2ch_dmem_min(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
#endif
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, next_len * 2U);
#elif AFIB_VEC_ACCEL == 1
        residual_add_mmio_min(regs, p_main, &buf_skip, p_next, next_len * 2U);
#else
        residual_add_dmem_min(regs, p_main, &buf_skip, p_next, next_len * 2U);
#endif
        { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }
        cur_len = next_len;
    }

    // Head: PreAct ReLU + Dense(1026 -> 3)
    LOAD_MIN_QP(qi, 2U); ++qi;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
    preact_relu(p_main->bytes, p_next->bytes, 513U, 2U);
#elif AFIB_VEC_ACCEL == 1
    preact_relu_mmio_min(regs, p_main, p_next, 513U, 2U);
#else
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
#endif
    LOAD_MIN_QP(qi, 3U); ++qi;
#ifdef AFIB_DENSE_CFU
    dense_3_cfu(p_next->words, dense_w_packed, logits, 1026U);
#else
    dense_3(p_next->bytes, w_buf.bytes, logits, 1026U);
#endif
    const uint32_t t_end = cycle();
#undef LOAD_MIN_QP

    const uint32_t total_cycles = t_end - t_start;
    const uint32_t h_final = fnv1a(logits, 3U);

    // Post-window isolated comparison of Dense(1026->3): scalar C vs Xcfu dot4.
    int8_t dense_ref[3];
    const uint32_t td0 = cycle();
    dense_3(p_next->bytes, w_buf.bytes, dense_ref, 1026U);
    const uint32_t dense_sw_cycles = cycle() - td0;
#ifdef AFIB_DENSE_CFU
    int8_t dense_cfu_out[3];
    const uint32_t tc0 = cycle();
    dense_3_cfu(p_next->words, dense_w_packed, dense_cfu_out, 1026U);
    const uint32_t dense_cfu_cycles = cycle() - tc0;
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
                                         bytes_diff(logits, dense_ref, 3U);
    LOG("AFIB_DENSE_COMPARE,%u,%u,%u,%u\n",
        dense_sw_cycles, dense_cfu_cycles, dense_parity_errors, cfu_vectors);
#else
    LOG("AFIB_DENSE_COMPARE,%u,0,0,0\n", dense_sw_cycles);
#endif

    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
        total_cycles, (int)logits[0], (int)logits[1], (int)logits[2], h_final);
    LOG("END_AFIB_MIN\n");
    return 0;
#elif defined(AFIB_SWEEP_BENCH) && !defined(AFIB_HOST_CHECK)
    typedef struct { uint32_t len, ch; } shape_t;
    static const shape_t res_shapes[] = {
        {1,1}, {2,1}, {3,1}, {4,1},
        {1,2}, {2,2}, {3,2}, {4,2}, {6,2}, {8,2}, {12,2}, {16,2},
        {24,2}, {32,2}, {64,2}, {128,2}, {256,2}, {513,2}, {1025,2},
        {1,16}, {2,16}, {4,16}, {16,16}, {65,16}
    };
    static const shape_t pa_shapes[] = {
        {1,1}, {2,1}, {4,1}, {8,1}, {16,1}, {32,1}, {64,1},
        {1,2}, {2,2}, {3,2}, {4,2}, {6,2}, {8,2}, {12,2}, {16,2},
        {24,2}, {32,2}, {64,2}, {128,2}, {256,2}, {513,2}, {1025,2}
    };
    uint32_t rng = UINT32_C(0x20261202);
    uint32_t exp_r = 0, exp_w = 0, total_err = 0;

    for (uint32_t i = 0; i < sizeof(res_shapes) / sizeof(res_shapes[0]); ++i) {
        const uint32_t len = res_shapes[i].len, ch = res_shapes[i].ch;
        const uint32_t n = len * ch;
        const uint32_t words = (n + 3U) >> 2;
        uint32_t local_rng = (len == 65U && ch == 16U) ? UINT32_C(0x73000004) : rng;
        fill_i8(buf0.bytes, n, &local_rng);
        fill_i8(buf1.bytes, n, &local_rng);
        if (!(len == 65U && ch == 16U)) rng = local_rng;

        uint32_t t0 = cycle();
        residual_add(buf0.bytes, buf1.bytes, buf_skip.bytes, n);
        const uint32_t c_cpu = cycle() - t0;

        t0 = cycle();
        residual_add_mmio_min(regs, &buf0, &buf1, &buf_verify, n);
        const uint32_t c_mmio = cycle() - t0;
        const uint32_t err_mmio = bytes_diff(buf_verify.bytes, buf_skip.bytes, n);

        t0 = cycle();
        const uint32_t polls = residual_add_dmem_min(regs, &buf0, &buf1, &buf_verify, n);
        const uint32_t c_dmem = cycle() - t0;
        const uint32_t core_dmem = regs[REG_VDMEM_CYCLES];
        const uint32_t err_dmem = bytes_diff(buf_verify.bytes, buf_skip.bytes, n);
        const uint32_t h = fnv1a(buf_skip.bytes, n);

        const uint32_t mmio_r = words, mmio_w = 2U * words;
        const uint32_t dmem_r = polls, dmem_w = 4U;
        exp_r += mmio_r + dmem_r + 1U;
        exp_w += mmio_w + dmem_w;
        total_err += err_mmio + err_dmem;
        LOG("AFIB_SWEEP,residual_add,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
            len, ch, n, c_cpu, c_mmio, c_dmem, core_dmem,
            mmio_r, mmio_w, dmem_r, dmem_w, err_mmio, err_dmem, h);
    }

    for (uint32_t i = 0; i < sizeof(pa_shapes) / sizeof(pa_shapes[0]); ++i) {
        const uint32_t len = pa_shapes[i].len, ch = pa_shapes[i].ch;
        const uint32_t n = len * ch;
        const uint32_t words = (n + 3U) >> 2;
        fill_i8(buf0.bytes, n, &rng);
        fill_qparams(ch, &rng);

        uint32_t t0 = cycle();
        preact_relu(buf0.bytes, buf_skip.bytes, len, ch);
        const uint32_t c_cpu = cycle() - t0;

        t0 = cycle();
        preact_relu_mmio_min(regs, &buf0, &buf_verify, len, ch);
        const uint32_t c_mmio = cycle() - t0;
        const uint32_t err_mmio = bytes_diff(buf_verify.bytes, buf_skip.bytes, n);

        t0 = cycle();
        const uint32_t polls = preact_relu_dmem_min(regs, &buf0, &buf_verify, len, ch);
        const uint32_t c_dmem = cycle() - t0;
        const uint32_t core_dmem = regs[REG_VDMEM_CYCLES];
        const uint32_t err_dmem = bytes_diff(buf_verify.bytes, buf_skip.bytes, n);
        const uint32_t h = fnv1a(buf_skip.bytes, n);

        const uint32_t mmio_r = words, mmio_w = 7U + words;
        const uint32_t dmem_r = polls, dmem_w = (3U * ch + 1U) + 3U;
        exp_r += mmio_r + dmem_r + 1U;
        exp_w += mmio_w + dmem_w;
        total_err += err_mmio + err_dmem;
        LOG("AFIB_SWEEP,preact_relu,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
            len, ch, n, c_cpu, c_mmio, c_dmem, core_dmem,
            mmio_r, mmio_w, dmem_r, dmem_w, err_mmio, err_dmem, h);
    }

    LOG("AFIB_SWEEP_TOTAL,%u,%u,%u\n", exp_r, exp_w, total_err);
    LOG("END_AFIB_SWEEP\n");
    return total_err != 0U;
#else
    uint32_t rng = UINT32_C(0x20261201);
#ifdef AFIB_DDR2_CNN1
    const uint32_t input_mode = neorv32_gpio_port_get() & 3U;
    uint32_t input_load_cycles = 0, input_request_cycles = 0;
    // Advance the same RNG for weights and quantization in every mode.
    fill_i8(input_mode ? buf_skip.bytes : buf0.bytes, INPUT_SAMPLES, &rng);
#else
    fill_i8(buf0.bytes, 2049U, &rng);
#endif

    act_tensor_t *p_main = &buf0;
    act_tensor_t *p_next = &buf1;
    uint32_t conv_cyc = 0, hw_red1 = 0, stage_xor = 0;
    uint32_t sw_red1 = 0, parity_errors = 0;

    const uint32_t t_start = cycle();
#ifdef AFIB_DDR2_CNN1
    if (input_mode) {
        if (input_from_ddr2(input_mode, &input_request_cycles)) {
            LOG("AFIB_E2E_ERROR,DDR2_INPUT\n");
            return 1;
        }
        input_load_cycles = cycle() - t_start;
        neorv32_gpio_port_set(1U);
    }
#endif
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
        LOG("AFIB_E2E_ERROR,RED1\n");
        return 1;
    }
    conv_cyc += hw_red1;
#ifndef AFIB_DDR2_CNN1
    // Inline Red 1 C parity check using exact same weights/qparams still in w_buf/q_*
    const uint32_t tc0 = cycle();
    conv1d_sw(p_main->bytes, w_buf.bytes, buf_skip.bytes, 2049U, 1U, 2U, 1U, 0);
    sw_red1 = cycle() - tc0;
    verify_cycles += sw_red1;
#endif
    const uint32_t h_red1_hw = hash_outside(p_next->bytes, 2049U * 2U);
#ifndef AFIB_DDR2_CNN1
    const uint32_t h_red1_sw = hash_outside(buf_skip.bytes, 2049U * 2U);
#endif
    stage_xor ^= h_red1_hw;
    p_main = &buf1; p_next = &buf0;

#ifndef AFIB_HOST_CHECK
    // Red 2: (2049 -> 1025, 2->2)
    run_pool(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    run_residual(regs, p_main, &buf_skip, p_next, 1025U, 2U);
    { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }
    stage_xor ^= hash_outside(p_main->bytes, 1025U * 2U);

    // 8 Blue residual blocks (block 0: 1025->513 s=2; blocks 1..7: 513->513 s=1)
    uint32_t cur_len = 1025U;
    for (uint32_t b = 0; b < 8U; ++b) {
        const uint32_t ds = (b == 0U) ? 2U : 1U;
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
        run_pool(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
        fill_qparams(2U, &rng);
        run_preact(regs, p_main, p_next, cur_len, 2U);
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
        if (run_conv_layer(regs, &rng, p_main, p_next, cur_len, 2U, 1U, -128, &conv_cyc)) return 1;
        run_pool(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
        run_residual(regs, p_main, &buf_skip, p_next, next_len, 2U);
        { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }
        cur_len = next_len;
        stage_xor ^= hash_outside(p_main->bytes, cur_len * 2U);
    }

    // Head: PreAct ReLU + Dense(1026 -> 3)
    fill_qparams(2U, &rng);
    run_preact(regs, p_main, p_next, 513U, 2U);
#else
    // Red 2: (2049 -> 1025, 2->2)
    maxpool_2ch(p_main->bytes, buf_skip.bytes, 2049U, 2U);
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, 1025U * 2U);
    { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }
    stage_xor ^= hash_outside(p_main->bytes, 1025U * 2U);

    // 8 Blue residual blocks (block 0: 1025->513 s=2; blocks 1..7: 513->513 s=1)
    uint32_t cur_len = 1025U;
    for (uint32_t b = 0; b < 8U; ++b) {
        const uint32_t ds = (b == 0U) ? 2U : 1U;
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
        maxpool_2ch(p_main->bytes, buf_skip.bytes, cur_len, ds);
        fill_qparams(2U, &rng);
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
        if (run_conv_layer(regs, &rng, p_main, p_next, cur_len, 2U, 1U, -128, &conv_cyc)) return 1;
        avgpool_2ch(p_next->bytes, p_main->bytes, cur_len, ds);
        residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, next_len * 2U);
        { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }
        cur_len = next_len;
        stage_xor ^= hash_outside(p_main->bytes, cur_len * 2U);
    }

    // Head: PreAct ReLU + Dense(1026 -> 3)
    fill_qparams(2U, &rng);
    preact_relu(p_main->bytes, p_next->bytes, 513U, 2U);
#endif
    fill_i8(w_buf.bytes, DENSE_W, &rng);
    fill_qparams(3U, &rng);
    int8_t logits[3];
#ifdef AFIB_HOST_CHECK
    dense_3(p_next->bytes, w_buf.bytes, logits, 1026U);
#else
    run_dense(p_next->bytes, w_buf.bytes, logits, 1026U);
#endif
    const uint32_t t_end = cycle();

    // All alternate-route checks and hashes are outside the performance window.
    const uint32_t total_e2e = (t_end - t_start) - verify_cycles;
    const uint32_t non_conv = total_e2e - conv_cyc;
    const uint32_t h_final = hash_outside(logits, 3U);

#ifdef AFIB_DDR2_CNN1
    LOG("CNN1_DDR_RED1,%u,%u\n", hw_red1, h_red1_hw);
    LOG("CNN1_DDR_INPUT,%u,%u,%u\n", input_mode, input_request_cycles, input_load_cycles);
#else
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
#endif
    LOG("AFIB_E2E_RESULT,%u,%u,%u,%d,%d,%d,%u,%u\n",
        total_e2e, conv_cyc, non_conv,
        (int)logits[0], (int)logits[1], (int)logits[2], h_final, stage_xor);
#ifndef AFIB_HOST_CHECK
    for (uint32_t i = 0; i < metric_count; ++i) {
        const metric_t *m = &metrics[i];
        parity_errors += m->errors;
        LOG("AFIB_OP,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
            m->kind, m->index, m->len, m->ch, m->stride, m->total,
            m->p.setup, m->p.move_in, m->p.move_out_wait, m->p.core, m->other,
            m->p.mmio_r, m->p.mmio_w, m->p.polls, m->hash, m->errors);
    }
    LOG("AFIB_PARITY,%u\n", parity_errors);
    LOG("AFIB_MMIO_SW,%u,%u,%u,%u\n", total_mmio_r, total_mmio_w, verify_mmio_r, verify_mmio_w);
    LOG("AFIB_WINDOW,%u\n", verify_cycles);
#endif
    LOG("END_AFIB_E2E\n");
#if defined(AFIB_DDR2_CNN1) && defined(UART0_SIM_MODE)
    neorv32_gpio_port_set(UINT32_C(0x80000000));
#endif
#ifdef AFIB_DDR2_CNN1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
