#include <stdint.h>
#include <neorv32.h>

enum {
    N_LAYERS    = 3,
    LEN_IN      = 16,
    CIN         = 16,
    COUT        = 16,
    KERNEL      = 16,
    W_WORDS     = 1024, // 4096 B per layer (16*16*16)
    W_BYTES     = W_WORDS * 4,
    DDR_IN_BASE = 0x00002000U,
    DDR_W_BASE  = 0x00004000U, // 4 layers at +0x0000, +0x1000, +0x2000, +0x3000

    REG_STATUS      = 0x004 / 4,
    REG_SHAPE       = 0x00c / 4,
    REG_SPAD_IN     = 0x010 / 4,
    REG_SPAD_OUT    = 0x014 / 4,
    REG_LAYER_START = 0x018 / 4,
    REG_SPAD_W      = 0x01c / 4,
    REG_QBIAS       = 0x400 / 4,
    REG_QMULT       = 0x440 / 4,
    REG_QSHIFT      = 0x480 / 4,
    REG_QGLOB       = 0x4c0 / 4,

    DMA_CTRL  = 0x00 / 4,
    DMA_DDR   = 0x04 / 4,
    DMA_BRAM  = 0x08 / 4,
    DMA_BYTES = 0x0c / 4,
};

static uint32_t act_in[LEN_IN * CIN / 4];     // 1024 B
static uint32_t act_out_seq[LEN_IN * COUT / 4];
static uint32_t act_out_dbl[LEN_IN * COUT / 4];
static uint32_t w_buf[2][W_WORDS];            // Ping-pong 2 x 4 KiB in DMEM

static inline uint32_t cycle(void) {
    uint32_t v;
    __asm__ volatile ("csrr %0, mcycle" : "=r"(v) : : "memory");
    return v;
}

static uint32_t fnv1a_words(const uint32_t *w, uint32_t n) {
    uint32_t h = UINT32_C(2166136261);
    for (uint32_t i = 0; i < n; ++i) {
        uint32_t v = w[i];
        for (uint32_t b = 0; b < 4U; ++b) {
            h = (h ^ ((v >> (8U * b)) & 0xFFU)) * UINT32_C(16777619);
        }
    }
    return h;
}

static void dma_start_direct(volatile uint32_t *dma, uint32_t ddr_addr, void *dmem_dst, uint32_t nbytes) {
    const uint32_t off = (uint32_t)(uintptr_t)dmem_dst & 0xFFFFU;
    __asm__ volatile ("fence" ::: "memory");
    dma[DMA_DDR]   = ddr_addr;
    dma[DMA_BRAM]  = off;
    dma[DMA_BYTES] = nbytes;
    dma[DMA_CTRL]  = 0x9U; // start=1 | to_ddr=0 | single=0 | direct=1
}

static void dma_wait(volatile uint32_t *dma) {
    while ((dma[DMA_CTRL] & 2U) == 0U) {} // wait done
    __asm__ volatile ("fence" ::: "memory");
}

static void conv_start(volatile uint32_t *regs, const void *in, const void *w, void *out) {
    regs[REG_SHAPE] = 4U | (4U << 3) | ((KERNEL - 1U) << 8) | (LEN_IN << 12);
    for (uint32_t c = 0; c < COUT; ++c) {
        regs[REG_QBIAS + c]  = 0U;
        regs[REG_QMULT + c]  = UINT32_C(0x40000000);
        regs[REG_QSHIFT + c] = (uint32_t)(-8);
    }
    regs[REG_QGLOB] = (UINT32_C(0x80) << 8) | (UINT32_C(127) << 16);
    __asm__ volatile ("fence" ::: "memory");
    regs[REG_SPAD_W]      = (uint32_t)(uintptr_t)w;
    regs[REG_SPAD_IN]     = (uint32_t)(uintptr_t)in;
    regs[REG_SPAD_OUT]    = (uint32_t)(uintptr_t)out;
    regs[REG_LAYER_START] = 0x0fU;
}

static void conv_wait(volatile uint32_t *regs) {
    while ((regs[REG_STATUS] & 1U) == 0U) {}
    __asm__ volatile ("fence" ::: "memory");
}

int main(void) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    volatile uint32_t *const dma  = (volatile uint32_t *)(uintptr_t)UINT32_C(0xe0000000);
    neorv32_rte_setup();
    neorv32_uart0_setup(19200, 0);
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
    neorv32_gpio_port_set(0U);

    neorv32_uart0_printf("DDR2_DBL_STAGE=INIT_OK\n");
    // Wait until MIG calibration synchronized across CDC (gpio_i[0])
    while ((neorv32_gpio_port_get() & 1U) == 0U) {}
    neorv32_uart0_printf("DDR2_DBL_STAGE=CALIB_OK\n");

    // Fetch input tensor from DDR2 once via direct burst DMA
    const uint32_t ti0 = cycle();
    dma_start_direct(dma, DDR_IN_BASE, act_in, sizeof(act_in));
    dma_wait(dma);
    const uint32_t in_dma_cyc = cycle() - ti0;
    neorv32_uart0_printf("DDR2_DBL_STAGE=IN_DMA_OK,cyc=%u\n", in_dma_cyc);

    // Mode A: Sequential (DMA layer k -> wait -> Conv layer k -> wait)
    uint32_t h_seq = 2166136261U;
    uint32_t seq_dma_cyc = 0, seq_conv_cyc = 0;
    const uint32_t ts0 = cycle();
    for (uint32_t k = 0; k < N_LAYERS; ++k) {
        uint32_t t0 = cycle();
        dma_start_direct(dma, DDR_W_BASE + k * W_BYTES, w_buf[k & 1U], W_BYTES);
        dma_wait(dma);
        seq_dma_cyc += cycle() - t0;

        t0 = cycle();
        conv_start(regs, act_in, w_buf[k & 1U], act_out_seq);
        conv_wait(regs);
        seq_conv_cyc += cycle() - t0;

        h_seq ^= fnv1a_words(act_out_seq, LEN_IN * COUT / 4U);
    }
    const uint32_t seq_tot_cyc = cycle() - ts0;
    neorv32_uart0_printf("DDR2_DBL_STAGE=SEQ_OK,dma=%u,conv=%u,tot=%u\n", seq_dma_cyc, seq_conv_cyc, seq_tot_cyc);

    // Mode B: Double-Buffered Ping-Pong (overlap DMA k+1 with Conv k across CDC!)
    uint32_t h_dbl = 2166136261U;
    const uint32_t td0 = cycle();
    dma_start_direct(dma, DDR_W_BASE, w_buf[0], W_BYTES);
    dma_wait(dma);
    for (uint32_t k = 0; k < N_LAYERS; ++k) {
        const uint32_t cur = k & 1U;
        const uint32_t nxt = (k + 1U) & 1U;
        if (k + 1U < N_LAYERS) {
            dma_start_direct(dma, DDR_W_BASE + (k + 1U) * W_BYTES, w_buf[nxt], W_BYTES);
        }
        conv_start(regs, act_in, w_buf[cur], act_out_dbl);
        conv_wait(regs);
        if (k + 1U < N_LAYERS) {
            dma_wait(dma);
        }
        h_dbl ^= fnv1a_words(act_out_dbl, LEN_IN * COUT / 4U);
    }
    const uint32_t dbl_tot_cyc = cycle() - td0;

    const int match = (h_seq == h_dbl);
    const int32_t saved_cyc = (int32_t)seq_tot_cyc - (int32_t)dbl_tot_cyc;
    neorv32_uart0_printf("DDR2_DBL_RESULT,in_dma_cyc=%u,seq_dma_cyc=%u,seq_conv_cyc=%u,seq_tot_cyc=%u,dbl_tot_cyc=%u,saved_cyc=%d,hash_seq=0x%08x,hash_dbl=0x%08x,match=%d\n",
        in_dma_cyc, seq_dma_cyc, seq_conv_cyc, seq_tot_cyc, dbl_tot_cyc, (int)saved_cyc, h_seq, h_dbl, match);
    neorv32_uart0_printf("DDR2_DBL_PASS=%d\n", match);
    neorv32_gpio_port_set(match ? UINT32_C(0x80000001) : UINT32_C(0x80000000));
    return match ? 0 : 1;
}
