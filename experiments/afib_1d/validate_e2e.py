"""End-to-end Python oracle for chained CNN1 inference on the integrated Nexys SoC."""
import argparse
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
PROFILE_DIR = HERE.parent / "afib_profile"
sys.path.insert(0, str(PROFILE_DIR))
import reference as p  # noqa: E402


def conv1d_sw(x, w, bias, mult, shift, len_in, c_in, c_out, stride, clamp_min):
    len_out = (len_in + stride - 1) // stride
    out = []
    for pos in range(len_out):
        first_in = pos * stride - 7
        first_tap = -first_in if first_in < 0 else 0
        end_tap = len_in - first_in if first_in + 16 > len_in else 16
        sums = [0] * c_out
        for tap in range(first_tap, end_tap):
            in_base = (first_in + tap) * c_in
            w_base = tap * c_in * c_out
            for ic in range(c_in):
                a = x[in_base + ic]
                for oc in range(c_out):
                    sums[oc] += a * w[w_base + ic * c_out + oc]
        for oc in range(c_out):
            out.append(p.requant_sample(sums[oc], oc, bias, mult, shift, clamp_min))
    return out


def maxpool_2ch(x, len_in, stride):
    len_out = (len_in + stride - 1) // stride
    out = []
    for pos in range(len_out):
        i0 = pos * stride
        has_next = i0 + 1 < len_in
        for c in range(2):
            v = x[i0 * 2 + c]
            if has_next and x[(i0 + 1) * 2 + c] > v:
                v = x[(i0 + 1) * 2 + c]
            out.append(v)
    return out


def avgpool_2ch(x, len_in, stride):
    len_out = (len_in + stride - 1) // stride
    out = []
    for pos in range(len_out):
        i0 = pos * stride
        if i0 + 1 < len_in:
            for c in range(2):
                out.append(int((x[i0 * 2 + c] + x[(i0 + 1) * 2 + c]) / 2))
        else:
            out.extend(x[i0 * 2 : i0 * 2 + 2])
    return out


def residual_add(a, b):
    ma, mb = 0x45000000, 0x3B000000
    out = []
    for av, bv in zip(a, b):
        prod = (av << 16) * ma + (bv << 16) * mb
        high = p.s32((prod + (1 << 30)) >> 31)
        q = (high >> 16) + (1 if (high & 0xFFFF) > (0x7FFF + (1 if high < 0 else 0)) else 0)
        out.append(-128 if q < -128 else 127 if q > 127 else q)
    return out


def preact_relu(x, bias, mult, shift, length, ch):
    return [p.requant_sample(x[pos * ch + c] * 16, c, bias, mult, shift, 0)
            for pos in range(length) for c in range(ch)]


def run_oracle():
    rng = [0x20261201]
    x = p.fill_i8(2049, rng)
    stage_xor = 0

    # Red 1
    w = p.fill_i8(16 * 1 * 2, rng)
    bias, mult, shift = p.fill_qparams(2, rng)
    main = conv1d_sw(x, w, bias, mult, shift, 2049, 1, 2, 1, 0)
    h_red1 = p.fnv1a(main)
    stage_xor ^= h_red1

    # Red 2
    skip = maxpool_2ch(main, 2049, 2)
    w = p.fill_i8(16 * 2 * 2, rng)
    bias, mult, shift = p.fill_qparams(2, rng)
    t = conv1d_sw(main, w, bias, mult, shift, 2049, 2, 2, 1, 0)
    w = p.fill_i8(16 * 2 * 2, rng)
    bias, mult, shift = p.fill_qparams(2, rng)
    t = conv1d_sw(t, w, bias, mult, shift, 2049, 2, 2, 2, -128)
    main = residual_add(t, skip)
    stage_xor ^= p.fnv1a(main)

    cur_len = 1025
    for b in range(8):
        ds = 2 if b == 0 else 1
        next_len = (cur_len + ds - 1) // ds
        skip = maxpool_2ch(main, cur_len, ds)
        bias, mult, shift = p.fill_qparams(2, rng)
        t = preact_relu(main, bias, mult, shift, cur_len, 2)
        w = p.fill_i8(16 * 2 * 2, rng)
        bias, mult, shift = p.fill_qparams(2, rng)
        t = conv1d_sw(t, w, bias, mult, shift, cur_len, 2, 2, 1, 0)
        w = p.fill_i8(16 * 2 * 2, rng)
        bias, mult, shift = p.fill_qparams(2, rng)
        t = conv1d_sw(t, w, bias, mult, shift, cur_len, 2, 2, 1, -128)
        t = avgpool_2ch(t, cur_len, ds)
        main = residual_add(t, skip)
        cur_len = next_len
        stage_xor ^= p.fnv1a(main)

    bias, mult, shift = p.fill_qparams(2, rng)
    t = preact_relu(main, bias, mult, shift, 513, 2)
    wd = p.fill_i8(1026 * 3, rng)
    bias, mult, shift = p.fill_qparams(3, rng)
    logits = []
    for c in range(3):
        total = sum(t[i] * wd[c * 1026 + i] for i in range(1026))
        logits.append(p.requant_sample(total, c, bias, mult, shift, -128))
    return h_red1, logits, p.fnv1a(logits), stage_xor


def validate_log(log_path: Path):
    text = log_path.read_text(encoding="utf-8", errors="replace")
    if "AFIB_E2E_ERROR" in text or "NEORV32-RTE-PANIC" in text or "END_AFIB_E2E" not in text:
        raise SystemExit("AFib E2E log incomplete or errored.")
    red1 = re.findall(r"^AFIB_E2E_RED1,(\d+),(\d+),(\d+),(\d+)\s*$", text, re.M)
    res = re.findall(r"^AFIB_E2E_RESULT,(\d+),(\d+),(\d+),(-?\d+),(-?\d+),(-?\d+),(\d+),(\d+)\s*$", text, re.M)
    if len(red1) != 1 or len(res) != 1:
        raise SystemExit("Missing E2E summary lines.")
    sw_red1, hw_red1, h_sw, h_hw = map(int, red1[0])
    tot, conv, non_conv, l0, l1, l2, h_final, sxor = map(int, res[0])
    exp_red1, exp_logits, exp_hfinal, exp_sxor = run_oracle()
    if (h_sw, h_hw, [l0, l1, l2], h_final, sxor) != (exp_red1, exp_red1, exp_logits, exp_hfinal, exp_sxor):
        raise SystemExit(
            f"Oracle mismatch: got logits={[l0,l1,l2]} xor={sxor:08x}, "
            f"expected logits={exp_logits} xor={exp_sxor:08x}"
        )
    speedup = f"{sw_red1/hw_red1:.2f}x" if hw_red1 else "host"
    print(f"CNN1 E2E exact match vs Python oracle: logits={exp_logits}, stage_xor={sxor:08x}, "
          f"Red1 SW={sw_red1} vs HW={hw_red1} ({speedup}), "
          f"Total E2E={tot} cycles ({tot/100_000:.2f} ms @ 100MHz, Conv={conv}, NonConv={non_conv}).")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("log", type=Path, nargs="?")
    args = parser.parse_args()
    if args.log:
        validate_log(args.log)
    else:
        h_r1, logits, hf, sx = run_oracle()
        print(f"Oracle CNN1: red1={h_r1:08x}, logits={logits}, final={hf:08x}, xor={sx:08x}")
