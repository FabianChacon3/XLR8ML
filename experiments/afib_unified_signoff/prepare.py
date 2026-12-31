"""Stage the canonical CNN1 application with Z2 and observable inference boundaries."""
from pathlib import Path
import sys

repo = Path(__file__).resolve().parents[2]
work = Path(sys.argv[1])
real = (repo / 'experiments/afib_real_e2e/firmware/main.c').read_text()
z2 = (repo / 'experiments/afib_zscore_opt/firmware/main.c').read_text()

# Only replace the normalization implementation. The real CNN1 graph is unchanged.
start = real.index('static uint32_t isqrt_u64(')
end = real.index('// Requantizacion', start)
zstart = z2.index('static uint32_t isqrt_u32(')
zend = z2.index('static inline int8_t requant_sample(', zstart)
source = real[:start] + z2[zstart:zend] + real[end:]


def replace_once(source, anchor, replacement):
    if source.count(anchor) != 1:
        raise ValueError(f'Expected exactly one anchor: {anchor}')
    return source.replace(anchor, replacement)


# Channels 14 and 15 are unused by CNN1 (max 3 channels). These existing
# writable quantization registers give a gate-level observer precise boundaries
# without modifying the interface or adding hardware. Fence orders the markers.
source = replace_once(source, '        const uint32_t t2 = cycle();',
    '        regs[REG_QBIAS + 15] = 0;\n'
    '        __asm__ volatile ("fence" ::: "memory");\n'
    '        const uint32_t t2 = cycle();')
source = replace_once(source, '        const uint32_t inf_cyc = t3 - t2;',
    '        const uint32_t inf_cyc = t3 - t2;\n'
    '        regs[REG_QMULT + 15] = inf_cyc;\n'
    '        __asm__ volatile ("fence" ::: "memory");')
source = replace_once(source, '        l_errors += l_err;',
    '        l_errors += l_err;\n'
    '        regs[REG_QBIAS + 14] = ((z_err | l_err) << 24) |\n'
    '            ((uint32_t)(uint8_t)logits[2] << 16) |\n'
    '            ((uint32_t)(uint8_t)logits[1] << 8) | (uint8_t)logits[0];')
(work / 'main.c').write_text(source, encoding='ascii', errors='strict')
