#include <stdint.h>

#include <neorv32.h>

#define AXI_ECHO_BASE UINT32_C(0xf0000000)
#define MAX_BLOCK_BYTES 1024U
#define MAX_BLOCK_WORDS (MAX_BLOCK_BYTES / sizeof(uint32_t))
#define REPETITIONS 7U
#define UART_BAUD 19200U

static const uint32_t block_bytes[] = {4U, 16U, 32U, 64U, 256U, MAX_BLOCK_BYTES};
static uint32_t outgoing[MAX_BLOCK_WORDS];
static uint32_t incoming[MAX_BLOCK_WORDS];

static inline uint64_t read_cycles(void) {
    // Keep RAM and peripheral accesses inside their measured interval.
    __asm__ volatile ("" ::: "memory");
    const uint64_t value = neorv32_cpu_get_cycle();
    __asm__ volatile ("" ::: "memory");
    return value;
}

static void fill_pattern(uint32_t size, uint32_t repeat, uint32_t words) {
    uint32_t state = UINT32_C(0x36e4b0ed) ^ (size << 8) ^ repeat;
    for (uint32_t i = 0; i < words; ++i) {
        state = state * UINT32_C(1664525) + UINT32_C(1013904223);
        outgoing[i] = state;
    }
}

int main(void) {
    neorv32_rte_setup();
    neorv32_uart0_setup(UART_BAUD, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);

    volatile uint32_t *const window = (volatile uint32_t *)(uintptr_t)AXI_ECHO_BASE;
    uint32_t failures = 0;
    for (uint32_t block = 0; block < sizeof(block_bytes) / sizeof(block_bytes[0]); ++block) {
        const uint32_t bytes = block_bytes[block];
        const uint32_t words = bytes / sizeof(uint32_t);

        for (uint32_t repeat = 0; repeat < REPETITIONS; ++repeat) {
            fill_pattern(bytes, repeat, words);

            const uint64_t empty_start = read_cycles();
            const uint64_t empty_cycles = read_cycles() - empty_start;

            const uint64_t write_start = read_cycles();
            for (uint32_t i = 0; i < words; ++i) {
                window[i] = outgoing[i];
            }
            const uint64_t write_cycles = read_cycles() - write_start;

            const uint64_t read_start = read_cycles();
            for (uint32_t i = 0; i < words; ++i) {
                incoming[i] = window[i];
            }
            const uint64_t read_cycles_total = read_cycles() - read_start;

            uint32_t mismatches = 0;
            for (uint32_t i = 0; i < words; ++i) {
                mismatches += incoming[i] != outgoing[i];
            }

            failures += mismatches;
            if (empty_cycles == 0 || write_cycles < empty_cycles ||
                read_cycles_total < empty_cycles || write_cycles > UINT32_MAX ||
                read_cycles_total > UINT32_MAX || empty_cycles > UINT32_MAX) {
                neorv32_uart0_printf("ERROR,CYCLE_RANGE,%u,%u\n", bytes, repeat);
                ++failures;
            }
            neorv32_uart0_printf("RESULT,%u,%u,%u,%u,%u,%u\n", bytes, repeat,
                                 (uint32_t)write_cycles, (uint32_t)read_cycles_total,
                                 (uint32_t)empty_cycles, mismatches);
        }
    }

    neorv32_uart0_puts("END_AXI_ECHO\n");
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
#endif
    return failures != 0;
}
