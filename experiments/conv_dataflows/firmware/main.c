#include <stdint.h>
#include <neorv32.h>

enum {
    PIXELS = 8,
    INPUTS = 8,
    OUTPUTS = 4,
    FILTER = 3,
    WIDTH = PIXELS + FILTER - 1,
    ACTIVATION_BYTES = FILTER * WIDTH * INPUTS,
    WEIGHT_BYTES = FILTER * FILTER * INPUTS * OUTPUTS,
    RESULT_COUNT = PIXELS * OUTPUTS,
    CASES = 4,
    A_WORD = 0x10 / 4,
    B_WORD = 0x100 / 4,
    C_WORD = 0x300 / 4,
    MAX_POLLS = 512,
};

static int8_t activations[ACTIVATION_BYTES];
static int8_t weights[WEIGHT_BYTES];
static int32_t reference[RESULT_COUNT];
static int32_t result[RESULT_COUNT];

static inline uint32_t cycle(void) {
    uint32_t value;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    return value;
}

static int8_t next_byte(uint32_t *state) {
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    return (int8_t)((int32_t)(*state >> 24) - 128);
}

static void prepare(uint32_t test) {
    uint32_t state = UINT32_C(0x6432a567) + test;
    for (uint32_t i = 0; i < ACTIVATION_BYTES; ++i)
        activations[i] = test == 0 ? -128 : test == 1 ? 0 : next_byte(&state);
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

static void write_packed(volatile uint32_t *destination, const int8_t *source, uint32_t bytes) {
    for (uint32_t i = 0; i < bytes; i += 4) {
        *destination++ = (uint32_t)(uint8_t)source[i] |
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
                         ((uint32_t)(uint8_t)source[i + 3] << 24);
    }
}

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
