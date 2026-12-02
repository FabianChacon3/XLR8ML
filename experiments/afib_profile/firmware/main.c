#include <stdint.h>
#ifndef AFIB_HOST_CHECK
#include <neorv32.h>
#endif

#ifndef AFIB_GROUP
#define AFIB_GROUP 0
#endif

enum {
    KERNEL = 16,
    PAD_LEFT = 7,
    MAX_ACT = 4100,
    MAX_ACC = 4100,
    MAX_W = 4096,
    MAX_C = 16,
};

static int8_t buf_a[MAX_ACT];
#if AFIB_GROUP == 0
static int8_t buf_b[MAX_ACT];
#endif
static int8_t buf_out[MAX_ACT];
static int32_t acc_buf[MAX_ACC];
static int8_t weights[MAX_W];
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
#ifdef AFIB_HOST_CHECK
    return 100U;
#else
    uint32_t value;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    return value;
#endif
}

static __attribute__((noinline)) void conv1d_mac(
    const int8_t *in, const int8_t *w, int32_t *out,
    uint32_t len_in, uint32_t len_out, uint32_t c_in, uint32_t c_out, uint32_t stride) {
    for (uint32_t pos = 0; pos < len_out; ++pos) {
        const int32_t first_in = (int32_t)(pos * stride) - PAD_LEFT;
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
        int32_t sums[MAX_C] = {0};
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
            out[pos * c_out + oc] = sums[oc];
    }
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

static __attribute__((noinline)) void requantize_i32(
    const int32_t *in, int8_t *out, uint32_t len, uint32_t ch, int32_t clamp_min) {
    for (uint32_t pos = 0; pos < len; ++pos) {
        for (uint32_t c = 0; c < ch; ++c)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
    }
}

#if AFIB_GROUP == 0
static __attribute__((noinline)) void preact_relu_i8(
    const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t pos = 0; pos < len; ++pos) {
        for (uint32_t c = 0; c < ch; ++c)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    }
}

static __attribute__((noinline)) void avgpool1d(
    const int8_t *in, int8_t *out, uint32_t len_in, uint32_t len_out, uint32_t ch, uint32_t stride) {
    for (uint32_t pos = 0; pos < len_out; ++pos) {
        const uint32_t i0 = pos * stride;
        if (i0 + 1U < len_in) {
            for (uint32_t c = 0; c < ch; ++c) {
                const int32_t sum = (int32_t)in[i0 * ch + c] + (int32_t)in[(i0 + 1U) * ch + c];
                out[pos * ch + c] = (int8_t)(sum / 2);
            }
        } else {
            for (uint32_t c = 0; c < ch; ++c)
                out[pos * ch + c] = in[i0 * ch + c];
        }
    }
}

static __attribute__((noinline)) void maxpool1d(
    const int8_t *in, int8_t *out, uint32_t len_in, uint32_t len_out,
    uint32_t c_in, uint32_t c_out, uint32_t stride) {
    for (uint32_t pos = 0; pos < len_out; ++pos) {
        const uint32_t i0 = pos * stride;
        const int has_next = i0 + 1U < len_in;
        for (uint32_t c = 0; c < c_in; ++c) {
            int8_t v = in[i0 * c_in + c];
            if (has_next) {
                const int8_t v1 = in[(i0 + 1U) * c_in + c];
                if (v1 > v) v = v1;
            }
            out[pos * c_out + c] = v;
        }
        for (uint32_t c = c_in; c < c_out; ++c)
            out[pos * c_out + c] = 0;
    }
}

static __attribute__((noinline)) void residual_add_i8(
    const int8_t *a, const int8_t *b, int8_t *out, uint32_t count,
    int32_t mult_a, int32_t mult_b) {
    for (uint32_t i = 0; i < count; ++i) {
        const int64_t prod = ((int64_t)a[i] << 16) * mult_a + ((int64_t)b[i] << 16) * mult_b;
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    }
}

static __attribute__((noinline)) void dense_i8(
    const int8_t *in, const int8_t *w, int8_t *out, uint32_t flat_len, uint32_t classes) {
    for (uint32_t c = 0; c < classes; ++c) {
        int32_t sum = 0;
        const int8_t *wc = w + c * flat_len;
        for (uint32_t i = 0; i < flat_len; ++i)
            sum += (int32_t)in[i] * (int32_t)wc[i];
        out[c] = requant_sample(sum, c, -128);
    }
}
#endif

#ifdef AFIB_HOST_CHECK
#include <stdio.h>
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
                       uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    uint32_t state = UINT32_C(0x6432a567) + id;
    fill_i8(buf_a, len_in * c_in, &state);
    fill_i8(weights, KERNEL * c_in * c_out, &state);
    fill_qparams(c_out, &state);
    const uint32_t t0 = cycle();
    conv1d_mac(buf_a, weights, acc_buf, len_in, len_out, c_in, c_out, stride);
    const uint32_t t1 = cycle();
    requantize_i32(acc_buf, buf_out, len_out, c_out, clamp_min);
    const uint32_t t2 = cycle();
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
        id, len_in, len_out, c_in, c_out, stride, t1 - t0, t2 - t1, fnv1a(buf_out, len_out * c_out));
}

#if AFIB_GROUP == 0
static void bench_avg(uint32_t id, uint32_t len_in, uint32_t ch, uint32_t stride) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    uint32_t state = UINT32_C(0x71000000) + id;
    fill_i8(buf_a, len_in * ch, &state);
    const uint32_t t0 = cycle();
    avgpool1d(buf_a, buf_out, len_in, len_out, ch, stride);
    const uint32_t t1 = cycle();
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
        id, len_in, len_out, ch, ch, stride, t1 - t0, fnv1a(buf_out, len_out * ch));
}

static void bench_max(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    uint32_t state = UINT32_C(0x72000000) + id;
    fill_i8(buf_a, len_in * c_in, &state);
    const uint32_t t0 = cycle();
    maxpool1d(buf_a, buf_out, len_in, len_out, c_in, c_out, stride);
    const uint32_t t1 = cycle();
    LOG("AFIB_POOL,max,%u,%u,%u,%u,%u,%u,%u,%u\n",
        id, len_in, len_out, c_in, c_out, stride, t1 - t0, fnv1a(buf_out, len_out * c_out));
}

static void bench_vec(uint32_t id, uint32_t len, uint32_t ch) {
    uint32_t state = UINT32_C(0x73000000) + id;
    fill_i8(buf_a, len * ch, &state);
    fill_i8(buf_b, len * ch, &state);
    fill_qparams(ch, &state);
    const int32_t ma = INT32_C(0x45000000);
    const int32_t mb = INT32_C(0x3b000000);
    const uint32_t t0 = cycle();
    preact_relu_i8(buf_a, buf_out, len, ch);
    const uint32_t t1 = cycle();
    const uint32_t h_relu = fnv1a(buf_out, len * ch);
    const uint32_t t2 = cycle();
    residual_add_i8(buf_a, buf_b, buf_out, len * ch, ma, mb);
    const uint32_t t3 = cycle();
    LOG("AFIB_VEC,relu,%u,%u,%u,%u,%u\n", id, len, ch, t1 - t0, h_relu);
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
}

static void bench_dense(uint32_t id, uint32_t flat_len, uint32_t classes) {
    uint32_t state = UINT32_C(0x74000000) + id;
    fill_i8(buf_a, flat_len, &state);
    fill_i8(weights, flat_len * classes, &state);
    fill_qparams(classes, &state);
    const uint32_t t0 = cycle();
    dense_i8(buf_a, weights, buf_out, flat_len, classes);
    const uint32_t t1 = cycle();
    LOG("AFIB_DENSE,%u,%u,%u,%u,%u\n", id, flat_len, classes, t1 - t0, fnv1a(buf_out, classes));
}
#endif

int main(void) {
#ifndef AFIB_HOST_CHECK
    neorv32_rte_setup();
    neorv32_uart0_setup(19200, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
#endif

#if AFIB_GROUP == 0
    bench_conv(0, 2049, 1, 2, 1, 0);
    bench_conv(1, 2049, 2, 2, 1, 0);
    bench_conv(2, 2049, 2, 2, 2, -128);
    bench_conv(3, 1025, 2, 2, 1, 0);
    bench_conv(4, 513, 2, 2, 1, 0);
    bench_conv(5, 513, 2, 4, 1, 0);

    bench_avg(0, 1025, 2, 2);
    bench_avg(1, 513, 2, 1);
    bench_avg(2, 513, 4, 2);
    bench_avg(3, 257, 4, 1);
    bench_avg(4, 257, 8, 2);
    bench_avg(5, 129, 8, 1);
    bench_avg(6, 129, 16, 2);

    bench_max(0, 2049, 2, 2, 2);
    bench_max(1, 1025, 2, 2, 2);
    bench_max(2, 513, 2, 2, 1);
    bench_max(3, 513, 2, 4, 2);
    bench_max(4, 257, 4, 4, 1);
    bench_max(5, 257, 4, 8, 2);
    bench_max(6, 129, 8, 8, 1);
    bench_max(7, 129, 8, 16, 2);

    bench_vec(0, 1025, 2);
    bench_vec(1, 513, 2);
    bench_vec(2, 257, 4);
    bench_vec(3, 129, 8);
    bench_vec(4, 65, 16);

    bench_dense(0, 1026, 3);
    bench_dense(1, 1040, 3);
#elif AFIB_GROUP == 1
    bench_conv(6, 513, 4, 4, 1, -128);
    bench_conv(7, 257, 4, 4, 1, 0);
    bench_conv(8, 257, 4, 8, 1, 0);
    bench_conv(9, 257, 8, 8, 1, -128);
#elif AFIB_GROUP == 2
    bench_conv(10, 129, 8, 8, 1, 0);
    bench_conv(11, 129, 8, 16, 1, 0);
    bench_conv(12, 129, 16, 16, 1, -128);
#else
#error "Unsupported AFIB_GROUP"
#endif

    LOG("AFIB_DONE,%u\n", (uint32_t)AFIB_GROUP);
#if !defined(AFIB_HOST_CHECK) && defined(UART0_SIM_MODE)
    neorv32_gpio_port_set(UINT32_C(0x80000000));
#endif
    return 0;
}
