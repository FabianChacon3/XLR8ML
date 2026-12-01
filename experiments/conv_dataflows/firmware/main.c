#include <stdint.h>
#include <neorv32.h>

#ifdef DF_VWW_WINDOWS
#include "vww_conv3x3.h"
#endif
#ifdef DF_VWW_FULL_GROUP
#include "vww_conv3x3_quant.h"
#endif

enum {
    PIXELS = 8,
#ifdef DF_VWW_WINDOWS
    INPUTS = 3,
    STRIDE = 2,
#else
    INPUTS = 8,
    STRIDE = 1,
#endif
    OUTPUTS = 4,
    FILTER = 3,
    WIDTH = (PIXELS - 1) * STRIDE + FILTER,
    ACTIVATION_BYTES = FILTER * WIDTH * INPUTS,
    WIRE_ACTIVATION_BYTES = (ACTIVATION_BYTES + 3) & ~3,
    WEIGHT_BYTES = FILTER * FILTER * INPUTS * OUTPUTS,
    RESULT_COUNT = PIXELS * OUTPUTS,
    CASES = 4,
    A_WORD = 0x10 / 4,
    B_WORD = 0x100 / 4,
    C_WORD = 0x300 / 4,
    MAX_POLLS = 512,
};

static int8_t activations[WIRE_ACTIVATION_BYTES];
#ifndef DF_VWW_WINDOWS
static int8_t weights[WEIGHT_BYTES];
#endif
static int32_t reference[RESULT_COUNT];
static int32_t result[RESULT_COUNT];

static inline uint32_t cycle(void) {
    uint32_t value;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    return value;
}

#ifndef DF_VWW_WINDOWS
static int8_t next_byte(uint32_t *state) {
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    return (int8_t)((int32_t)(*state >> 24) - 128);
}

static void prepare_activations(uint32_t test, uint32_t *state) {
    for (uint32_t i = 0; i < ACTIVATION_BYTES; ++i)
        activations[i] = test == 0 ? -128 : test == 1 ? 0 : next_byte(state);
}

static void prepare(uint32_t test) {
    uint32_t state = UINT32_C(0x6432a567) + test;
    prepare_activations(test, &state);
    for (uint32_t i = 0; i < WEIGHT_BYTES; ++i)
        weights[i] = test < 2 ? 127 : next_byte(&state);
}

static __attribute__((noinline)) void convolve(void) {
    for (uint32_t x = 0; x < PIXELS; ++x) {
        for (uint32_t output = 0; output < OUTPUTS; ++output) {
            int32_t sum = 0;
            for (uint32_t y = 0; y < FILTER; ++y) {
                for (uint32_t dx = 0; dx < FILTER; ++dx) {
                    for (uint32_t input = 0; input < INPUTS; ++input) {
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
                    }
                }
            }
            reference[x * OUTPUTS + output] = sum;
        }
    }
}
#endif

#if !defined(DF_DMA) || !defined(DF_SWEEP)
static void write_packed(volatile uint32_t *destination, const int8_t *source, uint32_t bytes) {
    for (uint32_t i = 0; i < bytes; i += 4) {
        *destination++ = (uint32_t)(uint8_t)source[i] |
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
                         ((uint32_t)(uint8_t)source[i + 3] << 24);
    }
}
#endif

#if defined(DF_WINDOWS)
enum {
    WINDOW_BYTES = PIXELS * FILTER * FILTER * INPUTS,
#ifdef DF_VWW_WINDOWS
    WINDOW_B_WORD = B_WORD,
    WINDOW_C_WORD = C_WORD,
    CASES_PER_FILTER = VWW_STRIPS,
    WINDOW_CASES = 2 * VWW_STRIPS,
#else
    WINDOW_B_WORD = 0x250 / 4,
    WINDOW_C_WORD = 0x370 / 4,
    CASES_PER_FILTER = 2,
    WINDOW_CASES = CASES,
#endif
};
static int8_t windows[WINDOW_BYTES];

static void make_windows(void) {
    int8_t *destination = windows;
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
        for (uint32_t row = 0; row < FILTER; ++row) {
            const int8_t *source = activations + (row * WIDTH + pixel * STRIDE) * INPUTS;
            __builtin_memcpy(destination, source, FILTER * INPUTS);
            destination += FILTER * INPUTS;
        }
    }
}

#ifdef DF_VWW_FULL_GROUP
enum {
    IMAGE_SIDE = 96,
    OUTPUT_SIDE = IMAGE_SIDE / STRIDE,
    FILTER_GROUP = DF_VWW_FULL_GROUP,
};
struct full_stats {
    uint32_t prepare, load, wait, read, requant, polls, raw_errors, output_errors;
#ifdef DF_PACKED_INT8
    uint32_t pack, address_loop, axi_handshake;
#endif
};
static int8_t expected_int8[RESULT_COUNT];
static int8_t output_int8[RESULT_COUNT];
#ifdef DF_PACKED_INT8
static uint32_t packed_input[WINDOW_BYTES / sizeof(uint32_t)];
static uint32_t copy_sink[WINDOW_BYTES / sizeof(uint32_t)];

static void pack_input_words(const int8_t *source, uint32_t bytes) {
    for (uint32_t i = 0; i < bytes; i += 4) {
        packed_input[i / 4] = (uint32_t)(uint8_t)source[i] |
                              ((uint32_t)(uint8_t)source[i + 1] << 8) |
                              ((uint32_t)(uint8_t)source[i + 2] << 16) |
                              ((uint32_t)(uint8_t)source[i + 3] << 24);
    }
}

static __attribute__((noinline, noclone)) void copy_calibrated(
    volatile uint32_t *destination, const uint32_t *source, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i) {
        destination[i] = source[i];
    }
}

static void configure_requantizer(volatile uint32_t *regs) {
    for (uint32_t channel = 0; channel < OUTPUTS; ++channel) {
        regs[0x400 / 4 + channel] = (uint32_t)vww_conv3x3_bias[FILTER_GROUP][channel];
        regs[0x440 / 4 + channel] = (uint32_t)vww_conv3x3_multipliers[FILTER_GROUP][channel];
        regs[0x480 / 4 + channel] = (uint32_t)(-(int32_t)vww_conv3x3_shifts[FILTER_GROUP][channel]);
    }
    regs[0x4c0 / 4] = (uint32_t)(uint8_t)VWW_CONV3X3_OUTPUT_ZERO |
                      ((uint32_t)(uint8_t)VWW_CONV3X3_OUTPUT_ZERO << 8) |
                      (UINT32_C(127) << 16);
}
#endif

static void prepare_strip(uint32_t y, uint32_t x) {
    int8_t *destination = activations;
    for (uint32_t dy = 0; dy < FILTER; ++dy) {
        const uint32_t row = STRIDE * y + dy;
        const uint32_t col = STRIDE * x;
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
            for (uint32_t input = 0; input < INPUTS; ++input) {
                if (row >= IMAGE_SIDE || col + dx >= IMAGE_SIDE) {
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
                } else {
                    const uint32_t index = (row * IMAGE_SIDE + col + dx) * INPUTS + input;
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
                    state ^= state >> 16;
                    state *= UINT32_C(0x7feb352d);
                    state ^= state >> 15;
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
                }
            }
        }
    }
}

static __attribute__((noinline)) void convolve_full_tile(const int8_t *filter) {
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
        int32_t sums[OUTPUTS] = {0};
        const int8_t *weight = filter;
        for (uint32_t dy = 0; dy < FILTER; ++dy) {
            const int8_t *lane = activations + (dy * WIDTH + pixel * STRIDE) * INPUTS;
            for (uint32_t tap = 0; tap < FILTER * INPUTS; ++tap) {
                const int32_t activation = lane[tap];
                for (uint32_t channel = 0; channel < OUTPUTS; ++channel)
                    sums[channel] += activation * *weight++;
            }
        }
        for (uint32_t channel = 0; channel < OUTPUTS; ++channel)
            reference[pixel * OUTPUTS + channel] = sums[channel];
    }
}

static __attribute__((noinline)) void requantize_full_tile(const int32_t *raw, int8_t *output) {
    // Double rounding, as in the LiteRT reference and the pointwise VWW benchmark.
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
        const uint32_t channel = i % OUTPUTS;
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
        const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
        const uint32_t mask = (UINT32_C(1) << shift) - 1U;
        const uint32_t threshold = (mask >> 1) + (high < 0);
        const int32_t quantized = (high >> shift) + (((uint32_t)high & mask) > threshold)
                                  + VWW_CONV3X3_OUTPUT_ZERO;
        output[i] = quantized < VWW_CONV3X3_OUTPUT_ZERO ? VWW_CONV3X3_OUTPUT_ZERO :
                    quantized > 127 ? 127 : (int8_t)quantized;
    }
}

static int run_full_tile(volatile uint32_t *regs, uint32_t expanded, struct full_stats *stats) {
    const int8_t *data = expanded ? windows : activations;
    const uint32_t bytes = expanded ? WINDOW_BYTES : WIRE_ACTIVATION_BYTES;
    const uint32_t begin = cycle();
    if (expanded)
        make_windows();
    const uint32_t prepared = cycle();
#ifdef DF_PACKED_INT8
    pack_input_words(data, bytes);
    const uint32_t packed = cycle();
    // Calibrate the same word-copy loop in DMEM. This includes source loads,
    // destination stores, index generation and loop control, but no AXI wait.
    copy_calibrated(copy_sink, packed_input, bytes / sizeof(uint32_t));
    const uint32_t addressed = cycle();
    copy_calibrated((volatile uint32_t *)(regs + A_WORD), packed_input,
                    bytes / sizeof(uint32_t));
    const uint32_t loaded = cycle();
    const uint32_t mmio = loaded - addressed;
    const uint32_t address_loop = addressed - packed;
#else
    write_packed(regs + A_WORD, data, bytes);
    const uint32_t loaded = cycle();
#endif
    regs[0] = 1U | (expanded << 1);
    uint32_t polls = 0;
    uint32_t status;
    do {
        status = regs[1];
        ++polls;
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    const uint32_t ready = cycle();
    if ((status & 1U) == 0U)
        return 1;
#ifdef DF_PACKED_INT8
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
        for (uint32_t channel = 0; channel < OUTPUTS; ++channel)
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
    }
    const uint32_t received = cycle();
    const uint32_t end = received;
#else
    for (uint32_t i = 0; i < RESULT_COUNT; ++i)
        result[i] = (int32_t)regs[WINDOW_C_WORD + i];
    const uint32_t received = cycle();
    requantize_full_tile(result, output_int8);
    const uint32_t end = cycle();
#endif

    stats->prepare += prepared - begin;
#ifdef DF_PACKED_INT8
    stats->pack += packed - prepared;
    stats->address_loop += address_loop;
    stats->axi_handshake += mmio - address_loop;
    stats->load += packed - prepared + mmio;
#else
    stats->load += loaded - prepared;
#endif
    stats->wait += ready - loaded;
    stats->read += received - ready;
    stats->requant += end - received;
    stats->polls += polls;
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
#ifndef DF_PACKED_INT8
        stats->raw_errors += result[i] != reference[i];
#endif
        stats->output_errors += output_int8[i] != expected_int8[i];
    }
    return 0;
}

static void print_full_tile(uint32_t tile, uint32_t layout) {
    char line[RESULT_COUNT * 2 + 2];
    static const char hex[] = "0123456789abcdef";
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
#ifdef DF_PACKED_INT8
        const uint8_t value = (uint8_t)output_int8[i];
#else
        const uint8_t value = (uint8_t)expected_int8[i];
#endif
        line[2 * i] = hex[value >> 4];
        line[2 * i + 1] = hex[value & 15U];
    }
    line[RESULT_COUNT * 2] = '\n';
    line[RESULT_COUNT * 2 + 1] = '\0';
#ifdef DF_PACKED_INT8
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
#else
    neorv32_uart0_printf("DF_FULL_OUT,%u,", tile);
#endif
    neorv32_uart0_puts(line);
}

int main(void) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    const int8_t *filter = vww_filters[FILTER_GROUP];
    struct full_stats stats[2] = {{0}};
    uint32_t input_cycles = 0, c_compute = 0, c_requant = 0, tiles = 0;
#ifdef DF_PACKED_INT8
    uint32_t config_cycles = 0;
#endif
    neorv32_rte_setup();
    neorv32_uart0_setup(19200, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
    const uint32_t begin_weights = cycle();
    write_packed(regs + WINDOW_B_WORD, filter, WEIGHT_BYTES);
    const uint32_t weight_cycles = cycle() - begin_weights;
#ifdef DF_PACKED_INT8
    const uint32_t begin_config = cycle();
    configure_requantizer(regs);
    config_cycles = cycle() - begin_config;
#endif
    for (uint32_t y = 0; y < OUTPUT_SIDE; ++y) {
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
            const uint32_t begin = cycle();
            prepare_strip(y, x);
            const uint32_t prepared = cycle();
            convolve_full_tile(filter);
            const uint32_t computed = cycle();
            requantize_full_tile(reference, expected_int8);
            const uint32_t end = cycle();
            input_cycles += prepared - begin;
            c_compute += computed - prepared;
            c_requant += end - computed;
            for (uint32_t order = 0; order < 2; ++order) {
                const uint32_t expanded = (tiles + order) & 1U;
                if (run_full_tile(regs, expanded, &stats[expanded])) {
                    neorv32_uart0_puts("DF_FULL_ERROR,TIMEOUT\n");
                    neorv32_gpio_port_set(UINT32_C(0x80000000));
                    return 1;
                }
#ifdef DF_PACKED_INT8
                print_full_tile(tiles, expanded);
#endif
            }
#ifndef DF_PACKED_INT8
            print_full_tile(tiles, 0);
#endif
            ++tiles;
        }
    }
    neorv32_uart0_printf("DF_FULL_SW,%u,%u,%u,%u,%u,%u\n",
                         (uint32_t)FILTER_GROUP, tiles, input_cycles, weight_cycles, c_compute, c_requant);
#ifdef DF_PACKED_INT8
    neorv32_uart0_printf("DF_FULL_PACKED,%u,%u,%u\n", (uint32_t)FILTER_GROUP, config_cycles, 4 * 13);
#endif
    for (uint32_t layout = 0; layout < 2; ++layout) {
        const struct full_stats *m = &stats[layout];
        neorv32_uart0_printf("DF_FULL_AXI,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
                             layout, m->prepare, m->load, m->wait, m->read, m->requant, m->polls,
                             m->raw_errors, m->output_errors);
#ifdef DF_PACKED_INT8
        neorv32_uart0_printf("DF_FULL_LOAD,%u,%u,%u,%u\n",
                             layout, m->pack, m->address_loop, m->axi_handshake);
#endif
    }
    neorv32_uart0_puts("DF_FULL_DONE\n");
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    return 0;
}
#else
static int run_window_case(volatile uint32_t *regs, uint32_t test, uint32_t expanded) {
    const int8_t *data = expanded ? windows : activations;
    const uint32_t bytes = expanded ? WINDOW_BYTES : WIRE_ACTIVATION_BYTES;
    const uint32_t begin = cycle();
    if (expanded)
        make_windows();
    const uint32_t prepared = cycle();
    write_packed(regs + A_WORD, data, bytes);
    const uint32_t loaded = cycle();
    regs[0] = 1U | (expanded << 1);
    uint32_t polls = 0;
    uint32_t status;
    do {
        status = regs[1];
        ++polls;
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    const uint32_t ready = cycle();
    if ((status & 1U) == 0U) {
        neorv32_uart0_puts("DF_WINDOW_ERROR,TIMEOUT\n");
        return 1;
    }
    for (uint32_t i = 0; i < RESULT_COUNT; ++i)
        result[i] = (int32_t)regs[WINDOW_C_WORD + i];
    const uint32_t end = cycle();
    const uint32_t compute = regs[2];

    uint32_t mismatches = 0;
    uint32_t hash = UINT32_C(2166136261);
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
        mismatches += result[i] != reference[i];
        hash = (hash ^ (uint32_t)result[i]) * UINT32_C(16777619);
    }
    neorv32_uart0_printf("DF_WINDOW_CASE,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
                         expanded, test, bytes, prepared - begin, loaded - prepared,
                         ready - loaded, end - ready, end - begin, polls, compute, mismatches, hash);
    return mismatches != 0;
}

int main(void) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    uint32_t failures = 0;
    neorv32_rte_setup();
    neorv32_uart0_setup(19200, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
    for (uint32_t first = 0; first < WINDOW_CASES; first += CASES_PER_FILTER) {
#ifdef DF_VWW_WINDOWS
        const int8_t *filter = vww_filters[first / CASES_PER_FILTER];
#else
        prepare(2 + first / CASES_PER_FILTER);
        const int8_t *filter = weights;
#endif
        const uint32_t begin = cycle();
        write_packed(regs + WINDOW_B_WORD, filter, WEIGHT_BYTES);
        const uint32_t load = cycle() - begin;
        neorv32_uart0_printf("DF_WINDOW_WEIGHTS,%u,%u,%u\n", first, WEIGHT_BYTES, load);
        for (uint32_t test = first; test < first + CASES_PER_FILTER; ++test) {
#ifdef DF_VWW_WINDOWS
            __builtin_memcpy(activations, vww_strips[test - first], ACTIVATION_BYTES);
            __builtin_memcpy(reference, vww_accumulators[test], sizeof(reference));
#else
            uint32_t state = UINT32_C(0x6432a567) + test;
            prepare_activations(test, &state);
            convolve();
#endif
            for (uint32_t order = 0; order < 2; ++order)
                failures += run_window_case(regs, test, (test + order) & 1U);
        }
    }
    neorv32_uart0_puts("DF_WINDOW_DONE\n");
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    return failures != 0;
}
#endif
#elif !defined(DF_DMA)
int main(void) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    uint32_t sw = 0, load = 0, wait = 0, read = 0, polls = 0, mismatches = 0, axi = 0;
    uint32_t hash = UINT32_C(2166136261);

    neorv32_rte_setup();
    neorv32_uart0_setup(19200, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
    for (uint32_t test = 0; test < CASES; ++test) {
        prepare(test);
        uint32_t begin = cycle();
        convolve();
        sw += cycle() - begin;

        begin = cycle();
        write_packed(regs + A_WORD, activations, ACTIVATION_BYTES);
        write_packed(regs + B_WORD, weights, WEIGHT_BYTES);
        const uint32_t loaded = cycle();

        regs[0] = 1;
        uint32_t count = 0;
        uint32_t status;
        do {
            status = regs[1];
            ++count;
        } while ((status & 1U) == 0U && count < MAX_POLLS);
        const uint32_t ready = cycle();
        if ((status & 1U) == 0U) {
            neorv32_uart0_puts("DF_ERROR,TIMEOUT\n");
            neorv32_gpio_port_set(UINT32_C(0x80000000));
            return 1;
        }

        for (uint32_t i = 0; i < RESULT_COUNT; ++i)
            result[i] = (int32_t)regs[C_WORD + i];
        const uint32_t end = cycle();

        load += loaded - begin;
        wait += ready - loaded;
        read += end - ready;
        axi += end - begin;
        polls += count;

        for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
            mismatches += result[i] != reference[i];
            hash = (hash ^ (uint32_t)result[i]) * UINT32_C(16777619);
        }
    }
    neorv32_uart0_printf("DF_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
                         CASES, CASES * RESULT_COUNT, mismatches, sw, axi, load, wait, read, polls, hash);
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    return mismatches != 0;
}
#else

enum {
    ACTIVATION_WORDS = ACTIVATION_BYTES / sizeof(uint32_t),
    WEIGHT_WORDS = WEIGHT_BYTES / sizeof(uint32_t),
    OPERAND_WORDS = ACTIVATION_WORDS + WEIGHT_WORDS,
    DMA_POLL_LIMIT = 16384,
};

enum transport {
    CPU_FUSED, CPU_SPLIT, DMA_SPLIT, CPU_GROUP, DMA_GROUP,
#ifdef DF_HYBRID
    DMA_LOAD_CPU_READ,
#endif
};

_Static_assert(A_WORD + ACTIVATION_WORDS == B_WORD, "Operand windows must be contiguous");

static uint32_t packed[CASES][OPERAND_WORDS];
static int32_t expected[CASES][RESULT_COUNT];

static void pack_words(uint32_t *destination, const int8_t *source, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i, source += 4) {
        destination[i] = (uint32_t)(uint8_t)source[0] |
                         ((uint32_t)(uint8_t)source[1] << 8) |
                         ((uint32_t)(uint8_t)source[2] << 16) |
                         ((uint32_t)(uint8_t)source[3] << 24);
    }
}

#ifdef DF_HYBRID
#include "dma_poll.h"
static uint32_t dma_wait_cycles;
#endif

static uint32_t dma_copy(uint32_t source, uint32_t destination, uint32_t words) {
#ifdef DF_HYBRID
    return copy_dma_words(source, destination, words, &dma_wait_cycles);
#else
    const uint32_t config = ((uint32_t)DMA_TYPE_INC_WORD << DMA_CONF_SRC_LSB) |
                            ((uint32_t)DMA_TYPE_INC_WORD << DMA_CONF_DST_LSB) | words;
    neorv32_dma_irq_ack();
    if (neorv32_dma_program(source, destination, config) != 0) {
        return 0;
    }
    neorv32_dma_start();
    for (uint32_t polls = 1; polls <= DMA_POLL_LIMIT; ++polls) {
        const int status = neorv32_dma_status();
        if (status == DMA_STATUS_DONE) {
            return polls;
        }
        if (status == DMA_STATUS_ERROR) {
            break;
        }
    }
    return 0;
#endif
}

#ifndef DF_SWEEP
static int fail_case(const char *phase, enum transport method, uint32_t test) {
    neorv32_uart0_printf("DF_DMA_ERROR,%s,%u,%u,%x\n", phase,
                         (uint32_t)method, test, NEORV32_DMA->CTRL);
    return 1;
}

static int run_case(volatile uint32_t *regs, enum transport method, uint32_t test) {
    const uint32_t *const source = packed[test];
    volatile int32_t *const destination = result;
    const int read_dma = method == DMA_SPLIT || method == DMA_GROUP;
#ifdef DF_HYBRID
    const int grouped = method == CPU_GROUP || method == DMA_GROUP || method == DMA_LOAD_CPU_READ;
    dma_wait_cycles = 0;
#else
    const int grouped = method == CPU_GROUP || method == DMA_GROUP;
#endif
    uint32_t dma_a_polls = 0, dma_b_polls = 0, dma_group_polls = 0, dma_read_polls = 0;
    uint32_t after_a = 0;

    if (method == CPU_FUSED) {
        prepare(test);
    }
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
        destination[i] = ~expected[test][i];
    }

    const uint32_t begin = cycle();
    switch (method) {
    case CPU_FUSED:
        write_packed(regs + A_WORD, activations, ACTIVATION_BYTES);
        after_a = cycle();
        write_packed(regs + B_WORD, weights, WEIGHT_BYTES);
        break;
    case CPU_SPLIT:
        for (uint32_t i = 0; i < ACTIVATION_WORDS; ++i) {
            regs[A_WORD + i] = source[i];
        }
        after_a = cycle();
        for (uint32_t i = 0; i < WEIGHT_WORDS; ++i) {
            regs[B_WORD + i] = source[ACTIVATION_WORDS + i];
        }
        break;
    case DMA_SPLIT:
        dma_a_polls = dma_copy((uint32_t)(uintptr_t)source, (uint32_t)(uintptr_t)(regs + A_WORD),
                               ACTIVATION_WORDS);
        if (dma_a_polls == 0) {
            return fail_case("A", method, test);
        }
        after_a = cycle();
        dma_b_polls = dma_copy((uint32_t)(uintptr_t)(source + ACTIVATION_WORDS),
                               (uint32_t)(uintptr_t)(regs + B_WORD), WEIGHT_WORDS);
        if (dma_b_polls == 0) {
            return fail_case("B", method, test);
        }
        break;
    case CPU_GROUP:
        for (uint32_t i = 0; i < OPERAND_WORDS; ++i) {
            regs[A_WORD + i] = source[i];
        }
        break;
    case DMA_GROUP:
#ifdef DF_HYBRID
    case DMA_LOAD_CPU_READ:
#endif
        dma_group_polls = dma_copy((uint32_t)(uintptr_t)source, (uint32_t)(uintptr_t)(regs + A_WORD),
                                   OPERAND_WORDS);
        if (dma_group_polls == 0) {
            return fail_case("GROUP", method, test);
        }
        break;
    }
    const uint32_t loaded = cycle();

#ifdef DF_HYBRID
    const uint32_t dma_load_wait = dma_wait_cycles;
#endif
    regs[0] = 1;
#ifdef DF_HYBRID
    const uint32_t accelerator_poll_start = cycle();
#endif
    uint32_t status_polls = 0;
    uint32_t status;
    do {
        status = regs[1];
        ++status_polls;
    } while ((status & 1U) == 0U && status_polls < MAX_POLLS);
    const uint32_t ready = cycle();
    if ((status & 1U) == 0U) {
        return fail_case("ACCELERATOR", method, test);
    }

    if (read_dma) {
        dma_read_polls = dma_copy((uint32_t)(uintptr_t)(regs + C_WORD), (uint32_t)(uintptr_t)destination,
                                  RESULT_COUNT);
        if (dma_read_polls == 0) {
            return fail_case("READ", method, test);
        }
    } else {
        for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
            destination[i] = (int32_t)regs[C_WORD + i];
        }
    }
    const uint32_t end = cycle();

    uint32_t mismatches = 0;
    uint32_t hash = UINT32_C(2166136261);
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
        const int32_t value = destination[i];
        mismatches += value != expected[test][i];
        hash = (hash ^ (uint32_t)value) * UINT32_C(16777619);
    }
    neorv32_uart0_printf("DF_DMA_CASE,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
                         (uint32_t)method, test, grouped ? 0 : after_a - begin,
                         grouped ? 0 : loaded - after_a, grouped ? loaded - begin : 0,
                         ready - loaded, end - ready, end - begin, status_polls,
                         dma_a_polls, dma_b_polls, dma_group_polls, dma_read_polls, mismatches, hash);
#ifdef DF_HYBRID
    neorv32_uart0_printf("DF_WAIT,%u,%u,%u,%u,%u\n", (uint32_t)method, test, dma_load_wait,
                         dma_wait_cycles - dma_load_wait, ready - accelerator_poll_start);
#endif
    return mismatches != 0;
}
#else
static void copy_words(volatile uint32_t *destination, const uint32_t *source, uint32_t count) {
    for (uint32_t i = 0; i < count; ++i) {
        destination[i] = source[i];
    }
}

static int run_sweep_case(volatile uint32_t *regs, uint32_t bytes, uint32_t use_dma, uint32_t test) {
    volatile uint32_t *const operands = regs + A_WORD;
    volatile int32_t *const destination = result;
    const uint32_t *const source = packed[test];
    const uint32_t words = bytes / sizeof(uint32_t);
    uint32_t dma_polls = 0;
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
        destination[i] = ~expected[test][i];
    }

    const uint32_t begin = cycle();
    if (use_dma) {
        dma_polls = dma_copy((uint32_t)(uintptr_t)source, (uint32_t)(uintptr_t)operands, words);
        if (dma_polls == 0) {
            neorv32_uart0_printf("DF_DMA_ERROR,SWEEP_PREFIX,%u,%u,%x\n", bytes, test, NEORV32_DMA->CTRL);
            return 1;
        }
    } else {
        copy_words(operands, source, words);
    }
    const uint32_t prefix_end = cycle();
    copy_words(operands + words, source + words, OPERAND_WORDS - words);
    const uint32_t loaded = cycle();

    regs[0] = 1;
    uint32_t status_polls = 0;
    uint32_t status;
    do {
        status = regs[1];
        ++status_polls;
    } while ((status & 1U) == 0U && status_polls < MAX_POLLS);
    const uint32_t ready = cycle();
    if ((status & 1U) == 0U) {
        neorv32_uart0_printf("DF_DMA_ERROR,SWEEP_ACCELERATOR,%u,%u,%u\n", bytes, use_dma, test);
        return 1;
    }
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
        destination[i] = (int32_t)regs[C_WORD + i];
    }
    const uint32_t end = cycle();

    uint32_t mismatches = 0;
    uint32_t hash = UINT32_C(2166136261);
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
        const int32_t value = destination[i];
        mismatches += value != expected[test][i];
        hash = (hash ^ (uint32_t)value) * UINT32_C(16777619);
    }
    neorv32_uart0_printf("DF_SWEEP_CASE,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
                         bytes, use_dma, test, prefix_end - begin, loaded - prefix_end,
                         ready - loaded, end - ready, end - begin, status_polls,
                         dma_polls, mismatches, hash);
    return mismatches != 0;
}
#endif

int main(void) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
#ifdef DF_SWEEP
    static const uint32_t prefix_bytes[] = {288, 384, 448, 480, 504, 512, 520, 528};
#else
    // Cases 0 and 1 share weights. Separate them so both operands change between cases.
    static const uint32_t case_order[CASES] = {0, 2, 1, 3};
    static const enum transport methods[] = {CPU_FUSED, CPU_SPLIT, DMA_SPLIT,
#ifdef DF_GROUPED
                                             CPU_GROUP, DMA_GROUP,
#endif
#ifdef DF_HYBRID
                                             DMA_LOAD_CPU_READ,
#endif
    };
#endif
    uint32_t reference_hash = UINT32_C(2166136261);
    int failed = 0;

    neorv32_rte_setup();
    neorv32_uart0_setup(19200, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
    if (neorv32_dma_available() == 0) {
        neorv32_uart0_puts("DF_DMA_ERROR,UNAVAILABLE\n");
        neorv32_gpio_port_set(UINT32_C(0x80000000));
        return 1;
    }
    neorv32_dma_enable();
    for (uint32_t test = 0; test < CASES; ++test) {
        prepare(test);
        uint32_t begin = cycle();
        convolve();
        const uint32_t sw_cycles = cycle() - begin;
        begin = cycle();
        pack_words(packed[test], activations, ACTIVATION_WORDS);
        pack_words(packed[test] + ACTIVATION_WORDS, weights, WEIGHT_WORDS);
        const uint32_t pack_cycles = cycle() - begin;
        for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
            expected[test][i] = reference[i];
            reference_hash = (reference_hash ^ (uint32_t)reference[i]) * UINT32_C(16777619);
        }
        neorv32_uart0_printf("DF_DMA_PREP,%u,%u,%u\n", test, pack_cycles, sw_cycles);
    }
    neorv32_uart0_printf("DF_DMA_REFERENCE,%u,%u,%u\n", CASES, CASES * RESULT_COUNT, reference_hash);

#ifdef DF_SWEEP
    for (uint32_t i = 0; i < sizeof(prefix_bytes) / sizeof(prefix_bytes[0]) && !failed; ++i) {
        for (uint32_t use_dma = 0; use_dma < 2 && !failed; ++use_dma) {
            // The first two legacy cases share weights. Use both pseudo-random cases.
            for (uint32_t test = 2; test < CASES && !failed; ++test) {
                failed = run_sweep_case(regs, prefix_bytes[i], use_dma, test);
            }
        }
    }
#else
    for (uint32_t i = 0; i < sizeof(methods) / sizeof(methods[0]) && !failed; ++i) {
        for (uint32_t j = 0; j < CASES && !failed; ++j) {
            failed = run_case(regs, methods[i], case_order[j]);
        }
    }
#endif
    neorv32_uart0_puts("DF_DMA_DONE\n");
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    return failed;
}
#endif
