"""Reference oracle and CNN1/CNN4 cycle breakdown for Fajardo et al. (2025)."""

import argparse
import csv
from pathlib import Path
import re


KERNEL = 16
PAD_LEFT = 7

CONVS = [
    (0, 2049, 1, 2, 1, 0),
    (1, 2049, 2, 2, 1, 0),
    (2, 2049, 2, 2, 2, -128),
    (3, 1025, 2, 2, 1, 0),
    (4, 513, 2, 2, 1, 0),
    (5, 513, 2, 4, 1, 0),
    (6, 513, 4, 4, 1, -128),
    (7, 257, 4, 4, 1, 0),
    (8, 257, 4, 8, 1, 0),
    (9, 257, 8, 8, 1, -128),
    (10, 129, 8, 8, 1, 0),
    (11, 129, 8, 16, 1, 0),
    (12, 129, 16, 16, 1, -128),
]
AVGS = [
    (0, 1025, 2, 2),
    (1, 513, 2, 1),
    (2, 513, 4, 2),
    (3, 257, 4, 1),
    (4, 257, 8, 2),
    (5, 129, 8, 1),
    (6, 129, 16, 2),
]
MAXS = [
    (0, 2049, 2, 2, 2),
    (1, 1025, 2, 2, 2),
    (2, 513, 2, 2, 1),
    (3, 513, 2, 4, 2),
    (4, 257, 4, 4, 1),
    (5, 257, 4, 8, 2),
    (6, 129, 8, 8, 1),
    (7, 129, 8, 16, 2),
]
VECS = [
    (0, 1025, 2),
    (1, 513, 2),
    (2, 257, 4),
    (3, 129, 8),
    (4, 65, 16),
]
DENSES = [(0, 1026, 3), (1, 1040, 3)]


def s32(x: int) -> int:
    x &= 0xFFFFFFFF
    return x - 0x100000000 if x & 0x80000000 else x


def s8(x: int) -> int:
    x &= 0xFF
    return x - 0x100 if x & 0x80 else x


def lcg_u32(state: list[int]) -> int:
    state[0] = (1664525 * state[0] + 1013904223) & 0xFFFFFFFF
    return state[0]


def fill_i8(count: int, state: list[int]) -> list[int]:
    return [s8((lcg_u32(state) >> 24) - 128) for _ in range(count)]


def fill_qparams(ch: int, state: list[int]):
    bias, mult, shift = [], [], []
    for _ in range(ch):
        bias.append((lcg_u32(state) >> 20) - 2048)
        mult.append(0x40000000 | (lcg_u32(state) & 0x3FFFFFFF))
        shift.append(5 + ((lcg_u32(state) >> 24) & 7))
    return bias, mult, shift


def fnv1a(data: list[int]) -> int:
    h = 2166136261
    for v in data:
        h = ((h ^ (v & 0xFF)) * 16777619) & 0xFFFFFFFF
    return h


def requant_sample(raw: int, c: int, bias, mult, shift, clamp_min: int) -> int:
    corrected = s32(raw + bias[c])
    product = corrected * mult[c]
    high = s32((product + (1 << 30)) >> 31)
    sh = shift[c]
    mask = (1 << sh) - 1
    threshold = (mask >> 1) + (1 if high < 0 else 0)
    q = (high >> sh) + (1 if (high & mask) > threshold else 0)
    return clamp_min if q < clamp_min else 127 if q > 127 else q


def expected_hashes() -> dict[tuple[str, int], int]:
    hashes = {}
    for cid, len_in, c_in, c_out, stride, clamp_min in CONVS:
        len_out = (len_in + stride - 1) // stride
        st = [0x6432A567 + cid]
        x = fill_i8(len_in * c_in, st)
        w = fill_i8(KERNEL * c_in * c_out, st)
        bias, mult, shift = fill_qparams(c_out, st)
        out = []
        for pos in range(len_out):
            first_in = pos * stride - PAD_LEFT
            first_tap = -first_in if first_in < 0 else 0
            end_tap = len_in - first_in if first_in + KERNEL > len_in else KERNEL
            sums = [0] * c_out
            for tap in range(first_tap, end_tap):
                in_base = (first_in + tap) * c_in
                w_base = tap * c_in * c_out
                for ic in range(c_in):
                    a = x[in_base + ic]
                    for oc in range(c_out):
                        sums[oc] += a * w[w_base + ic * c_out + oc]
            for oc in range(c_out):
                out.append(requant_sample(sums[oc], oc, bias, mult, shift, clamp_min))
        hashes[("conv", cid)] = fnv1a(out)

    for pid, len_in, ch, stride in AVGS:
        len_out = (len_in + stride - 1) // stride
        st = [0x71000000 + pid]
        x = fill_i8(len_in * ch, st)
        out = []
        for pos in range(len_out):
            i0 = pos * stride
            if i0 + 1 < len_in:
                for c in range(ch):
                    out.append(int((x[i0 * ch + c] + x[(i0 + 1) * ch + c]) / 2))
            else:
                for c in range(ch):
                    out.append(x[i0 * ch + c])
        hashes[("avg", pid)] = fnv1a(out)

    for mid, len_in, c_in, c_out, stride in MAXS:
        len_out = (len_in + stride - 1) // stride
        st = [0x72000000 + mid]
        x = fill_i8(len_in * c_in, st)
        out = []
        for pos in range(len_out):
            i0 = pos * stride
            has_next = i0 + 1 < len_in
            for c in range(c_in):
                v = x[i0 * c_in + c]
                if has_next and x[(i0 + 1) * c_in + c] > v:
                    v = x[(i0 + 1) * c_in + c]
                out.append(v)
            out.extend([0] * (c_out - c_in))
        hashes[("max", mid)] = fnv1a(out)

    for vid, length, ch in VECS:
        st = [0x73000000 + vid]
        a = fill_i8(length * ch, st)
        b = fill_i8(length * ch, st)
        bias, mult, shift = fill_qparams(ch, st)
        relu_out = [requant_sample(a[p * ch + c] * 16, c, bias, mult, shift, 0)
                    for p in range(length) for c in range(ch)]
        hashes[("relu", vid)] = fnv1a(relu_out)
        ma, mb = 0x45000000, 0x3B000000
        add_out = []
        for av, bv in zip(a, b):
            prod = (av << 16) * ma + (bv << 16) * mb
            high = s32((prod + (1 << 30)) >> 31)
            q = (high >> 16) + (1 if (high & 0xFFFF) > (0x7FFF + (1 if high < 0 else 0)) else 0)
            add_out.append(-128 if q < -128 else 127 if q > 127 else q)
        hashes[("add", vid)] = fnv1a(add_out)

    for did, flat_len, classes in DENSES:
        st = [0x74000000 + did]
        x = fill_i8(flat_len, st)
        w = fill_i8(flat_len * classes, st)
        bias, mult, shift = fill_qparams(classes, st)
        out = []
        for c in range(classes):
            total = sum(x[i] * w[c * flat_len + i] for i in range(flat_len))
            out.append(requant_sample(total, c, bias, mult, shift, -128))
        hashes[("dense", did)] = fnv1a(out)
    return hashes


def parse_logs(logs: list[Path], oracle: dict[tuple[str, int], int]):
    ops = {}
    for path in logs:
        text = path.read_text(encoding="utf-8", errors="replace")
        if "NEORV32-RTE-PANIC" in text or "AFIB_DONE" not in text:
            raise ValueError(f"Incomplete or errored log: {path}")
        for m in re.findall(r"^AFIB_CONV,(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+)\s*$", text, re.M):
            cid, li, lo, ci, co, st, mac_cyc, req_cyc, h = map(int, m)
            if oracle[("conv", cid)] != h:
                raise ValueError(f"Conv {cid} hash mismatch: got {h}, expected {oracle[('conv', cid)]}")
            ops[("conv", cid)] = {"kind": "conv1d", "id": cid, "len_in": li, "len_out": lo,
                                  "c_in": ci, "c_out": co, "stride": st,
                                  "macs": lo * KERNEL * ci * co,
                                  "mac_cycles": mac_cyc, "requant_cycles": req_cyc,
                                  "total_cycles": mac_cyc + req_cyc, "hash": f"{h:08x}"}
        for m in re.findall(r"^AFIB_POOL,(avg|max),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+)\s*$", text, re.M):
            kind, pid, li, lo, ci, co, st, cyc, h = m[0], *map(int, m[1:])
            if oracle[(kind, pid)] != h:
                raise ValueError(f"{kind} {pid} hash mismatch")
            ops[(kind, pid)] = {"kind": kind, "id": pid, "len_in": li, "len_out": lo,
                                "c_in": ci, "c_out": co, "stride": st, "macs": 0,
                                "mac_cycles": 0, "requant_cycles": 0,
                                "total_cycles": cyc, "hash": f"{h:08x}"}
        for m in re.findall(r"^AFIB_VEC,(relu|add),(\d+),(\d+),(\d+),(\d+),(\d+)\s*$", text, re.M):
            kind, vid, length, ch, cyc, h = m[0], *map(int, m[1:])
            if oracle[(kind, vid)] != h:
                raise ValueError(f"{kind} {vid} hash mismatch")
            ops[(kind, vid)] = {"kind": kind, "id": vid, "len_in": length, "len_out": length,
                                "c_in": ch, "c_out": ch, "stride": 1, "macs": 0,
                                "mac_cycles": 0, "requant_cycles": 0,
                                "total_cycles": cyc, "hash": f"{h:08x}"}
        for m in re.findall(r"^AFIB_DENSE,(\d+),(\d+),(\d+),(\d+),(\d+)\s*$", text, re.M):
            did, fl, cl, cyc, h = map(int, m)
            if oracle[("dense", did)] != h:
                raise ValueError(f"dense {did} hash mismatch")
            ops[("dense", did)] = {"kind": "dense", "id": did, "len_in": fl, "len_out": 1,
                                   "c_in": fl, "c_out": cl, "stride": 1, "macs": fl * cl,
                                   "mac_cycles": cyc, "requant_cycles": 0,
                                   "total_cycles": cyc, "hash": f"{h:08x}"}
    return ops


def build_model_rows(ops):
    # Exact layer multiplicities from Fajardo et al. (2025), Fig. 3 & Fig. 5.
    cnn1 = {
        "conv": [(0, 1), (1, 1), (2, 1), (3, 2), (4, 14)],
        "avg": [(0, 1), (1, 7)],
        "max": [(0, 1), (1, 1), (2, 7)],
        "relu": [(0, 1), (1, 8)],   # 8 blue pre-acts + 1 head pre-act: 1*(1025,2) + 8*(513,2)
        "add": [(0, 1), (1, 8)],
        "dense": [(0, 1)],
    }
    cnn4 = {
        "conv": [(0, 1), (1, 1), (2, 1), (3, 2), (4, 6), (5, 1), (6, 1),
                 (7, 6), (8, 1), (9, 1), (10, 6), (11, 1), (12, 1)],
        "avg": [(0, 1), (1, 3), (2, 1), (3, 3), (4, 1), (5, 3), (6, 1)],
        "max": [(0, 1), (1, 1), (2, 3), (3, 1), (4, 3), (5, 1), (6, 3), (7, 1)],
        "relu": [(0, 1), (1, 4), (2, 4), (3, 4), (4, 1)],
        "add": [(0, 1), (1, 4), (2, 4), (3, 4), (4, 1)],
        "dense": [(1, 1)],
    }
    rows = []
    for model_name, spec in (("CNN1", cnn1), ("CNN4", cnn4)):
        conv_mac_cyc = sum(ops[("conv", i)]["mac_cycles"] * n for i, n in spec["conv"])
        conv_req_cyc = sum(ops[("conv", i)]["requant_cycles"] * n for i, n in spec["conv"])
        conv_macs = sum(ops[("conv", i)]["macs"] * n for i, n in spec["conv"])
        avg_cyc = sum(ops[("avg", i)]["total_cycles"] * n for i, n in spec["avg"])
        max_cyc = sum(ops[("max", i)]["total_cycles"] * n for i, n in spec["max"])
        relu_cyc = sum(ops[("relu", i)]["total_cycles"] * n for i, n in spec["relu"])
        add_cyc = sum(ops[("add", i)]["total_cycles"] * n for i, n in spec["add"])
        dense_cyc = sum(ops[("dense", i)]["total_cycles"] * n for i, n in spec["dense"])
        dense_macs = sum(ops[("dense", i)]["macs"] * n for i, n in spec["dense"])
        total = conv_mac_cyc + conv_req_cyc + avg_cyc + max_cyc + relu_cyc + add_cyc + dense_cyc
        c2_conv = sum(ops[("conv", i)]["total_cycles"] * n for i, n in spec["conv"]
                      if ops[("conv", i)]["c_out"] <= 2)
        c2_macs = sum(ops[("conv", i)]["macs"] * n for i, n in spec["conv"]
                      if ops[("conv", i)]["c_out"] <= 2)
        rows.append({
            "model": model_name,
            "total_macs": conv_macs + dense_macs,
            "conv1d_macs": conv_macs,
            "conv1d_c_out_le2_mac_pct": round(100.0 * c2_macs / conv_macs, 2),
            "conv1d_mac_cycles": conv_mac_cyc,
            "conv1d_requant_cycles": conv_req_cyc,
            "conv1d_total_cycles": conv_mac_cyc + conv_req_cyc,
            "conv1d_pct": round(100.0 * (conv_mac_cyc + conv_req_cyc) / total, 2) if total else 0.0,
            "conv1d_c_out_le2_cycle_pct": round(100.0 * c2_conv / (conv_mac_cyc + conv_req_cyc), 2) if (conv_mac_cyc + conv_req_cyc) else 0.0,
            "avgpool_cycles": avg_cyc,
            "maxpool_cycles": max_cyc,
            "preact_relu_cycles": relu_cyc,
            "residual_add_cycles": add_cyc,
            "dense_cycles": dense_cyc,
            "total_cycles": total,
            "latency_100mhz_ms": round(total / 100_000.0, 3),
        })
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("logs", type=Path, nargs="*")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    oracle = expected_hashes()
    if not args.logs:
        print(f"Oracle generated {len(oracle)} exact operator hashes.")
        return
    ops = parse_logs(args.logs, oracle)
    if len(ops) != len(oracle):
        missing = sorted(set(oracle) - set(ops))
        raise ValueError(f"Missing {len(missing)} operators: {missing[:5]}")
    model_rows = build_model_rows(ops)
    op_rows = [ops[k] for k in sorted(ops, key=lambda x: (x[0], x[1]))]
    if args.output:
        args.output.mkdir(parents=True, exist_ok=True)
        for name, data in (("operators.csv", op_rows), ("models_summary.csv", model_rows)):
            with (args.output / name).open("w", encoding="utf-8", newline="") as f:
                w = csv.DictWriter(f, fieldnames=list(data[0].keys()), lineterminator="\n")
                w.writeheader()
                w.writerows(data)
    for r in model_rows:
        print(r)


if __name__ == "__main__":
    main()
