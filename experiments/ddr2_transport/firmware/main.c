#include <stdbool.h>
#include <stdint.h>

#include <neorv32.h>
#include "dma_poll.h"

#define DDR2_BASE UINT32_C(0xc0000000)
#define REPEATS 2U

#ifdef XLR8ML_DDR2_FULL_SWEEP
#define MAX_BYTES 8192U
static const uint32_t sizes[] = {4U, 64U, 256U, 1024U, 4096U, MAX_BYTES};
#else
#define MAX_BYTES 256U
static const uint32_t sizes[] = {4U, 64U, MAX_BYTES};
#endif
static uint32_t source[MAX_BYTES / sizeof(uint32_t)];
static uint32_t destination[MAX_BYTES / sizeof(uint32_t)];
static uint32_t local_block[MAX_BYTES / sizeof(uint32_t)];
static uint32_t report_strobe;

// The simulation monitor formats numbers outside the CPU's transfer loops.
// Bit 31 toggles for each word, including consecutive equal values.
static void report_word(uint32_t word) {
    report_strobe ^= UINT32_C(0x80000000);
    neorv32_gpio_port_set(report_strobe | word);
}

static inline uint32_t ordered_cycle(void) {
    uint32_t value;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    return value;
}

static __attribute__((noinline)) void copy_cpu_words(
    const volatile uint32_t *from, volatile uint32_t *to, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i) {
        to[i] = from[i];
    }
}

static bool run_case(uint32_t bytes, uint32_t repeat, bool ddr2, bool dma) {
    volatile uint32_t *block = ddr2 ? (volatile uint32_t *)(uintptr_t)DDR2_BASE : local_block;
    const uint32_t words = bytes / sizeof(uint32_t);
    // The same generator and geometry are used on each path. A distinct seed
    // prevents a later run from accepting stale contents from a prior write.
    uint32_t pattern = UINT32_C(0x36e4b0ed) ^ (bytes << 8) ^ (repeat << 2) ^
                       ((uint32_t)ddr2 << 1) ^ (uint32_t)dma;
    for (uint32_t i = 0; i < words; ++i) {
        pattern = pattern * UINT32_C(1664525) + UINT32_C(1013904223);
        source[i] = pattern;
        destination[i] = ~pattern;
    }

    uint32_t write_wait = 0, read_wait = 0;
    uint32_t write_polls = 0, read_polls = 0;
    __asm__ volatile ("fence" ::: "memory");
    const uint32_t t_empty = ordered_cycle();
    const uint32_t empty_cycles = ordered_cycle() - t_empty;
    const uint32_t t_write = ordered_cycle();
    if (dma) {
        write_polls = copy_dma_words((uintptr_t)source, (uintptr_t)block, words, &write_wait);
    } else {
        copy_cpu_words(source, block, words);
    }
    const uint32_t write_cycles = ordered_cycle() - t_write;
    if (dma && write_polls == 0) {
        neorv32_uart0_printf("DDR2_ERROR,WRITE,%u,%u,%x\n", bytes, (uint32_t)ddr2, NEORV32_DMA->CTRL);
        return false;
    }

    const uint32_t t_read = ordered_cycle();
    if (dma) {
        read_polls = copy_dma_words((uintptr_t)block, (uintptr_t)destination, words, &read_wait);
    } else {
        copy_cpu_words(block, destination, words);
    }
    const uint32_t read_cycles = ordered_cycle() - t_read;
    if (dma && read_polls == 0) {
        neorv32_uart0_printf("DDR2_ERROR,READ,%u,%u,%x\n", bytes, (uint32_t)ddr2, NEORV32_DMA->CTRL);
        return false;
    }
    __asm__ volatile ("fence" ::: "memory");

    uint32_t mismatches = 0;
    for (uint32_t i = 0; i < words; ++i) {
        mismatches += destination[i] != source[i];
    }
    const uint32_t record[] = {bytes, repeat, ddr2, dma, write_cycles, read_cycles, empty_cycles,
                               write_polls, read_polls, write_wait, read_wait, mismatches};
    for (uint32_t i = 0; i < sizeof(record) / sizeof(record[0]); ++i) {
        report_word(record[i]);
    }
    return mismatches == 0;
}

int main(void) {
    neorv32_rte_setup();
    neorv32_uart0_setup(19200U, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
    if (!neorv32_dma_available()) {
        neorv32_uart0_puts("DDR2_ERROR,DMA_UNAVAILABLE\n");
        report_word(UINT32_C(0x40000002));
        return 1;
    }
    neorv32_dma_enable();
    while (!(neorv32_gpio_port_get() & 1U)) {
        // The testbench watchdog also bounds the calibration wait.
    }
    for (uint32_t repeat = 0; repeat < REPEATS; ++repeat) {
        for (uint32_t i = 0; i < sizeof(sizes) / sizeof(sizes[0]); ++i) {
            for (uint32_t memory = 0; memory < 2; ++memory) {
                // Reverse the order on the second pass to expose order effects.
                if (!run_case(sizes[i], repeat, memory != 0, repeat != 0) ||
                    !run_case(sizes[i], repeat, memory != 0, repeat == 0)) {
                    neorv32_uart0_puts("DDR2_ERROR,CASE_FAILED\n");
                    report_word(UINT32_C(0x40000002));
                    return 1;
                }
            }
        }
    }
    report_word(UINT32_C(0x40000001));
    return 0;
}
