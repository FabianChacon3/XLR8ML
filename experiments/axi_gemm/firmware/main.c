#include <stdint.h>

#include <neorv32.h>

#define AXI_GEMM_BASE UINT32_C(0xf0000000)
#define START_WORD (0x00U / 4U)
#define STATUS_WORD (0x04U / 4U)
#define CORE_CYCLES_WORD (0x08U / 4U)
#define A_FIRST_WORD (0x10U / 4U)
#define B_FIRST_WORD (0x20U / 4U)
#define C_FIRST_WORD (0x40U / 4U)
#define STATUS_DONE UINT32_C(1)
#define START_COMMAND UINT32_C(1)
#define POLL_LIMIT 512U

#define DIMENSION 4U
#define MATRIX_ELEMENTS (DIMENSION * DIMENSION)
#define TEST_CASES 9U
#define UART_BAUD 19200U

static int8_t matrix_a[MATRIX_ELEMENTS];
static int8_t matrix_b[MATRIX_ELEMENTS];
static int32_t output_sw[MATRIX_ELEMENTS];
static uint32_t output_hw[MATRIX_ELEMENTS];

static inline uint64_t read_cycles(void) {
    __asm__ volatile ("" ::: "memory");
    const uint64_t value = neorv32_cpu_get_cycle();
    __asm__ volatile ("" ::: "memory");
    return value;
}

static int8_t next_int8(uint32_t *seed) {
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
    return (int8_t)((int32_t)(*seed >> 24) - 128);
}

static void prepare_case(uint32_t test) {
    static const int8_t mixed_a[MATRIX_ELEMENTS] = {
        -128, 127, -1,    0,
         127, -3,  1, -128,
           0,  1, 16,   -7,
         -16,  5,  0,    2
    };
    static const int8_t mixed_b[MATRIX_ELEMENTS] = {
        -128,   3,  127,  0,
          -1,   0,   -1,  7,
           0, 127, -128, -3,
         127, -16,    1,  0
    };
    uint32_t seed = UINT32_C(0x6432a567) + test;
    for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
        switch (test) {
        case 0:
            matrix_a[i] = mixed_a[i];
            matrix_b[i] = mixed_b[i];
            break;
        case 1:
            // Repeat directly after the nonzero result to detect stale output.
            matrix_a[i] = 0;
            matrix_b[i] = mixed_b[i];
            break;
        case 2:
            matrix_a[i] = mixed_a[i];
            matrix_b[i] = i % (DIMENSION + 1U) == 0U;
            break;
        default:
            matrix_a[i] = next_int8(&seed);
            matrix_b[i] = next_int8(&seed);
            break;
        }
    }
}

static __attribute__((noinline)) void gemm_sw(const int8_t a[MATRIX_ELEMENTS],
                                               const int8_t b[MATRIX_ELEMENTS],
                                               int32_t c[MATRIX_ELEMENTS]) {
    for (uint32_t row = 0; row < DIMENSION; ++row) {
        for (uint32_t col = 0; col < DIMENSION; ++col) {
            int32_t sum = 0;
            for (uint32_t k = 0; k < DIMENSION; ++k) {
                sum += (int32_t)a[row * DIMENSION + k] *
                       (int32_t)b[k * DIMENSION + col];
            }
            c[row * DIMENSION + col] = sum;
        }
    }
}

static inline uint32_t pack4(const int8_t values[DIMENSION]) {
    return (uint32_t)(uint8_t)values[0] |
           ((uint32_t)(uint8_t)values[1] << 8) |
           ((uint32_t)(uint8_t)values[2] << 16) |
           ((uint32_t)(uint8_t)values[3] << 24);
}

static __attribute__((noinline)) uint32_t gemm_axi(const int8_t a[MATRIX_ELEMENTS],
                                                    const int8_t b[MATRIX_ELEMENTS],
                                                    uint32_t c[MATRIX_ELEMENTS]) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)AXI_GEMM_BASE;
    for (uint32_t i = 0; i < DIMENSION; ++i) {
        regs[A_FIRST_WORD + i] = pack4(&a[DIMENSION * i]);
        regs[B_FIRST_WORD + i] = pack4(&b[DIMENSION * i]);
    }
    regs[START_WORD] = START_COMMAND;

    uint32_t polls = 0;
    do {
        ++polls;
        if ((regs[STATUS_WORD] & STATUS_DONE) != 0U) {
            for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
                c[i] = regs[C_FIRST_WORD + i];
            }
            return polls;
        }
    } while (polls < POLL_LIMIT);

    return 0;
}

int main(void) {
    neorv32_rte_setup();
    neorv32_uart0_setup(UART_BAUD, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);

    volatile const uint32_t *const regs = (volatile const uint32_t *)(uintptr_t)AXI_GEMM_BASE;
    uint32_t failures = 0;
    for (uint32_t test = 0; test < TEST_CASES; ++test) {
        prepare_case(test);

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        gemm_sw(matrix_a, matrix_b, output_sw);
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t hw_start = read_cycles();
        const uint32_t polls = gemm_axi(matrix_a, matrix_b, output_hw);
        const uint64_t hw_cycles = read_cycles() - hw_start;

        if (polls == 0U) {
            neorv32_uart0_printf("ERROR,TIMEOUT,%u\n", test);
            ++failures;
            break;
        }
        if (empty_cycles == 0U || sw_cycles <= empty_cycles || hw_cycles <= empty_cycles ||
            sw_cycles > UINT32_MAX || hw_cycles > UINT32_MAX) {
            neorv32_uart0_printf("ERROR,CYCLE_RANGE,%u\n", test);
            ++failures;
            break;
        }

        const uint32_t core_cycles = regs[CORE_CYCLES_WORD];
        uint32_t mismatches = 0;
        for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
            mismatches += output_hw[i] != (uint32_t)output_sw[i];
        }
        failures += mismatches;

        neorv32_uart0_printf("RESULT,%u,%u,%u,%u,%u,%u,%u\n",
                             test, (uint32_t)sw_cycles, (uint32_t)hw_cycles,
                             core_cycles, (uint32_t)empty_cycles, polls, mismatches);
    }

    neorv32_uart0_puts("END_AXI_GEMM\n");
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
#endif
    return failures != 0U;
}
