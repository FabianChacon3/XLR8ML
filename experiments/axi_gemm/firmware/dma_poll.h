#ifndef XLR8ML_DMA_POLL_H
#define XLR8ML_DMA_POLL_H

#include <stdint.h>
#include <neorv32.h>

static inline uint32_t poll_cycle(void) {
    uint32_t value;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    return value;
}

static uint32_t copy_dma_words(uintptr_t source, uintptr_t destination, uint32_t words,
                               uint32_t *wait_cycles) {
    const uint32_t config = ((uint32_t)DMA_TYPE_INC_WORD << DMA_CONF_SRC_LSB) |
                            ((uint32_t)DMA_TYPE_INC_WORD << DMA_CONF_DST_LSB) | words;
    neorv32_dma_irq_ack();
    if (neorv32_dma_program((uint32_t)source, (uint32_t)destination, config) != 0) {
        return 0;
    }
    neorv32_dma_start();
    const uint32_t start = poll_cycle();
    for (uint32_t count = 1; count <= 16384; ++count) {
        const int status = neorv32_dma_status();
        if (status == DMA_STATUS_DONE) {
            *wait_cycles += poll_cycle() - start;
            return count;
        }
        if (status == DMA_STATUS_ERROR) {
            break;
        }
    }
    return 0;
}

#endif
