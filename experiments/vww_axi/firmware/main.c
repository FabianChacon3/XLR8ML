#include <stdbool.h>
#include <stdint.h>

#include <neorv32.h>

#include "vww_layer.h"

#ifndef VWW_BLOCKS
#define VWW_BLOCKS 576
#endif

enum {
    PIXELS_PER_BLOCK = 4,
    INPUT_CHANNELS = 8,
    OUTPUT_CHANNELS = 16,
    OUTPUT_TILE_CHANNELS = 4,
    TILES_PER_BLOCK = OUTPUT_CHANNELS / OUTPUT_TILE_CHANNELS,
    BLOCK_INPUTS = PIXELS_PER_BLOCK * INPUT_CHANNELS,
    BLOCK_OUTPUTS = PIXELS_PER_BLOCK * OUTPUT_CHANNELS,

    START_WORD = 0x00 / 4,
    STATUS_WORD = 0x04 / 4,
    A_FIRST_WORD = 0x10 / 4,
    B_FIRST_WORD = 0x40 / 4,
    C_FIRST_WORD = 0x80 / 4,
    POLL_LIMIT = 512,
    UART_BAUD = 19200,
};

#define AXI_GEMM_BASE UINT32_C(0xf0000000)
#define FNV_OFFSET UINT32_C(2166136261)
#define FNV_PRIME UINT32_C(16777619)

_Static_assert(VWW_BLOCKS >= 1 && VWW_BLOCKS <= 576,
               "VWW_BLOCKS selects a prefix of the 48 by 48 layer");

struct timing {
    uint32_t total;
    uint32_t min;
    uint32_t max;
};

#ifdef VWW_WEIGHT_REUSE
_Static_assert(VWW_WEIGHT_REUSE >= 1 && VWW_WEIGHT_REUSE <= 576,
               "The resident weight refill interval is measured in blocks.");
_Static_assert(VWW_ACTIVE_PIXELS >= 1 && VWW_ACTIVE_PIXELS <= PIXELS_PER_BLOCK,
               "The active rows of a tile select up to four pixels.");
// Read the configuration once, so GCC keeps the same measured loops across settings.
static const volatile uint32_t configured_weight_reuse = VWW_WEIGHT_REUSE;
static const volatile uint32_t configured_active_pixels = VWW_ACTIVE_PIXELS;
static const uint8_t weight_bank_first[TILES_PER_BLOCK] = {
    B_FIRST_WORD, 0x60 / 4, 0xc0 / 4, 0xe0 / 4,
};
#endif

static int32_t corrected_bias[OUTPUT_CHANNELS];
static int8_t input_block[BLOCK_INPUTS];
static int8_t output_sw[BLOCK_OUTPUTS];
static int8_t output_axi[BLOCK_OUTPUTS];
#ifdef VWW_CFU
static int8_t output_cfu[BLOCK_OUTPUTS];
static uint32_t packed_weights[OUTPUT_CHANNELS][INPUT_CHANNELS / 4];
#endif

static inline uint64_t read_cycles(void) {
    __asm__ volatile ("" ::: "memory");
    const uint64_t value = neorv32_cpu_get_cycle();
    __asm__ volatile ("" ::: "memory");
    return value;
}

#ifdef VWW_PROFILE_PHASES
enum {
    PHASE_WINDOWS_PER_BLOCK = 1 + 4 * TILES_PER_BLOCK,
};

static struct {
    uint32_t activation_load;
    uint32_t weight_load;
    uint32_t start_wait;
    uint32_t accumulator_read;
    uint32_t requantize;
} phase_cycles;

static inline uint32_t phase_cycle(void) {
    uint32_t value;
    // Each phase is shorter than one wrap of the RV32 low counter.
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    return value;
}
#endif

static void prepare_bias(void) {
    for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
        int32_t weight_sum = 0;
        for (uint32_t k = 0; k < INPUT_CHANNELS; ++k) {
            weight_sum += vww_weights[channel][k];
        }
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
    }
}

static inline int32_t saturating_rounding_doubling_high_mul(int32_t value,
                                                             int32_t multiplier) {
    if (value == INT32_MIN && multiplier == INT32_MIN) {
        return INT32_MAX;
    }
    const int64_t product = (int64_t)value * multiplier;
    const int64_t half = INT64_C(1) << 30;
    const int64_t nudge = product >= 0 ? half : 1 - half;
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
}

static inline int32_t rounding_divide_by_power_of_two(int32_t value, uint32_t exponent) {
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
    const uint32_t remainder = (uint32_t)value & mask;
    const uint32_t threshold = (mask >> 1) + (value < 0);
    return (value >> exponent) + (remainder > threshold);
}

static inline int8_t requantize(int32_t acc, uint32_t channel) {
    const int32_t shift = vww_shift[channel];
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
    // Match TFLite's integer convolution default double-rounding path.
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
    if (result < VWW_ACT_MIN) {
        result = VWW_ACT_MIN;
    }
    if (result > VWW_ACT_MAX) {
        result = VWW_ACT_MAX;
    }
    return (int8_t)result;
}

static __attribute__((noinline)) void layer_sw(const int8_t *restrict input,
                                                int8_t *restrict output,
                                                uint32_t active_pixels) {
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
        const int8_t *const a = &input[pixel * INPUT_CHANNELS];
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
            const int8_t *const weights = vww_weights[channel];
            int32_t acc = corrected_bias[channel];
            for (uint32_t k = 0; k < INPUT_CHANNELS; ++k) {
                acc += (int32_t)a[k] * weights[k];
            }
            output[pixel * OUTPUT_CHANNELS + channel] = requantize(acc, channel);
        }
    }
}

static inline uint32_t pack4(int8_t first, int8_t second, int8_t third, int8_t fourth) {
    return (uint32_t)(uint8_t)first |
           ((uint32_t)(uint8_t)second << 8) |
           ((uint32_t)(uint8_t)third << 16) |
           ((uint32_t)(uint8_t)fourth << 24);
}

#ifdef VWW_CFU
_Static_assert(INPUT_CHANNELS == 8, "The CFU kernel maps each output to two dot4s.");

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
            neorv32_uart0_printf("VWW_ERROR,CFU_VECTOR,%u\n", i);
            return 0;
        }
    }
    return count;
}

static __attribute__((noinline)) void prepare_cfu_weights(void) {
    for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
        const int8_t *const w = vww_weights[channel];
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
    }
}

static __attribute__((noinline)) void layer_cfu(const int8_t *restrict input,
                                              int8_t *restrict output,
                                              uint32_t active_pixels) {
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
        const int8_t *const a = input + pixel * INPUT_CHANNELS;
        const uint32_t lo = pack4(a[0], a[1], a[2], a[3]);
        const uint32_t hi = pack4(a[4], a[5], a[6], a[7]);
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
            const uint32_t *const w = packed_weights[channel];
            const int32_t acc = corrected_bias[channel] + dot4(lo, w[0]) + dot4(hi, w[1]);
            output[pixel * OUTPUT_CHANNELS + channel] = requantize(acc, channel);
        }
    }
}
#endif

static __attribute__((noinline)) uint32_t layer_axi(const int8_t *restrict input,
                                                     int8_t *restrict output,
                                                     uint32_t active_pixels,
                                                     bool reload_weights) {
#ifndef VWW_WEIGHT_REUSE
    (void)reload_weights;
#endif
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)AXI_GEMM_BASE;
#ifdef VWW_PROFILE_PHASES
    const uint32_t activation_start = phase_cycle();
#endif
    // All four output-channel groups consume the same activation block.
    for (uint32_t word = 0; word < BLOCK_INPUTS / 4U; ++word) {
        const int8_t *const a = &input[4U * word];
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
    }

#ifdef VWW_PROFILE_PHASES
    phase_cycles.activation_load += phase_cycle() - activation_start;
#endif

    uint32_t polls = 0;
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
#ifdef VWW_PROFILE_PHASES
        const uint32_t weight_start = phase_cycle();
#endif
#ifdef VWW_WEIGHT_REUSE
        const uint32_t bank = first / OUTPUT_TILE_CHANNELS;
        if (reload_weights) {
            const uint32_t weight_word = weight_bank_first[bank];
#else
        {
            const uint32_t weight_word = B_FIRST_WORD;
#endif
            for (uint32_t k = 0; k < INPUT_CHANNELS; ++k) {
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
                                              vww_weights[first + 1U][k],
                                              vww_weights[first + 2U][k],
                                              vww_weights[first + 3U][k]);
            }
        }
#ifdef VWW_PROFILE_PHASES
        const uint32_t wait_start = phase_cycle();
#endif
#ifdef VWW_WEIGHT_REUSE
        regs[START_WORD] = 1U | (bank << 1);
#else
        regs[START_WORD] = 1U;
#endif

        uint32_t tile_polls = 0;
        do {
            ++tile_polls;
            if ((regs[STATUS_WORD] & 1U) != 0U) {
                break;
            }
            if (tile_polls == POLL_LIMIT) {
                return 0;
            }
        } while (true);
        polls += tile_polls;
#ifdef VWW_PROFILE_PHASES
        const uint32_t read_start = phase_cycle();
#endif
#ifdef VWW_GROUP_ACCUMULATORS
        int32_t accumulated[PIXELS_PER_BLOCK * OUTPUT_TILE_CHANNELS];
        for (uint32_t i = 0; i < PIXELS_PER_BLOCK * OUTPUT_TILE_CHANNELS; ++i) {
            accumulated[i] = (int32_t)regs[C_FIRST_WORD + i];
        }
        // Materialize the tile before starting requantization in both grouped builds.
        __asm__ volatile ("" : : "m"(accumulated) : "memory");
#endif
#ifdef VWW_PROFILE_PHASES
        const uint32_t requantize_start = phase_cycle();
#endif
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
            for (uint32_t column = 0; column < OUTPUT_TILE_CHANNELS; ++column) {
                const uint32_t channel = first + column;
                const uint32_t index = pixel * OUTPUT_TILE_CHANNELS + column;
#ifdef VWW_GROUP_ACCUMULATORS
                const int32_t raw = accumulated[index];
#else
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
#endif
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
                                                                      channel);
            }
        }
#ifdef VWW_PROFILE_PHASES
        const uint32_t end = phase_cycle();
        phase_cycles.weight_load += wait_start - weight_start;
        phase_cycles.start_wait += read_start - wait_start;
        phase_cycles.accumulator_read += requantize_start - read_start;
        phase_cycles.requantize += end - requantize_start;
#endif
    }
    return polls;
}

static bool record_timing(struct timing *timing, uint64_t elapsed) {
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
        return false;
    }
    const uint32_t cycles = (uint32_t)elapsed;
    timing->total += cycles;
    if (cycles < timing->min) {
        timing->min = cycles;
    }
    if (cycles > timing->max) {
        timing->max = cycles;
    }
    return true;
}

static inline uint32_t hash_byte(uint32_t hash, int8_t value) {
    return (hash ^ (uint8_t)value) * FNV_PRIME;
}

int main(void) {
    neorv32_rte_setup();
    neorv32_uart0_setup(UART_BAUD, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
    prepare_bias();

    struct timing sw = {.min = UINT32_MAX};
    struct timing axi = {.min = UINT32_MAX};
    struct timing empty = {.min = UINT32_MAX};
#ifdef VWW_CFU
    const unsigned cfu_vectors = cfu_self_test();
    if (cfu_vectors == 0U) {
        return 1;
    }
    const uint64_t cfu_setup_start = read_cycles();
    prepare_cfu_weights();
    const uint32_t cfu_setup = (uint32_t)(read_cycles() - cfu_setup_start);
    struct timing cfu = {.min = UINT32_MAX};
    uint32_t cfu_hash = FNV_OFFSET;
    uint32_t cfu_mismatches = 0;
#endif
    uint32_t sw_hash = FNV_OFFSET;
    uint32_t axi_hash = FNV_OFFSET;
    uint32_t total_polls = 0;
    uint32_t mismatches = 0;
    uint32_t first_mismatch = 0;
    int8_t first_sw = 0;
    int8_t first_axi = 0;
    uint32_t block = 0;
#ifdef VWW_WEIGHT_REUSE
    const uint32_t active_pixels = configured_active_pixels;
    const uint32_t reuse_interval = configured_weight_reuse;
    uint32_t blocks_until_refill = 0;
    uint32_t refills = 0;
    uint32_t refill_cycles = 0;
#else
    const uint32_t active_pixels = PIXELS_PER_BLOCK;
#endif
    const uint32_t active_outputs = active_pixels * OUTPUT_CHANNELS;

    for (; block < VWW_BLOCKS; ++block) {
#ifdef VWW_WEIGHT_REUSE
        const bool reload_weights = blocks_until_refill == 0;
#else
        const bool reload_weights = true;
#endif
        vww_input_block(block, input_block);

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        layer_sw(input_block, output_sw, active_pixels);
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t axi_start = read_cycles();
        const uint32_t polls = layer_axi(input_block, output_axi, active_pixels, reload_weights);
        const uint64_t axi_cycles = read_cycles() - axi_start;

#ifdef VWW_CFU
        const uint64_t cfu_start = read_cycles();
        layer_cfu(input_block, output_cfu, active_pixels);
        const uint64_t cfu_cycles = read_cycles() - cfu_start;
        if (empty_cycles >= cfu_cycles || !record_timing(&cfu, cfu_cycles)) {
            neorv32_uart0_printf("VWW_ERROR,CFU_CYCLE_RANGE,%u\n", block);
            break;
        }
#endif
        if (polls == 0U) {
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
            break;
        }
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
            !record_timing(&empty, empty_cycles) || !record_timing(&sw, sw_cycles) ||
            !record_timing(&axi, axi_cycles)) {
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
            break;
        }
#ifdef VWW_WEIGHT_REUSE
        if (reload_weights) {
            ++refills;
            refill_cycles += (uint32_t)axi_cycles;
            blocks_until_refill = reuse_interval;
        }
        --blocks_until_refill;
#endif
        total_polls += polls;
        for (uint32_t i = 0; i < active_outputs; ++i) {
            sw_hash = hash_byte(sw_hash, output_sw[i]);
            axi_hash = hash_byte(axi_hash, output_axi[i]);
#ifdef VWW_CFU
            cfu_hash = hash_byte(cfu_hash, output_cfu[i]);
            cfu_mismatches += output_sw[i] != output_cfu[i];
#endif
            if (output_sw[i] != output_axi[i]) {
                if (mismatches == 0U) {
                    first_mismatch = block * active_outputs + i;
                    first_sw = output_sw[i];
                    first_axi = output_axi[i];
                }
                ++mismatches;
            }
        }
    }

    if (mismatches != 0U) {
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
                             (int32_t)first_axi);
    }
    neorv32_uart0_printf("VWW_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
                         block, block * active_outputs, mismatches, sw.total, axi.total,
                         block * TILES_PER_BLOCK, sw_hash, axi_hash, total_polls);
    neorv32_uart0_printf("VWW_TIMINGS,%u,%u,%u,%u\n", sw.min, sw.max, axi.min, axi.max);
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
#ifdef VWW_PROFILE_PHASES
    struct timing phase_empty = {.min = UINT32_MAX};
    const uint32_t phase_windows = block * PHASE_WINDOWS_PER_BLOCK;
    for (uint32_t window = 0; window < phase_windows; ++window) {
        const uint32_t start = phase_cycle();
        const uint32_t elapsed = phase_cycle() - start;
        if (!record_timing(&phase_empty, elapsed)) {
            neorv32_uart0_printf("VWW_ERROR,PHASE_CYCLE_RANGE,%u\n", window);
            return 1;
        }
    }
    neorv32_uart0_printf("VWW_PHASES,%u,%u,%u,%u,%u\n",
                         phase_cycles.activation_load, phase_cycles.weight_load,
                         phase_cycles.start_wait, phase_cycles.accumulator_read,
                         phase_cycles.requantize);
    neorv32_uart0_printf("VWW_PHASE_EMPTY,%u,%u,%u,%u\n", phase_windows, phase_empty.total,
                         phase_empty.min, phase_empty.max);
#endif
#ifdef VWW_WEIGHT_REUSE
    neorv32_uart0_printf("VWW_RESIDENT_B,%u,%u,%u,%u\n", reuse_interval, active_pixels,
                         refills, refill_cycles);
#endif
#ifdef VWW_CFU
    neorv32_uart0_printf("VWW_CFU_RESULT,%u,%u,%u,%u,%u,%u,%u\n",
                         cfu.total, cfu_setup, cfu.min, cfu.max, cfu_hash,
                         cfu_mismatches, cfu_vectors);
    mismatches += cfu_mismatches;
#endif
    neorv32_uart0_puts("END_VWW_AXI\n");
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
#endif
    return block != VWW_BLOCKS || mismatches != 0U;
}
