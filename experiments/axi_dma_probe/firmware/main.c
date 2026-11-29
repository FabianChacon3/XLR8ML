#include <stdbool.h>
#include <stdint.h>

#include <neorv32.h>

#define AXI_ECHO_BASE UINT32_C(0xf0000000)
#define MAX_BYTES 1024U
#define DMA_POLL_LIMIT 16384U
#define UART_BAUD 19200U

static const uint32_t sizes[] = {4U, 32U, 64U, 256U, MAX_BYTES};
static uint32_t outgoing[MAX_BYTES / sizeof(uint32_t)];
static uint32_t incoming[MAX_BYTES / sizeof(uint32_t)];

static inline uint64_t read_cycles(void) {
    __asm__ volatile ("" ::: "memory");
    const uint64_t value = neorv32_cpu_get_cycle();
    __asm__ volatile ("" ::: "memory");
    return value;
}

static bool dma_copy(uint32_t source, uint32_t destination, uint32_t words, uint32_t *polls) {
    neorv32_dma_irq_ack();
    const uint32_t config = ((uint32_t)DMA_TYPE_INC_WORD << DMA_CONF_SRC_LSB)
                          | ((uint32_t)DMA_TYPE_INC_WORD << DMA_CONF_DST_LSB) | words;
    if (neorv32_dma_program(source, destination, config) != 0) {
        return false;
    }
    neorv32_dma_start();
    for (uint32_t i = 0; i < DMA_POLL_LIMIT; ++i) {
        const int status = neorv32_dma_status();
        ++*polls;
        if (status == DMA_STATUS_DONE) {
            return true;
        }
        if (status == DMA_STATUS_ERROR) {
            break;
        }
    }
    return false;
}

static bool run_case(uint32_t bytes, bool use_dma) {
    volatile uint32_t *const window = (volatile uint32_t *)(uintptr_t)AXI_ECHO_BASE;
    const uint32_t words = bytes / sizeof(uint32_t);
    // Distinct patterns prevent either path from passing by reading the other path's data.
    uint32_t pattern = UINT32_C(0x36e4b0ed) ^ (bytes << 8) ^ (uint32_t)use_dma;
    for (uint32_t i = 0; i < words; ++i) {
        pattern = pattern * UINT32_C(1664525) + UINT32_C(1013904223);
        outgoing[i] = pattern;
        incoming[i] = ~pattern;
    }

    uint32_t write_polls = 0;
    uint32_t read_polls = 0;
    const uint64_t start_empty = read_cycles();
    const uint64_t empty_cycles = read_cycles() - start_empty;

    const uint64_t start_write = read_cycles();
    if (use_dma) {
        if (!dma_copy((uint32_t)(uintptr_t)outgoing, AXI_ECHO_BASE, words, &write_polls)) {
            neorv32_uart0_printf("DMA_PROBE_ERROR,WRITE,%u,%x\n", bytes, NEORV32_DMA->CTRL);
            return false;
        }
    } else {
        for (uint32_t i = 0; i < words; ++i) {
            window[i] = outgoing[i];
        }
    }
    const uint64_t write_cycles = read_cycles() - start_write;

    const uint64_t start_read = read_cycles();
    if (use_dma) {
        if (!dma_copy(AXI_ECHO_BASE, (uint32_t)(uintptr_t)incoming, words, &read_polls)) {
            neorv32_uart0_printf("DMA_PROBE_ERROR,READ,%u,%x\n", bytes, NEORV32_DMA->CTRL);
            return false;
        }
    } else {
        for (uint32_t i = 0; i < words; ++i) {
            incoming[i] = window[i];
        }
    }
    const uint64_t read_elapsed = read_cycles() - start_read;

    uint32_t mismatches = 0;
    for (uint32_t i = 0; i < words; ++i) {
        mismatches += incoming[i] != outgoing[i];
    }
    if (empty_cycles == 0 || empty_cycles >= write_cycles || empty_cycles >= read_elapsed
            || write_cycles > UINT32_MAX || read_elapsed > UINT32_MAX) {
        neorv32_uart0_puts("DMA_PROBE_ERROR,CYCLE_RANGE\n");
        return false;
    }

    neorv32_uart0_printf("DMA_PROBE_RESULT,%u,%u,%u,%u,%u,%u,%u,%u\n",
                         bytes, (uint32_t)use_dma, (uint32_t)write_cycles, (uint32_t)read_elapsed,
                         (uint32_t)empty_cycles, write_polls, read_polls, mismatches);
    return mismatches == 0;
}

int main(void) {
    neorv32_rte_setup();
    neorv32_uart0_setup(UART_BAUD, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
    bool passed = neorv32_dma_available() != 0;
    if (passed) {
        neorv32_dma_enable();
        for (uint32_t i = 0; i < sizeof(sizes) / sizeof(sizes[0]); ++i) {
            if (!run_case(sizes[i], false) || !run_case(sizes[i], true)) {
                passed = false;
                break;
            }
        }
    } else {
        neorv32_uart0_puts("DMA_PROBE_ERROR,UNAVAILABLE\n");
    }

    neorv32_uart0_puts("END_AXI_DMA_PROBE\n");
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
#endif
    return !passed;
}
