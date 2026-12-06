#include <stdint.h>

#include <neorv32.h>

#define DMA_BASE UINT32_C(0xe0000000)
#define BRAM_BASE UINT32_C(0xe0002000)

enum {
    DMA_CONTROL = 0, DMA_DDR_OFFSET, DMA_BRAM_OFFSET, DMA_COUNT,
    DMA_START = 1, DMA_TO_DDR = 2,
    DMA_BUSY = 1, DMA_DONE = 2,
    WORDS = 8
};

static int transfer(volatile uint32_t *dma, uint32_t control, uint32_t local_offset) {
    dma[DMA_DDR_OFFSET] = 0x0ff8;
    dma[DMA_BRAM_OFFSET] = local_offset;
    dma[DMA_COUNT] = WORDS * sizeof(uint32_t);
    dma[DMA_CONTROL] = control | DMA_START;
    for (unsigned i = 0; i < 2048; ++i) {
        uint32_t status = dma[DMA_CONTROL];
        if ((status & DMA_BUSY) == 0) {
            return status == DMA_DONE;
        }
    }
    return 0;
}

static uint32_t pattern(unsigned i) {
    return UINT32_C(0xa7e214bf) ^ (UINT32_C(0x1234567) * i);
}

int main(void) {
    volatile uint32_t *dma = (volatile uint32_t *)(uintptr_t)DMA_BASE;
    volatile uint32_t *bram = (volatile uint32_t *)(uintptr_t)BRAM_BASE;
    neorv32_rte_setup();
    while ((neorv32_gpio_port_get() & 1U) == 0) {
        // DDR2 calibration status is on GPIO input 0.
    }
    for (unsigned i = 0; i < WORDS; ++i) {
        bram[i] = pattern(i);
        bram[WORDS + i] = ~pattern(i);
    }
    if (!transfer(dma, DMA_TO_DDR, 0) || !transfer(dma, 0, WORDS * sizeof(uint32_t))) {
        neorv32_gpio_port_set(UINT32_C(0x80000002));
        return 1;
    }
    for (unsigned i = 0; i < WORDS; ++i) {
        if (bram[WORDS + i] != pattern(i)) {
            neorv32_gpio_port_set(UINT32_C(0x80000003));
            return 1;
        }
    }
    neorv32_gpio_port_set(UINT32_C(0x80000001));
    return 0;
}
