#include <stdint.h>

#ifndef ECHO_BASE
#error ECHO_BASE selects the AXI aperture
#endif

#define MAX_WORDS 256
static uint32_t source[MAX_WORDS] __attribute__((aligned(64)));
static uint32_t destination[MAX_WORDS] __attribute__((aligned(64)));
static const unsigned words_by_size[] = {1, 8, 16, 64, MAX_WORDS};

static inline uint32_t cycles(void) {
    uint32_t value;
    __asm__ volatile("csrr %0, mcycle" : "=r"(value) : : "memory");
    return value;
}

// Preserve one load and one store per word on both targets.
static __attribute__((noipa)) void copy_words(volatile uint32_t *to,
                                               const volatile uint32_t *from,
                                               unsigned words) {
    for (unsigned i = 0; i < words; ++i) {
        to[i] = from[i];
    }
}

int main(void) {
    volatile uint32_t *const echo = (volatile uint32_t *)(uintptr_t)ECHO_BASE;
    volatile uint32_t *const report = echo + MAX_WORDS;
    for (unsigned size = 0; size < sizeof(words_by_size) / sizeof(words_by_size[0]); ++size) {
        const unsigned words = words_by_size[size];
        for (unsigned rep = 0; rep < 3; ++rep) {
            uint32_t pattern = UINT32_C(0x36e4b0ed) ^ (words << 8) ^ rep;
            for (unsigned i = 0; i < words; ++i) {
                pattern = (pattern << 7) ^ (pattern >> 9) ^ (pattern << 8);
                source[i] = pattern;
                destination[i] = ~pattern;
            }
            uint32_t start = cycles();
            const uint32_t empty = cycles() - start;
            start = cycles();
            copy_words(echo, source, words);
            const uint32_t write = cycles() - start;
            start = cycles();
            copy_words(destination, echo, words);
            const uint32_t read = cycles() - start;

            unsigned errors = 0;
            for (unsigned i = 0; i < words; ++i) {
                errors += source[i] != destination[i];
            }
            *report = words * 4;
            *report = rep;
            *report = empty;
            *report = write;
            *report = read;
            *report = errors;
        }
    }
    *report = UINT32_C(0xec40d00e);
    return 0;
}

