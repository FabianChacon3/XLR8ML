/* NEORV32 ISA & Microarchitecture Exploration Benchmark for XLR8ML.
 * Runs 4 real integer TinyML/ECG kernels (+ optional K5 FP32 probe for Zfinx vs soft-float)
 * directly on NEORV32 (6232d44c) at 100 MHz with 64 KiB IMEM / 64 KiB DMEM and no caches.
 * All expected FNV-1a hashes come from host Python oracle (oracle.py -> explore_vectors.h).
 */
#include <stdint.h>
#include <neorv32.h>
#include "explore_vectors.h"

static int8_t __attribute__((aligned(4))) g_z[EXP_ECG_LEN + 3];
static int8_t __attribute__((aligned(4))) g_conv_out[EXP_CONV_LEN * 2 + 4];
static int8_t __attribute__((aligned(4))) g_vec_res[EXP_VEC_LEN * 2 + 4];
static int8_t __attribute__((aligned(4))) g_vec_pa[EXP_VEC_LEN * 2 + 4];
static int8_t __attribute__((aligned(4))) g_vec_out[EXP_VEC_LEN + 4];

static inline uint32_t rd_mcycle(void) {
  return neorv32_cpu_csr_read(CSR_MCYCLE);
}

static inline uint32_t rd_minstret(void) {
  return neorv32_cpu_csr_read(CSR_MINSTRET);
}

static uint32_t fnv1a_i8(const int8_t *data, uint32_t count) {
  uint32_t h = UINT32_C(2166136261);
  for (uint32_t i = 0; i < count; ++i) {
    h = (h ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
  }
  return h;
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

/* K1: Exact integer z-score Q12 -> INT8 from afib_real_e2e */
static __attribute__((noinline)) void k1_zscore(const int16_t *in_q12, int8_t *out_i8, uint32_t len) {
  int64_t sum = 0;
  for (uint32_t i = 0; i < len; ++i) sum += (int64_t)in_q12[i];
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

static inline int8_t requant_sample(int32_t raw, int32_t bias, int32_t mult, int32_t exp, int32_t clamp_min) {
  int32_t corrected = raw + bias;
  uint32_t rshift = 0U;
  if (exp > 0) {
    corrected = (int32_t)((uint32_t)corrected << exp);
  } else {
    rshift = (uint32_t)(-exp);
  }
  const int64_t product = (int64_t)corrected * (int64_t)mult;
  const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
  int32_t q;
  if (rshift > 0U) {
    const uint32_t mask = (UINT32_C(1) << rshift) - 1U;
    const uint32_t threshold = (mask >> 1) + (uint32_t)(high < 0);
    q = (high >> rshift) + (int32_t)(((uint32_t)high & mask) > threshold);
  } else {
    q = high;
  }
  return q < clamp_min ? (int8_t)clamp_min : (q > 127 ? 127 : (int8_t)q);
}

#ifdef USE_CFU_DOT4
static inline int32_t cfu_dot4(uint32_t a, uint32_t b) {
  int32_t res;
  __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2" : "=r"(res) : "r"(a), "r"(b));
  return res;
}
#endif

/* K2: Dense(1026 -> 3) INT8 using scalar C or Xcfu dot4 */
static __attribute__((noinline)) void k2_dense(const int8_t *in_i8, int8_t logits[3]) {
#ifdef USE_CFU_DOT4
  const uint32_t *in_words = (const uint32_t *)(const void *)in_i8;
  const uint32_t full_words = EXP_DENSE_LEN >> 2;
  for (uint32_t c = 0; c < 3U; ++c) {
    int32_t sum = 0;
    const uint32_t *wc = kExpDenseWPacked[c];
    for (uint32_t wi = 0; wi < full_words; ++wi) {
      sum += cfu_dot4(in_words[wi], wc[wi]);
    }
    sum += cfu_dot4(in_words[full_words] & UINT32_C(0x0000ffff), wc[full_words]);
    logits[c] = requant_sample(sum, kExpDenseBias[c], kExpDenseMult[c], kExpDenseExp[c], -128);
  }
#else
  for (uint32_t c = 0; c < 3U; ++c) {
    int32_t sum = 0;
    const uint32_t *wc = kExpDenseWPacked[c];
    for (uint32_t wi = 0; wi < 257U; ++wi) {
      const uint32_t ww = wc[wi];
      for (uint32_t k = 0; k < 4U; ++k) {
        const uint32_t idx = wi * 4U + k;
        if (idx < EXP_DENSE_LEN) {
          sum += (int32_t)in_i8[idx] * (int32_t)(int8_t)((ww >> (8U * k)) & 0xffU);
        }
      }
    }
    logits[c] = requant_sample(sum, kExpDenseBias[c], kExpDenseMult[c], kExpDenseExp[c], -128);
  }
#endif
}

/* K3: Conv1D(len=256, Cin=2, Cout=2, K=16, pad_left=7, clamp_min=0) + requant INT8 */
static __attribute__((noinline)) void k3_conv1d_sw(const int8_t *in_i8, int8_t *out_i8) {
  const int8_t *wb = (const int8_t *)(const void *)kExpConvW;
  for (int32_t pos = 0; pos < (int32_t)EXP_CONV_LEN; ++pos) {
    for (int32_t oc = 0; oc < 2; ++oc) {
      int32_t acc = 0;
      for (int32_t tap = 0; tap < 16; ++tap) {
        const int32_t t = pos - 7 + tap;
        if (t >= 0 && t < (int32_t)EXP_CONV_LEN) {
          acc += (int32_t)in_i8[t * 2 + 0] * (int32_t)wb[(tap * 2 + 0) * 2 + oc];
          acc += (int32_t)in_i8[t * 2 + 1] * (int32_t)wb[(tap * 2 + 1) * 2 + oc];
        }
      }
      out_i8[pos * 2 + oc] = requant_sample(acc, kExpConvBias[oc], kExpConvMult[oc], kExpConvExp[oc], 0);
    }
  }
}

/* K4: Residual Add (69,59) + PreAct ReLU + MaxPool2 (stride=2) on 512x2 = 1024 B */
static __attribute__((noinline)) void k4_vec_sw(const int8_t *a, const int8_t *b, int8_t *out) {
  const uint32_t total = EXP_VEC_LEN * 2U;
  for (uint32_t i = 0; i < total; ++i) {
    int32_t prod = 69 * (int32_t)a[i] + 59 * (int32_t)b[i];
    int32_t inc = (prod < 0) ? (((prod & 0x40) != 0 && (prod & 0x3f) != 0) ? 1 : 0)
                             : ((prod & 0x40) != 0 ? 1 : 0);
    int32_t q = (prod >> 7) + inc;
    if (q < -128) q = -128;
    else if (q > 127) q = 127;
    g_vec_res[i] = (int8_t)q;
  }
  for (uint32_t pos = 0; pos < EXP_VEC_LEN; ++pos) {
    for (uint32_t c = 0; c < 2U; ++c) {
      const uint32_t idx = pos * 2U + c;
      g_vec_pa[idx] = requant_sample((int32_t)g_vec_res[idx], kExpPaBias[c], kExpPaMult[c], kExpPaExp[c], 0);
    }
  }
  for (uint32_t p = 0; p < EXP_VEC_LEN / 2U; ++p) {
    for (uint32_t c = 0; c < 2U; ++c) {
      int8_t v0 = g_vec_pa[(2U * p) * 2U + c];
      int8_t v1 = g_vec_pa[(2U * p + 1U) * 2U + c];
      out[p * 2U + c] = (v0 >= v1) ? v0 : v1;
    }
  }
}

#ifdef RUN_FP32_PROBE
/* K5 (N2 soft-float vs N7 Zfinx only): FP32 energy/variance accumulation (fadd/fsub/fmul/fcvt only, no fdiv/fsqrt) */
static __attribute__((noinline)) uint32_t k5_fp32_energy(const int16_t *in_q12, uint32_t len) {
  float sum = 0.0f;
  for (uint32_t i = 0; i < len; ++i) {
    sum += (float)in_q12[i];
  }
  const float inv_n = 1.0f / 2049.0f; /* compile-time constant -> no fdiv instruction */
  const float mean = sum * inv_n;
  float var_sum = 0.0f;
  for (uint32_t i = 0; i < len; ++i) {
    float d = (float)in_q12[i] - mean;
    var_sum += d * d;
  }
  return (uint32_t)(int32_t)(var_sum * inv_n);
}
#endif

static void report_kernel(const char *name, uint32_t cyc, uint32_t ins, uint32_t hash, uint32_t exp_hash) {
  neorv32_uart0_printf("EXPLORE_K,%s,cycles=%u,instret=%u,hash=0x%x,ok=%u\n",
                       name, cyc, ins, hash, (hash == exp_hash) ? 1U : 0U);
}

int main(void) {
  neorv32_rte_setup();
  neorv32_uart0_setup(19200, 0);
  neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, (1U << CSR_MCOUNTINHIBIT_CY) | (1U << CSR_MCOUNTINHIBIT_IR));

  uint32_t misa    = neorv32_cpu_csr_read(CSR_MISA);
  uint32_t mxisa   = neorv32_cpu_csr_read(CSR_MXISA);
  uint32_t marchid = neorv32_cpu_csr_read(CSR_MARCHID);
  uint32_t mimpid  = neorv32_cpu_csr_read(CSR_MIMPID);
  neorv32_uart0_printf("EXPLORE_ISA,misa=0x%x,mxisa=0x%x,marchid=0x%x,mimpid=0x%x\n",
                       misa, mxisa, marchid, mimpid);

  uint32_t c0, c1, i0, i1, h;

  /* K1: z-score */
  c0 = rd_mcycle(); i0 = rd_minstret();
  k1_zscore(kExpEcgRaw, g_z, EXP_ECG_LEN);
  c1 = rd_mcycle(); i1 = rd_minstret();
  h = fnv1a_i8(g_z, EXP_ECG_LEN);
  report_kernel("K1_zscore", c1 - c0, i1 - i0, h, EXP_K1_HASH);

  /* K2: Dense(1026 -> 3) */
  int8_t logits[3] = {0, 0, 0};
  c0 = rd_mcycle(); i0 = rd_minstret();
  k2_dense(g_z, logits);
  c1 = rd_mcycle(); i1 = rd_minstret();
  h = fnv1a_i8(logits, 3U);
  report_kernel("K2_dense", c1 - c0, i1 - i0, h, EXP_K2_HASH);

  /* K3: Conv1D SW */
  c0 = rd_mcycle(); i0 = rd_minstret();
  k3_conv1d_sw(g_z, g_conv_out);
  c1 = rd_mcycle(); i1 = rd_minstret();
  h = fnv1a_i8(g_conv_out, EXP_CONV_LEN * 2U);
  report_kernel("K3_conv1d_sw", c1 - c0, i1 - i0, h, EXP_K3_HASH);

  /* K4: Vec SW */
  c0 = rd_mcycle(); i0 = rd_minstret();
  k4_vec_sw(g_z, &g_z[512], g_vec_out);
  c1 = rd_mcycle(); i1 = rd_minstret();
  h = fnv1a_i8(g_vec_out, EXP_VEC_LEN);
  report_kernel("K4_vec_sw", c1 - c0, i1 - i0, h, EXP_K4_HASH);

#ifdef RUN_FP32_PROBE
  c0 = rd_mcycle(); i0 = rd_minstret();
  uint32_t var_fp = k5_fp32_energy(kExpEcgRaw, EXP_ECG_LEN);
  c1 = rd_mcycle(); i1 = rd_minstret();
  neorv32_uart0_printf("EXPLORE_FP32,cycles=%u,instret=%u,var_int=%u\n",
                       c1 - c0, i1 - i0, var_fp);
#endif

  neorv32_uart0_printf("EXPLORE_END\n");
  return 0;
}
