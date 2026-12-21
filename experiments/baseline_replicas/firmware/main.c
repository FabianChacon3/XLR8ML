#include <stdint.h>

#include <neorv32.h>

#include "vectors.h"

#define UART_BAUD 19200

static int32_t output[ECG_LENGTH][ECG_FILTERS];

static __attribute__((noinline)) void conv1d(void) {
    for (int position = 0; position < ECG_LENGTH; ++position) {
        const int first_input = position - ECG_PAD_LEFT;
        // Omit taps that multiply the zero padding at either boundary.
        const int first_tap = first_input < 0 ? -first_input : 0;
        const int end_tap = first_input + ECG_KERNEL > ECG_LENGTH
            ? ECG_LENGTH - first_input
            : ECG_KERNEL;

        for (int channel = 0; channel < ECG_FILTERS; ++channel) {
            int32_t accumulator = ecg_bias[channel];
            for (int tap = first_tap; tap < end_tap; ++tap) {
                accumulator += (int32_t)ecg_input[first_input + tap]
                    * (int32_t)ecg_weights[channel][tap];
            }
            output[position][channel] = accumulator;
        }
    }
}

static inline uint64_t read_cycle_counter(void) {
    // Keep tensor loads and stores on the intended side of each timestamp.
    __asm__ volatile ("" ::: "memory");
    const uint64_t cycle = neorv32_cpu_get_cycle();
    __asm__ volatile ("" ::: "memory");
    return cycle;
}

int main(void) {
    neorv32_rte_setup();
    neorv32_uart0_setup(UART_BAUD, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);

    const uint64_t empty_start = read_cycle_counter();
    const uint64_t overhead = read_cycle_counter() - empty_start;
    const uint64_t start = read_cycle_counter();
    conv1d();
    const uint64_t cycles = read_cycle_counter() - start;

    if (overhead == 0 || cycles <= overhead || cycles > UINT32_MAX) {
        neorv32_uart0_puts("ERROR,invalid_cycle_measurement\n");
        return 2;
    }

    uint32_t mismatches = 0;
    for (int position = 0; position < ECG_LENGTH; ++position) {
        for (int channel = 0; channel < ECG_FILTERS; ++channel) {
            const int32_t expected = ecg_expected[position][channel];
            const int32_t actual = output[position][channel];
            if (actual != expected) {
                if (mismatches == 0) {
                    neorv32_uart0_printf("FIRST_MISMATCH,%i,%i,%i,%i\n",
                                         position, channel, expected, actual);
                }
                ++mismatches;
            }
        }
    }

    neorv32_uart0_printf("CYCLES,%u\n", (uint32_t)cycles);
    neorv32_uart0_printf("OVERHEAD,%u\n", (uint32_t)overhead);
    neorv32_uart0_printf("CHECKED,%u\n", (uint32_t)(ECG_LENGTH * ECG_FILTERS));
    neorv32_uart0_printf("MISMATCHES,%u\n", mismatches);
    neorv32_uart0_puts("END_CONV1D\n");
#ifdef UART0_SIM_MODE
    // Signal the simulation testbench after the last UART line.
    neorv32_gpio_port_set(UINT32_C(0x80000000));
#endif
    return mismatches != 0;
}
