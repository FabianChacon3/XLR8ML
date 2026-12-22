"""Exporta CNN1_cal real al contrato bit-exacto de XLR8ML NEORV32-SoC y ejecuta ablacion 69a+59b vs REG_VEC_ADD_CFG."""
from __future__ import annotations

import csv
import os
from pathlib import Path

os.environ["TF_CPP_MIN_LOG_LEVEL"] = "2"

import h5py
import matplotlib.pyplot as plt
import numpy as np
import tensorflow as tf
from sklearn.metrics import accuracy_score, f1_score
from sklearn.model_selection import train_test_split

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
FW_DIR = HERE / "firmware"
RES_DIR = HERE / "results"
FW_DIR.mkdir(parents=True, exist_ok=True)
RES_DIR.mkdir(parents=True, exist_ok=True)

DATA_PATH = Path(os.environ.get("XLR8ML_AFIB_DATA", Path.home() / "Downloads" / "training_set_500.h5"))
KERAS_PATH = REPO / "experiments" / "afib_training" / "artifacts" / "cnn1_cal_fp32.keras"
REF_VEC_NPZ = REPO / "experiments" / "afib_training" / "artifacts" / "afib_cnn1_test_vectors.npz"
SEED = 42
KERNEL = 16
PAD_LEFT = 7
CLASS_NAMES = ["Normal", "AFib", "Ruido"]


def fnv1a_i8(arr: np.ndarray) -> int:
    h = 2166136261
    for b in arr.reshape(-1).view(np.uint8):
        h = ((h ^ int(b)) * 16777619) & 0xFFFFFFFF
    return h


def zclip_fp32(a: np.ndarray, clip_z: float = 6.0) -> np.ndarray:
    mu = a.mean(axis=1, keepdims=True)
    sd = a.std(axis=1, keepdims=True)
    return np.clip((a - mu) / (sd + 1e-6), -clip_z, clip_z).astype(np.float32)


def isqrt_u64(n: int) -> int:
    if n <= 0:
        return 0
    x = n
    y = (x + 1) >> 1
    while y < x:
        x = y
        y = (x + n // x) >> 1
    return x


def zscore_q12_to_int8_single(x_i16: np.ndarray) -> np.ndarray:
    """Version 100% entera (1 sola division por trama) identica al firmware C."""
    v = x_i16.reshape(-1).astype(np.int64)
    L = int(v.shape[0])
    s = int(np.sum(v))
    # Division con truncamiento hacia cero (igual que C int64 / int32)
    mean = int(s / L)
    d = v - mean
    var_sum = int(np.sum(d * d))
    var = var_sum // L
    sd = isqrt_u64(var)
    if sd < 1:
        sd = 1
    denom = 6 * sd
    inv_q20 = ((127 << 20) + (denom >> 1)) // denom
    out = np.empty(L, dtype=np.int8)
    for i in range(L):
        di = int(d[i])
        prod = di * inv_q20
        if prod >= 0:
            q = (prod + (1 << 19)) >> 20
        else:
            q = -(((-prod) + (1 << 19)) >> 20)
        if q > 127:
            q = 127
        elif q < -127:
            q = -127
        out[i] = q
    return out


def zscore_q12_to_int8_batch(x_raw_f32: np.ndarray) -> np.ndarray:
    x_i16 = np.clip(np.round(x_raw_f32 * 4096.0), -32768, 32767).astype(np.int16)
    N, L, _ = x_i16.shape
    v = x_i16[:, :, 0].astype(np.int64)
    sums = v.sum(axis=1)
    means = np.trunc(sums / float(L)).astype(np.int64)
    d = v - means[:, None]
    vars_ = (d * d).sum(axis=1) // L
    sds = np.array([max(isqrt_u64(int(vr)), 1) for vr in vars_], dtype=np.int64)
    denom = 6 * sds
    inv_q20 = ((127 << 20) + (denom >> 1)) // denom
    prod = d * inv_q20[:, None]
    q = np.where(prod >= 0, (prod + (1 << 19)) >> 20, -(((-prod) + (1 << 19)) >> 20))
    return np.clip(q, -127, 127).astype(np.int8)[:, :, None]


def quant_mult_exp(real_mult: float) -> tuple[int, int]:
    """Descompone real_mult = (q_mult / 2^31) * 2^exp con q_mult en [0.5, 1.0)*2^31."""
    if real_mult <= 0.0:
        return 0, 0
    exp = int(np.floor(np.log2(real_mult))) + 1
    qm = int(round(real_mult / (2.0 ** exp) * (1 << 31)))
    if qm >= (1 << 31):
        qm >>= 1
        exp += 1
    exp = max(-31, min(30, exp))
    return qm, exp


def hw_requant(raw: np.ndarray, bias: int, mult: int, exp: int, clamp_min: int) -> np.ndarray:
    """Bit-exacto a xlr8ml_vww_requant.vhd (zero=0, max=127)."""
    c = raw.astype(np.int64) + np.int64(bias)
    if exp > 0:
        c = c << exp
        rshift = 0
    else:
        rshift = -exp
    # Emular recorte 32-bit con signo del pipeline VHDL antes de multiplicar
    c = ((c + (1 << 31)) & 0xFFFFFFFF) - (1 << 31)
    prod = c * np.int64(mult)
    high = (prod + (1 << 30)) >> 31
    if rshift > 0:
        mask = (1 << rshift) - 1
        rem = high & mask
        thr = (mask >> 1) + (high < 0).astype(np.int64)
        q = (high >> rshift) + (rem > thr).astype(np.int64)
    else:
        q = high
    return np.clip(q, clamp_min, 127).astype(np.int8)


def hw_resadd(a: np.ndarray, b: np.ndarray, w_a: int, w_b: int) -> np.ndarray:
    """Bit-exacto a vec_resadd_stage1 + stage2 con signed(18 bits) y denominador 128."""
    p = np.int32(w_a) * a.astype(np.int32) + np.int32(w_b) * b.astype(np.int32)
    inc = np.where(p < 0, ((p & 64) != 0) & ((p & 63) != 0), (p & 64) != 0).astype(np.int32)
    q = (p >> 7) + inc
    return np.clip(q, -128, 127).astype(np.int8)


def hw_maxpool(x: np.ndarray, ds: int) -> np.ndarray:
    N, L, C = x.shape
    if ds == 2:
        out_L = (L + 1) // 2
        out = np.empty((N, out_L, C), dtype=np.int8)
        pairs = L // 2
        out[:, :pairs, :] = np.maximum(x[:, 0 : 2 * pairs : 2, :], x[:, 1 : 2 * pairs : 2, :])
        if L & 1:
            out[:, -1, :] = x[:, -1, :]
        return out
    out = np.empty_like(x)
    out[:, :-1, :] = np.maximum(x[:, :-1, :], x[:, 1:, :])
    out[:, -1, :] = x[:, -1, :]
    return out


def hw_avgpool(x: np.ndarray, ds: int) -> np.ndarray:
    N, L, C = x.shape
    if ds == 2:
        out_L = (L + 1) // 2
        out = np.empty((N, out_L, C), dtype=np.int8)
        pairs = L // 2
        s = x[:, 0 : 2 * pairs : 2, :].astype(np.int32) + x[:, 1 : 2 * pairs : 2, :].astype(np.int32)
        s = s + ((s < 0) & ((s & 1) != 0)).astype(np.int32)
        out[:, :pairs, :] = (s >> 1).astype(np.int8)
        if L & 1:
            out[:, -1, :] = x[:, -1, :]
        return out
    out = np.empty_like(x)
    s = x[:, :-1, :].astype(np.int32) + x[:, 1:, :].astype(np.int32)
    s = s + ((s < 0) & ((s & 1) != 0)).astype(np.int32)
    out[:, :-1, :] = (s >> 1).astype(np.int8)
    out[:, -1, :] = x[:, -1, :]
    return out


def hw_conv1d(x_q: np.ndarray, W_q: np.ndarray, bias: list[int], mult: list[int], exp: list[int],
              stride: int, clamp_min: int) -> np.ndarray:
    N, L, Cin = x_q.shape
    K, _, Cout = W_q.shape
    L_out = (L + stride - 1) // stride
    pad_r = max(0, (L_out - 1) * stride + K - PAD_LEFT - L)
    xp = np.pad(x_q.astype(np.int32), ((0, 0), (PAD_LEFT, pad_r), (0, 0)), mode="constant")
    acc = np.zeros((N, L_out, Cout), dtype=np.int32)
    W_i32 = W_q.astype(np.int32)
    for k in range(K):
        sl = xp[:, k : k + L_out * stride : stride, :]
        acc += sl @ W_i32[k]
    out = np.empty((N, L_out, Cout), dtype=np.int8)
    for c in range(Cout):
        out[:, :, c] = hw_requant(acc[:, :, c], bias[c], mult[c], exp[c], clamp_min)
    return out


def fold_conv_bn(conv_l, bn_l):
    W, b = conv_l.get_weights()
    g, beta, mu, var = bn_l.get_weights()
    inv_std = g / np.sqrt(var + bn_l.epsilon)
    return (W * inv_std[None, None, :]).astype(np.float64), ((b - mu) * inv_std + beta).astype(np.float64)


def bn_affine(bn_l):
    g, beta, mu, var = bn_l.get_weights()
    inv_std = g / np.sqrt(var + bn_l.epsilon)
    return inv_std.astype(np.float64), (beta - mu * inv_std).astype(np.float64)


def get_scale(arr: np.ndarray, pct: float = 99.95) -> float:
    return max(float(np.percentile(np.abs(arr), pct)) / 127.0, 1e-6)


def calibrate_hw_params(model, X_cal: np.ndarray, fixed_69_59: bool = False):
    lyrs = {l.name: l for l in model.layers}
    probe_names = ["red1_relu", "red2_relu", "red2_conv2", "red2_add"]
    for b in range(8):
        probe_names += [f"blue{b}_relu1", f"blue{b}_relu2", f"blue{b}_conv2", f"blue{b}_add"]
    probe_names += ["head_relu"]
    pm = tf.keras.Model(model.input, [lyrs[n].output for n in probe_names])
    fouts = dict(zip(probe_names, pm.predict(X_cal, batch_size=64, verbose=0)))

    def pack_conv(conv_name, bn_name, s_x, s_y):
        if bn_name:
            Wf, bf = fold_conv_bn(lyrs[conv_name], lyrs[bn_name])
        else:
            Wf, bf = lyrs[conv_name].get_weights()
            Wf, bf = Wf.astype(np.float64), bf.astype(np.float64)
        Cout = Wf.shape[2]
        Wq = np.zeros_like(Wf, dtype=np.int8)
        qb, qm, qe = [], [], []
        for c in range(Cout):
            sw = max(float(np.max(np.abs(Wf[:, :, c]))) / 127.0, 1e-8)
            Wq[:, :, c] = np.clip(np.round(Wf[:, :, c] / sw), -127, 127).astype(np.int8)
            qb.append(int(round(bf[c] / (s_x * sw))))
            mm, ee = quant_mult_exp((s_x * sw) / s_y)
            qm.append(mm)
            qe.append(ee)
        return {"name": conv_name, "W": Wq, "bias": qb, "mult": qm, "exp": qe}

    def pack_preact(bn_name, s_x, s_y):
        # En hardware: requant_raw_i = vec_preact_byte * 16 (shift_left by 4)
        a, b = bn_affine(lyrs[bn_name])
        qb, qm, qe = [], [], []
        for c in range(len(a)):
            qb.append(int(round(16.0 * b[c] / (a[c] * s_x))))
            mm, ee = quant_mult_exp((a[c] * s_x) / (16.0 * s_y))
            qm.append(mm)
            qe.append(ee)
        return {"name": bn_name, "bias": qb, "mult": qm, "exp": qe}

    s_in = 6.0 / 127.0
    convs, preacts, adds = [], [], []

    # Red 1
    s_r1 = get_scale(fouts["red1_relu"])
    convs.append(pack_conv("red1_conv", "red1_bn", s_in, s_r1))
    s_cur = s_r1

    # Red 2
    s_r2_1 = get_scale(fouts["red2_relu"])
    convs.append(pack_conv("red2_conv1", "red2_bn", s_cur, s_r2_1))
    if fixed_69_59:
        convs.append(pack_conv("red2_conv2", None, s_r2_1, s_cur))
        adds.append((69, 59))
    else:
        s_r2_2 = get_scale(fouts["red2_conv2"])
        s_r2_o = get_scale(fouts["red2_add"])
        convs.append(pack_conv("red2_conv2", None, s_r2_1, s_r2_2))
        adds.append((int(round(128.0 * s_r2_2 / s_r2_o)), int(round(128.0 * s_cur / s_r2_o))))
        s_cur = s_r2_o

    # 8 Blue blocks
    for b in range(8):
        s_pa = get_scale(fouts[f"blue{b}_relu1"])
        preacts.append(pack_preact(f"blue{b}_bn1", s_cur, s_pa))
        s_c1 = get_scale(fouts[f"blue{b}_relu2"])
        convs.append(pack_conv(f"blue{b}_conv1", f"blue{b}_bn2", s_pa, s_c1))
        if fixed_69_59:
            convs.append(pack_conv(f"blue{b}_conv2", None, s_c1, s_cur))
            adds.append((69, 59))
        else:
            s_c2 = get_scale(fouts[f"blue{b}_conv2"])
            s_o = get_scale(fouts[f"blue{b}_add"])
            convs.append(pack_conv(f"blue{b}_conv2", None, s_c1, s_c2))
            adds.append((int(round(128.0 * s_c2 / s_o)), int(round(128.0 * s_cur / s_o))))
            s_cur = s_o

    # Head
    s_hd = get_scale(fouts["head_relu"])
    preacts.append(pack_preact("head_bn", s_cur, s_hd))

    Wd, bd = lyrs["probs"].get_weights()  # (1026, 3)
    s_logit = 12.0 / 127.0
    Wd_q = np.zeros((3, 1026), dtype=np.int8)
    db, dm, de = [], [], []
    for c in range(3):
        sw = max(float(np.max(np.abs(Wd[:, c]))) / 127.0, 1e-8)
        Wd_q[c] = np.clip(np.round(Wd[:, c] / sw), -127, 127).astype(np.int8)
        db.append(int(round(bd[c] / (s_hd * sw))))
        mm, ee = quant_mult_exp((s_hd * sw) / s_logit)
        dm.append(mm)
        de.append(ee)
    dense = {"W": Wd_q, "bias": db, "mult": dm, "exp": de}

    for i, (wa, wb) in enumerate(adds):
        assert 0 <= wa <= 255 and 0 <= wb <= 255, f"Add {i} weights out of uint8: ({wa}, {wb})"

    return {"s_in": s_in, "convs": convs, "preacts": preacts, "adds": adds, "dense": dense}


def run_hw_oracle(x_in_i8: np.ndarray, params: dict) -> np.ndarray:
    convs, preacts, adds, dense = params["convs"], params["preacts"], params["adds"], params["dense"]
    wi, qi, ai = 0, 0, 0

    # Red 1
    x = hw_conv1d(x_in_i8, convs[wi]["W"], convs[wi]["bias"], convs[wi]["mult"], convs[wi]["exp"], 1, 0)
    wi += 1

    # Red 2
    skip = hw_maxpool(x, 2)
    h = hw_conv1d(x, convs[wi]["W"], convs[wi]["bias"], convs[wi]["mult"], convs[wi]["exp"], 1, 0)
    wi += 1
    h = hw_conv1d(h, convs[wi]["W"], convs[wi]["bias"], convs[wi]["mult"], convs[wi]["exp"], 2, -128)
    wi += 1
    wa, wb = adds[ai]; ai += 1
    x = hw_resadd(h, skip, wa, wb)

    # 8 Blue blocks
    for b in range(8):
        ds = 2 if b == 0 else 1
        skip = hw_maxpool(x, ds)
        pa = preacts[qi]; qi += 1
        h = np.empty_like(x)
        for c in range(2):
            h[:, :, c] = hw_requant(x[:, :, c].astype(np.int64) * 16, pa["bias"][c], pa["mult"][c], pa["exp"][c], 0)
        h = hw_conv1d(h, convs[wi]["W"], convs[wi]["bias"], convs[wi]["mult"], convs[wi]["exp"], 1, 0)
        wi += 1
        h = hw_conv1d(h, convs[wi]["W"], convs[wi]["bias"], convs[wi]["mult"], convs[wi]["exp"], 1, -128)
        wi += 1
        h = hw_avgpool(h, ds)
        wa, wb = adds[ai]; ai += 1
        x = hw_resadd(h, skip, wa, wb)

    # Head PreAct + Dense(1026 -> 3)
    pa = preacts[qi]; qi += 1
    h = np.empty_like(x)
    for c in range(2):
        h[:, :, c] = hw_requant(x[:, :, c].astype(np.int64) * 16, pa["bias"][c], pa["mult"][c], pa["exp"][c], 0)
    flat = h.reshape(len(x_in_i8), -1).astype(np.int64)
    logits = np.empty((len(x_in_i8), 3), dtype=np.int8)
    for c in range(3):
        acc = flat @ dense["W"][c].astype(np.int64)
        logits[:, c] = hw_requant(acc, dense["bias"][c], dense["mult"][c], dense["exp"][c], -128)
    return logits


def write_c_header(params: dict, raw_samples_i16: np.ndarray, sample_z_i8: np.ndarray,
                   sample_logits: np.ndarray, sample_y: np.ndarray, sample_pids: np.ndarray,
                   out_h: Path):
    lines = [
        "#ifndef XLR8ML_CNN1_REAL_MODEL_H_",
        "#define XLR8ML_CNN1_REAL_MODEL_H_",
        "",
        "#include <stdint.h>",
        "",
        "typedef struct {",
        "    int32_t bias[3];",
        "    int32_t mult[3];",
        "    int32_t exp[3];",
        "} real_qparam_t;",
        "",
        "// 19 kernels Conv1D reales de cnn1_cal_fp32 (layout Keras K, Cin, Cout; Red1=32B, resto=64B)",
    ]
    for i, c in enumerate(params["convs"]):
        flat = c["W"].reshape(-1).astype(np.int8)
        n_bytes = len(flat)
        padded = np.zeros(64, dtype=np.int8)
        padded[:n_bytes] = flat
        words = padded.view(np.uint32)
        wstr = ", ".join(f"UINT32_C(0x{int(w):08x})" for w in words)
        if i == 0:
            lines.append("static const uint32_t kRealConvW[19][16] = {")
        lines.append(f"    {{ {wstr} }}, // {i:2d}: {c['name']} ({n_bytes} B)")
    lines.append("};")
    lines.append("")

    # 29 bloques de cuantizacion en el orden exacto de ejecucion del firmware:
    # 0=red1, 1=red2_c1, 2=red2_c2,
    # por bloque b=0..7: pa, c1, c2
    # 27=head_pa, 28=dense
    qblocks = [params["convs"][0], params["convs"][1], params["convs"][2]]
    ci = 3
    for b in range(8):
        qblocks.append(params["preacts"][b])
        qblocks.append(params["convs"][ci]); ci += 1
        qblocks.append(params["convs"][ci]); ci += 1
    qblocks.append(params["preacts"][8])
    qblocks.append(params["dense"])
    assert len(qblocks) == 29

    lines.append("static const real_qparam_t kRealQParams[29] = {")
    for idx, qb in enumerate(qblocks):
        bs = list(qb["bias"]) + [0] * (3 - len(qb["bias"]))
        ms = list(qb["mult"]) + [0] * (3 - len(qb["mult"]))
        es = list(qb["exp"]) + [0] * (3 - len(qb["exp"]))
        lines.append(
            f"    {{ {{{bs[0]}, {bs[1]}, {bs[2]}}}, "
            f"{{INT32_C({ms[0]}), INT32_C({ms[1]}), INT32_C({ms[2]})}}, "
            f"{{{es[0]}, {es[1]}, {es[2]}}} }}, // {idx:2d}: {qb.get('name', 'dense')}"
        )
    lines.append("};")
    lines.append("")

    lines.append("// 9 pares (w_a, w_b) con denominador 128 para REG_VEC_ADD_CFG (0x118)")
    lines.append("static const uint16_t kRealAddCfg[9] = {")
    add_names = ["red2_add"] + [f"blue{b}_add" for b in range(8)]
    for (wa, wb), nm in zip(params["adds"], add_names):
        cfg = (wa & 0xFF) | ((wb & 0xFF) << 8)
        lines.append(f"    UINT16_C(0x{cfg:04x}), // {nm}: w_a={wa}, w_b={wb}")
    lines.append("};")
    lines.append("")

    # Pesos Dense(1026 -> 3) ya empaquetados para Xcfu dot4 (3 x 257 palabras uint32 = 3084 B)
    Wd = params["dense"]["W"]  # (3, 1026) int8
    lines.append("static const uint32_t kRealDenseWPacked[3][257] = {")
    for c in range(3):
        padded = np.zeros(257 * 4, dtype=np.int8)
        padded[:1026] = Wd[c]
        words = padded.view(np.uint32)
        lines.append(f"    {{ // clase {c} ({CLASS_NAMES[c]})")
        for j in range(0, len(words), 8):
            chunk = ", ".join(f"UINT32_C(0x{int(w):08x})" for w in words[j : j + 8])
            lines.append(f"        {chunk},")
        lines.append("    },")
    lines.append("};")
    lines.append("")

    # 3 muestras reales crudas Q12 (int16_t[2049]) de X_test
    n_s = int(raw_samples_i16.shape[0])
    lines.append(f"#define NUM_REAL_SAMPLES {n_s}U")
    lines.append(f"#define REAL_ECG_LEN 2049U")
    lines.append("static const char *const kRealSampleName[NUM_REAL_SAMPLES] = {")
    for i in range(n_s):
        lines.append(f'    "{CLASS_NAMES[int(sample_y[i])]}_pac{int(sample_pids[i])}",')
    lines.append("};")
    lines.append(f"static const uint8_t kRealSampleTrue[NUM_REAL_SAMPLES] = {{ {', '.join(str(int(y)) for y in sample_y)} }};")
    lines.append("static const int8_t kRealSampleRefLogits[NUM_REAL_SAMPLES][3] = {")
    for i in range(n_s):
        lg = sample_logits[i]
        lines.append(f"    {{ {int(lg[0])}, {int(lg[1])}, {int(lg[2])} }},")
    lines.append("};")
    lines.append("static const uint32_t kRealSampleRefZHash[NUM_REAL_SAMPLES] = {")
    for i in range(n_s):
        lines.append(f"    UINT32_C(0x{fnv1a_i8(sample_z_i8[i]):08x}),")
    lines.append("};")
    lines.append("static const uint32_t kRealSampleRefLHash[NUM_REAL_SAMPLES] = {")
    for i in range(n_s):
        lines.append(f"    UINT32_C(0x{fnv1a_i8(sample_logits[i]):08x}),")
    lines.append("};")
    lines.append("")
    lines.append("static const int16_t kRealSampleRawQ12[NUM_REAL_SAMPLES][REAL_ECG_LEN] = {")
    for i in range(n_s):
        arr = raw_samples_i16[i].reshape(-1)
        lines.append(f"    {{ // Muestra {i}: {CLASS_NAMES[int(sample_y[i])]} (pac.{int(sample_pids[i])})")
        for j in range(0, len(arr), 16):
            chunk = ", ".join(str(int(v)) for v in arr[j : j + 16])
            lines.append(f"        {chunk},")
        lines.append("    },")
    lines.append("};")
    lines.append("")
    lines.append("#endif  // XLR8ML_CNN1_REAL_MODEL_H_")
    out_h.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Escrito {out_h} ({out_h.stat().st_size:,} bytes)")


def main():
    model = tf.keras.models.load_model(KERAS_PATH)
    with h5py.File(DATA_PATH, "r") as f:
        X_all = f["data"][:].astype(np.float32)
        y_all = f["labels"][:].ravel().astype(np.int32)
        p_all = f["patient"][:].ravel().astype(np.int32)

    up = np.unique(p_all)
    ac = np.array([int(np.sum(y_all[p_all == pid] == 1)) for pid in up])
    bk = np.where(ac == 0, 0, np.where(ac < 50, 1, 2))
    p_tv, p_test, b_tv, _ = train_test_split(up, bk, test_size=0.20, random_state=SEED, stratify=bk)
    _, p_val, _, _ = train_test_split(p_tv, b_tv, test_size=0.20, random_state=SEED, stratify=b_tv)
    idx_val = np.where(np.isin(p_all, p_val))[0]
    idx_test = np.where(np.isin(p_all, p_test))[0]
    idx_q, _ = train_test_split(np.arange(len(idx_test)), train_size=5000, random_state=SEED, stratify=y_all[idx_test])

    X_val_cal = zclip_fp32(X_all[idx_val[:300]])
    X_te_raw = X_all[idx_test[idx_q]]
    X_te_fp = zclip_fp32(X_te_raw)
    y_te = y_all[idx_test[idx_q]]

    # Baseline FP32
    p_fp32 = np.argmax(model.predict(X_te_fp, batch_size=256, verbose=0), axis=1)

    # Calibrar dos configuraciones: 69a+59b fijo vs REG_VEC_ADD_CFG configurable
    p_fixed = calibrate_hw_params(model, X_val_cal, fixed_69_59=True)
    p_cfg = calibrate_hw_params(model, X_val_cal, fixed_69_59=False)

    q_in_fp = np.clip(np.round(X_te_fp / p_cfg["s_in"]), -127, 127).astype(np.int8)
    q_in_int = zscore_q12_to_int8_batch(X_te_raw)

    lg_fixed = run_hw_oracle(q_in_fp, p_fixed)
    lg_cfg_fp = run_hw_oracle(q_in_fp, p_cfg)
    lg_cfg_int = run_hw_oracle(q_in_int, p_cfg)

    rows = []
    for name, preds in [
        ("CNN1_cal_FP32", p_fp32),
        ("HW_fixed_69_59", np.argmax(lg_fixed, axis=1)),
        ("HW_cfg_ResAdd_fp32z", np.argmax(lg_cfg_fp, axis=1)),
        ("HW_cfg_ResAdd_Q12int", np.argmax(lg_cfg_int, axis=1)),
    ]:
        f1s = f1_score(y_te, preds, average=None, zero_division=0)
        row = {
            "variant": name,
            "acc": round(float(accuracy_score(y_te, preds)), 4),
            "f1_macro": round(float(f1s.mean()), 4),
            "f1_afib": round(float(f1s[1]), 4),
            "f1_2cls": round(float((f1s[0] + f1s[1]) / 2.0), 4),
            "f1_normal": round(float(f1s[0]), 4),
            "f1_noise": round(float(f1s[2]), 4),
            "agree_vs_fp32_pct": round(100.0 * float(np.mean(preds == p_fp32)), 2),
        }
        rows.append(row)
        print(f"  {name:22s} | Acc={row['acc']:.4f} | F1m={row['f1_macro']:.4f} | "
              f"AFib={row['f1_afib']:.4f} | 2c={row['f1_2cls']:.4f} | agree={row['agree_vs_fp32_pct']:5.2f}%")

    csv_path = RES_DIR / "hw_quant_ablation.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)

    # Extraer exactamente las 3 muestras reales de afib_cnn1_test_vectors.npz (global_idx)
    ref = np.load(REF_VEC_NPZ)
    gidxs = ref["global_idx"]
    raw_s_i16 = np.clip(np.round(X_all[gidxs] * 4096.0), -32768, 32767).astype(np.int16)
    z_s_i8 = np.array([zscore_q12_to_int8_single(raw_s_i16[i])[:, None] for i in range(len(gidxs))], dtype=np.int8)
    lg_s = run_hw_oracle(z_s_i8, p_cfg)
    y_s = y_all[gidxs]
    pids_s = p_all[gidxs]

    print("\n=== 3 muestras reales X_test en oraculo HW entero (z-score Q12 -> Conv1D -> +Vec -> Xcfu Dense) ===")
    for i in range(len(gidxs)):
        pred = int(np.argmax(lg_s[i]))
        print(f"  Muestra {i} ({CLASS_NAMES[int(y_s[i])]:6s} pac.{int(pids_s[i]):3d}): "
              f"logits={lg_s[i].tolist()} pred={pred} real={int(y_s[i])} zhash=0x{fnv1a_i8(z_s_i8[i]):08x}")

    write_c_header(p_cfg, raw_s_i16, z_s_i8, lg_s, y_s, pids_s, FW_DIR / "cnn1_real_model.h")

    # Grafica ablacion 69a+59b vs REG_VEC_ADD_CFG
    fig, ax = plt.subplots(figsize=(8.6, 4.4))
    labels = ["CNN1_cal\nFP32", "HW fijo\n(69a+59b)/128", "HW cfg ResAdd\n(z-score FP32)", "HW cfg ResAdd\n(z-score Q12 int)"]
    x = np.arange(len(labels))
    w = 0.25
    b1 = ax.bar(x - w, [r["f1_macro"] for r in rows], w, label="F1 macro (3c)", color="#1f77b4")
    b2 = ax.bar(x, [r["f1_afib"] for r in rows], w, label="F1 AFib", color="#d62728")
    b3 = ax.bar(x + w, [r["acc"] for r in rows], w, label="Accuracy", color="#2ca02c")
    for bars in (b1, b2, b3):
        for bar in bars:
            v = bar.get_height()
            ax.text(bar.get_x() + bar.get_width() / 2, v + 0.015, f"{v:.3f}", ha="center", va="bottom", fontsize=7.5)
    ax.set_xticks(x)
    ax.set_xticklabels(labels, fontsize=9)
    ax.set_ylim(0, 1.03)
    ax.set_ylabel("Métrica en X_test (5.000 tramas)")
    ax.set_title("Ablación de co-diseño en XLR8ML: Residual Add fijo vs REG_VEC_ADD_CFG (0x118)")
    ax.grid(axis="y", alpha=0.3)
    ax.legend(fontsize=8.5)
    fig.tight_layout()
    fig.savefig(RES_DIR / "real_hw_ablation.png", dpi=140)
    print(f"Guardados {csv_path} y {RES_DIR / 'real_hw_ablation.png'}")


if __name__ == "__main__":
    main()
