"""Exporta CNN4_cal real al contrato bit-exacto de XLR8ML NEORV32-SoC (AutoTile multicanal C=1..16)."""
from __future__ import annotations

import os
from pathlib import Path

os.environ["TF_CPP_MIN_LOG_LEVEL"] = "2"

import h5py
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
KERAS_PATH = REPO / "experiments" / "afib_training" / "artifacts" / "cnn4_cal_fp32.keras"
REF_VEC_NPZ = REPO / "experiments" / "afib_training" / "artifacts" / "afib_cnn4_test_vectors.npz"
SEED = 42
KERNEL = 16
PAD_LEFT = 7
CLASS_NAMES = ["Normal", "AFib", "Ruido"]

# Import exact HW primitives from afib_real_e2e
import sys
sys.path.insert(0, str(REPO / "experiments" / "afib_real_e2e"))
import export_real_cnn1_hw as c1


def hw_zero_pad_ch(x: np.ndarray, target_c: int) -> np.ndarray:
    """Zero-pad trailing channels (matches Keras ZeroPadding2D on channel-doubling blue blocks)."""
    if x.shape[2] == target_c:
        return x
    pad = target_c - x.shape[2]
    return np.pad(x, ((0, 0), (0, 0), (0, pad)), mode="constant")


def calibrate_cnn4(model, X_cal: np.ndarray):
    lyrs = {l.name: l for l in model.layers}
    probe_names = ["red1_relu", "red2_relu", "red2_conv2", "red2_add"]
    for b in range(13):
        probe_names += [f"blue{b}_relu1", f"blue{b}_relu2", f"blue{b}_conv2", f"blue{b}_add"]
    probe_names += ["head_relu"]
    pm = tf.keras.Model(model.input, [lyrs[n].output for n in probe_names])
    fouts = dict(zip(probe_names, pm.predict(X_cal, batch_size=64, verbose=0)))

    def pack_conv(conv_name, bn_name, s_x, s_y):
        if bn_name:
            Wf, bf = c1.fold_conv_bn(lyrs[conv_name], lyrs[bn_name])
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
            mm, ee = c1.quant_mult_exp((s_x * sw) / s_y)
            qm.append(mm)
            qe.append(ee)
        return {"name": conv_name, "W": Wq, "bias": qb, "mult": qm, "exp": qe}

    def pack_preact(bn_name, s_x, s_y):
        a, b = c1.bn_affine(lyrs[bn_name])
        qb, qm, qe = [], [], []
        for c in range(len(a)):
            qb.append(int(round(16.0 * b[c] / (a[c] * s_x))))
            mm, ee = c1.quant_mult_exp((a[c] * s_x) / (16.0 * s_y))
            qm.append(mm)
            qe.append(ee)
        return {"name": bn_name, "bias": qb, "mult": qm, "exp": qe}

    s_in = 6.0 / 127.0
    convs, preacts, adds = [], [], []

    # Red 1
    s_r1 = c1.get_scale(fouts["red1_relu"])
    convs.append(pack_conv("red1_conv", "red1_bn", s_in, s_r1))
    s_cur = s_r1

    # Red 2
    s_r2_1 = c1.get_scale(fouts["red2_relu"])
    convs.append(pack_conv("red2_conv1", "red2_bn", s_cur, s_r2_1))
    s_r2_2 = c1.get_scale(fouts["red2_conv2"])
    s_r2_o = c1.get_scale(fouts["red2_add"])
    convs.append(pack_conv("red2_conv2", None, s_r2_1, s_r2_2))
    wa, wb = int(round(128.0 * s_r2_2 / s_r2_o)), int(round(128.0 * s_cur / s_r2_o))
    adds.append((min(255, max(0, wa)), min(255, max(0, wb))))
    s_cur = s_r2_o

    # 13 Blue blocks (doubling at b=4: 2->4, b=8: 4->8, b=12: 8->16)
    for b in range(13):
        s_pa = c1.get_scale(fouts[f"blue{b}_relu1"])
        preacts.append(pack_preact(f"blue{b}_bn1", s_cur, s_pa))
        s_c1 = c1.get_scale(fouts[f"blue{b}_relu2"])
        convs.append(pack_conv(f"blue{b}_conv1", f"blue{b}_bn2", s_pa, s_c1))
        s_c2 = c1.get_scale(fouts[f"blue{b}_conv2"])
        s_o = c1.get_scale(fouts[f"blue{b}_add"])
        convs.append(pack_conv(f"blue{b}_conv2", None, s_c1, s_c2))
        wa, wb = int(round(128.0 * s_c2 / s_o)), int(round(128.0 * s_cur / s_o))
        adds.append((min(255, max(0, wa)), min(255, max(0, wb))))
        s_cur = s_o

    # Head
    s_hd = c1.get_scale(fouts["head_relu"])
    preacts.append(pack_preact("head_bn", s_cur, s_hd))

    Wd, bd = lyrs["probs"].get_weights()  # (1040, 3)
    s_logit = 12.0 / 127.0
    Wd_q = np.zeros((3, 1040), dtype=np.int8)
    db, dm, de = [], [], []
    for c in range(3):
        sw = max(float(np.max(np.abs(Wd[:, c]))) / 127.0, 1e-8)
        Wd_q[c] = np.clip(np.round(Wd[:, c] / sw), -127, 127).astype(np.int8)
        db.append(int(round(bd[c] / (s_hd * sw))))
        mm, ee = c1.quant_mult_exp((s_hd * sw) / s_logit)
        dm.append(mm)
        de.append(ee)
    dense = {"W": Wd_q, "bias": db, "mult": dm, "exp": de}
    return {"s_in": s_in, "convs": convs, "preacts": preacts, "adds": adds, "dense": dense}


def run_cnn4_oracle(x_in_i8: np.ndarray, params: dict, return_trace: bool = False):
    convs, preacts, adds, dense = params["convs"], params["preacts"], params["adds"], params["dense"]
    wi, qi, ai = 0, 0, 0
    trace = {}

    x = c1.hw_conv1d(x_in_i8, convs[wi]["W"], convs[wi]["bias"], convs[wi]["mult"], convs[wi]["exp"], 1, 0)
    wi += 1
    if return_trace: trace["red1"] = c1.fnv1a_i8(x[0])

    skip = c1.hw_maxpool(x, 2)
    h = c1.hw_conv1d(x, convs[wi]["W"], convs[wi]["bias"], convs[wi]["mult"], convs[wi]["exp"], 1, 0)
    wi += 1
    h = c1.hw_conv1d(h, convs[wi]["W"], convs[wi]["bias"], convs[wi]["mult"], convs[wi]["exp"], 2, -128)
    wi += 1
    wa, wb = adds[ai]; ai += 1
    x = c1.hw_resadd(h, skip, wa, wb)
    if return_trace: trace["red2"] = c1.fnv1a_i8(x[0])

    for b in range(13):
        ds = 2 if (b % 4 == 0) else 1
        cin = x.shape[2]
        cout = convs[wi]["W"].shape[2]
        skip = c1.hw_maxpool(x, ds)
        if cout > cin:
            skip = hw_zero_pad_ch(skip, cout)
        pa = preacts[qi]; qi += 1
        h = np.empty_like(x)
        for c in range(cin):
            h[:, :, c] = c1.hw_requant(x[:, :, c].astype(np.int64) * 16, pa["bias"][c], pa["mult"][c], pa["exp"][c], 0)
        h = c1.hw_conv1d(h, convs[wi]["W"], convs[wi]["bias"], convs[wi]["mult"], convs[wi]["exp"], 1, 0)
        wi += 1
        h = c1.hw_conv1d(h, convs[wi]["W"], convs[wi]["bias"], convs[wi]["mult"], convs[wi]["exp"], 1, -128)
        wi += 1
        h = c1.hw_avgpool(h, ds)
        wa, wb = adds[ai]; ai += 1
        x = c1.hw_resadd(h, skip, wa, wb)
        if return_trace: trace[f"blue{b}"] = c1.fnv1a_i8(x[0])

    pa = preacts[qi]; qi += 1
    h = np.empty_like(x)
    for c in range(x.shape[2]):
        h[:, :, c] = c1.hw_requant(x[:, :, c].astype(np.int64) * 16, pa["bias"][c], pa["mult"][c], pa["exp"][c], 0)
    flat = h.reshape(len(x_in_i8), -1).astype(np.int64)
    logits = np.empty((len(x_in_i8), 3), dtype=np.int8)
    for c in range(3):
        acc = flat @ dense["W"][c].astype(np.int64)
        logits[:, c] = c1.hw_requant(acc, dense["bias"][c], dense["mult"][c], dense["exp"][c], -128)
    if return_trace:
        return logits, trace
    return logits


def fmt_words(arr_i8: np.ndarray) -> str:
    b = arr_i8.reshape(-1).astype(np.int8).tobytes()
    while len(b) % 4 != 0:
        b += b"\x00"
    words = np.frombuffer(b, dtype=np.uint32)
    return ", ".join(f"UINT32_C(0x{int(w):08x})" for w in words)


def write_header(params: dict, sample_z_i8: np.ndarray, sample_logits: np.ndarray,
                 sample_y: np.ndarray, sample_names: list[str], out_h: Path):
    # Pack ALL 29 conv weights sequentially in uint32_t kCnn4W[] with offsets
    # Store 1 single ECG sample (2049 int8 -> 513 words) + all 29 convs (20289? wait 17168 B) + Dense(1040->3) (3120 B)
    all_w_bytes = bytearray()
    conv_w_off = []
    conv_meta = []
    for cv in params["convs"]:
        K, Cin, Cout = cv["W"].shape
        raw = cv["W"].reshape(-1).astype(np.int8).tobytes()
        while len(raw) % 4 != 0:
            raw += b"\x00"
        conv_w_off.append(len(all_w_bytes) // 4)
        conv_meta.append((Cin, Cout, len(raw) // 4))
        all_w_bytes.extend(raw)

    w_words = np.frombuffer(bytes(all_w_bytes), dtype=np.uint32)
    # Pack qparams (bias/mult/exp) flat across all 29 convs + 14 preacts + 1 dense
    qp_list = []
    conv_q_off = []
    for cv in params["convs"]:
        conv_q_off.append(len(qp_list))
        for b, m, e in zip(cv["bias"], cv["mult"], cv["exp"]):
            qp_list.append((int(b), int(m), int(e)))
    pa_q_off = []
    for pa in params["preacts"]:
        pa_q_off.append(len(qp_list))
        for b, m, e in zip(pa["bias"], pa["mult"], pa["exp"]):
            qp_list.append((int(b), int(m), int(e)))
    dense_q_off = len(qp_list)
    for b, m, e in zip(params["dense"]["bias"], params["dense"]["mult"], params["dense"]["exp"]):
        qp_list.append((int(b), int(m), int(e)))

    lines = [
        "#ifndef XLR8ML_CNN4_REAL_MODEL_H_",
        "#define XLR8ML_CNN4_REAL_MODEL_H_",
        "#include <stdint.h>",
        f"#define CNN4_N_SAMPLES {len(sample_z_i8)}U",
        "#define CNN4_ECG_LEN 2049U",
        "#define CNN4_N_CONVS 29U",
        "#define CNN4_N_ADDS 14U",
        "#define CNN4_N_PA 14U",
        f"#define CNN4_W_TOTAL_WORDS {len(w_words)}U",
        f"#define CNN4_QP_TOTAL {len(qp_list)}U",
        f"#define CNN4_DENSE_Q_OFF {dense_q_off}U",
        "",
        "typedef struct { uint16_t w_off; uint16_t w_words; uint16_t q_off; uint8_t cin; uint8_t cout; } cnn4_conv_meta_t;",
        "typedef struct { int32_t b; int32_t m; int8_t e; } cnn4_qp_t;",
        "",
        f"static const uint32_t kCnn4ConvW[CNN4_W_TOTAL_WORDS] = {{",
    ]
    for i in range(0, len(w_words), 8):
        chunk = ", ".join(f"UINT32_C(0x{int(w):08x})" for w in w_words[i:i+8])
        lines.append(f"    {chunk},")
    lines.append("};")
    lines.append("static const cnn4_conv_meta_t kCnn4ConvMeta[CNN4_N_CONVS] = {")
    for i, ((cin, cout, ww), woff, qoff) in enumerate(zip(conv_meta, conv_w_off, conv_q_off)):
        lines.append(f"    {{ {woff}U, {ww}U, {qoff}U, {cin}U, {cout}U }}, // {i}: {params['convs'][i]['name']}")
    lines.append("};")
    lines.append("static const uint16_t kCnn4PaQOff[CNN4_N_PA] = { " + ", ".join(f"{o}U" for o in pa_q_off) + " };")
    lines.append("static const uint16_t kCnn4AddCfg[CNN4_N_ADDS] = { " + ", ".join(f"UINT16_C(0x{(wb<<8)|wa:04x})" for wa, wb in params["adds"]) + " };")
    lines.append("static const cnn4_qp_t kCnn4QP[CNN4_QP_TOTAL] = {")
    for i in range(0, len(qp_list), 4):
        chunk = ", ".join(f"{{{b},INT32_C({m}),{e}}}" for b, m, e in qp_list[i:i+4])
        lines.append(f"    {chunk},")
    lines.append("};")
    lines.append("static const uint32_t kCnn4DenseWPacked[3][260] = {")
    for c in range(3):
        lines.append(f"    {{ {fmt_words(params['dense']['W'][c])} }},")
    lines.append("};")
    lines.append("static const char *const kCnn4SampleName[CNN4_N_SAMPLES] = { " + ", ".join(f'"{n}"' for n in sample_names) + " };")
    lines.append("static const int8_t kCnn4SampleTrue[CNN4_N_SAMPLES] = { " + ", ".join(str(int(y)) for y in sample_y) + " };")
    lines.append("static const int8_t kCnn4RefLogits[CNN4_N_SAMPLES][3] = {")
    for lg in sample_logits:
        lines.append(f"    {{ {int(lg[0])}, {int(lg[1])}, {int(lg[2])} }},")
    lines.append("};")
    lines.append("static const uint32_t kCnn4SampleZ[CNN4_N_SAMPLES][513] = {")
    for s in range(len(sample_z_i8)):
        lines.append(f"    {{ {fmt_words(sample_z_i8[s])} }},")
    lines.append("};")
    lines.append("#endif")
    out_h.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Wrote {out_h}: w_bytes={len(all_w_bytes)}, qp={len(qp_list)}, dense_bytes={3*1040}")


def main():
    model = tf.keras.models.load_model(KERAS_PATH, compile=False)
    if DATA_PATH.exists():
        with h5py.File(DATA_PATH, "r") as hf:
            X_all = hf["data"][:].astype(np.float32)
            y_all = hf["labels"][:].ravel().astype(np.int32)
            p_all = hf["patient"][:].ravel().astype(np.int32)
        up = np.unique(p_all)
        ac = np.array([int(np.sum(y_all[p_all == pid] == 1)) for pid in up])
        bk = np.where(ac == 0, 0, np.where(ac < 50, 1, 2))
        p_tv, p_test, b_tv, _ = train_test_split(up, bk, test_size=0.20, random_state=SEED, stratify=bk)
        _, p_val, _, _ = train_test_split(p_tv, b_tv, test_size=0.20, random_state=SEED, stratify=b_tv)
        idx_val = np.where(np.isin(p_all, p_val))[0]
        idx_test = np.where(np.isin(p_all, p_test))[0]
        idx_q, _ = train_test_split(np.arange(len(idx_test)), train_size=2000, random_state=SEED, stratify=y_all[idx_test])
        X_cal = c1.zclip_fp32(X_all[idx_val[:300]])
        X_te_raw = X_all[idx_test[idx_q]]
        X_te_z = c1.zclip_fp32(X_te_raw)
        y_te_s = y_all[idx_test[idx_q]]
        p_te_s = p_all[idx_test[idx_q]]
        X_te_i8 = c1.zscore_q12_to_int8_batch(X_te_raw)
        params = calibrate_cnn4(model, X_cal)
        logits_fp = model.predict(X_te_z, batch_size=64, verbose=0)
        pred_fp = np.argmax(logits_fp, axis=1)
        logits_hw = run_cnn4_oracle(X_te_i8, params)
        pred_hw = np.argmax(logits_hw, axis=1)
        print(f"CNN4 FP32 (N=2000): acc={accuracy_score(y_te_s, pred_fp):.4f}, f1_mac={f1_score(y_te_s, pred_fp, average='macro'):.4f}")
        print(f"CNN4 HW INT8 (N=2000): acc={accuracy_score(y_te_s, pred_hw):.4f}, f1_mac={f1_score(y_te_s, pred_hw, average='macro'):.4f}, agree={np.mean(pred_fp==pred_hw):.4f}")
        chosen = []
        for cls in range(3):
            idxs = np.where((y_te_s == cls) & (pred_hw == cls))[0]
            assert len(idxs) > 0, f"No correct sample for class {cls}"
            chosen.append(int(idxs[0]))
        names = [f"{CLASS_NAMES[int(y_te_s[i])]}_pac{int(p_te_s[i])}" for i in chosen]
        sz = X_te_i8[chosen]
        sl, trace = run_cnn4_oracle(sz[:1], params, return_trace=True)
        sl_all = logits_hw[chosen]
        sy = y_te_s[chosen]
        print("Chosen samples:", list(zip(names, sy.tolist(), sl_all.tolist())))
        print("Sample 0 trace:", {k: hex(v) for k, v in trace.items()})
        write_header(params, sz, sl_all, sy, names, FW_DIR / "cnn4_real_model.h")
    else:
        raise FileNotFoundError(f"Dataset not found at {DATA_PATH}")


if __name__ == "__main__":
    main()
