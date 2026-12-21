"""Entrena, cuantiza (TFLite INT8 y HW bit-exacto zero_point=0) y exporta HAR-1D-CNN sobre UCI-HAR real."""
from __future__ import annotations

import csv
import os
import tempfile
import urllib.request
import zipfile
from pathlib import Path

os.environ["TF_CPP_MIN_LOG_LEVEL"] = "2"

import matplotlib.pyplot as plt
import numpy as np
import tensorflow as tf
from sklearn.metrics import accuracy_score, confusion_matrix, f1_score

HERE = Path(__file__).resolve().parent
ART = HERE / "artifacts"
FW = HERE / "firmware"
RES = HERE / "results"
for d in (ART, FW, RES):
    d.mkdir(parents=True, exist_ok=True)

SEED = 42
np.random.seed(SEED)
tf.random.set_seed(SEED)

CLASS_NAMES = ["Caminar", "Subir_esc", "Bajar_esc", "Sentado", "De_pie", "Acostado"]
SIGNALS = [
    "total_acc_x",
    "total_acc_y",
    "total_acc_z",
    "body_gyro_x",
    "body_gyro_y",
    "body_gyro_z",
]
URLS = [
    "https://archive.ics.uci.edu/ml/machine-learning-databases/00240/UCI%20HAR%20Dataset.zip",
    "https://archive.ics.uci.edu/static/public/240/human+activity+recognition+using+smartphones.zip",
]
ARITH_OPS = {
    "CONV_2D", "ADD", "MAX_POOL_2D", "AVERAGE_POOL_2D", "MUL", "FULLY_CONNECTED", "SOFTMAX", "PAD"
}


def download_and_extract_uci_har() -> Path:
    base = Path(tempfile.gettempdir()) / "uci_har_dataset"
    ds_dir = base / "UCI HAR Dataset"
    if (ds_dir / "train" / "y_train.txt").exists() and (ds_dir / "test" / "y_test.txt").exists():
        print(f"Usando UCI-HAR ya extraido en {ds_dir}")
        return ds_dir

    base.mkdir(parents=True, exist_ok=True)
    zip_path = base / "uci_har.zip"
    if not zip_path.exists() or zip_path.stat().st_size < 1_000_000:
        last_err = None
        for url in URLS:
            try:
                print(f"Descargando UCI-HAR desde {url} ...")
                req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
                with urllib.request.urlopen(req, timeout=60) as resp:
                    data = resp.read()
                zip_path.write_bytes(data)
                print(f"Descargado {len(data):,} B en {zip_path}")
                last_err = None
                break
            except Exception as e:
                last_err = e
                print(f"Fallo descarga {url}: {e}")
        if last_err is not None:
            raise RuntimeError(f"No se pudo descargar UCI-HAR: {last_err}")

    with zipfile.ZipFile(zip_path, "r") as zf:
        # Handle potential nested zip in static/public endpoint
        names = zf.namelist()
        if any(n.endswith("UCI HAR Dataset.zip") for n in names):
            inner = [n for n in names if n.endswith("UCI HAR Dataset.zip")][0]
            inner_path = base / "inner_uci_har.zip"
            inner_path.write_bytes(zf.read(inner))
            with zipfile.ZipFile(inner_path, "r") as zf2:
                zf2.extractall(base)
        else:
            zf.extractall(base)
    if not (ds_dir / "train" / "y_train.txt").exists():
        raise RuntimeError(f"Estructura inesperada en {base}")
    return ds_dir


def load_split(ds_dir: Path, split: str) -> tuple[np.ndarray, np.ndarray]:
    sig_dir = ds_dir / split / "Inertial Signals"
    chans = []
    for s in SIGNALS:
        arr = np.loadtxt(sig_dir / f"{s}_{split}.txt", dtype=np.float32)
        chans.append(arr)
    # 6 physical IMU channels + 2 zero-pad channels -> C_in = 8 (power-of-2 RTL contract)
    zeros = np.zeros_like(chans[0])
    chans.extend([zeros, zeros])
    X = np.stack(chans, axis=-1)  # (N, 128, 8)
    y = np.loadtxt(ds_dir / split / f"y_{split}.txt", dtype=np.int32) - 1
    return X, y


def quant_mult_exp(real_mult: float) -> tuple[int, int]:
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
    c = raw.astype(np.int64) + np.int64(bias)
    if exp > 0:
        c = c << exp
        rshift = 0
    else:
        rshift = -exp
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


def hw_requant_vec(raw: np.ndarray, bias: np.ndarray, mult: np.ndarray, exp: np.ndarray, clamp_min: int) -> np.ndarray:
    out = np.empty_like(raw, dtype=np.int8)
    for c in range(raw.shape[-1]):
        out[..., c] = hw_requant(raw[..., c], int(bias[c]), int(mult[c]), int(exp[c]), clamp_min)
    return out


def conv1d_same_i32(x: np.ndarray, w: np.ndarray) -> np.ndarray:
    """Bit-exact Conv1D padding='same' con pad_left = (K-1)//2 (K=7->3, K=5->2)."""
    N, L, Cin = x.shape
    K, _, Cout = w.shape
    pad_l = (K - 1) // 2
    pad_r = (K - 1) - pad_l
    xp = np.pad(x.astype(np.int32), ((0, 0), (pad_l, pad_r), (0, 0)), mode="constant")
    w32 = w.astype(np.int32)
    out = np.zeros((N, L, Cout), dtype=np.int32)
    for k in range(K):
        out += xp[:, k : k + L, :] @ w32[k]
    return out


def maxpool2_i8(x: np.ndarray) -> np.ndarray:
    N, L, C = x.shape
    pairs = L // 2
    return np.maximum(x[:, 0 : 2 * pairs : 2, :], x[:, 1 : 2 * pairs : 2, :])


def fold_conv_bn(conv_layer, bn_layer) -> tuple[np.ndarray, np.ndarray]:
    W = conv_layer.get_weights()[0]  # (K, Cin, Cout)
    gamma, beta, mean, var = bn_layer.get_weights()
    scale = gamma / np.sqrt(var + bn_layer.epsilon)
    W_f = W * scale[None, None, :]
    b_f = beta - mean * scale
    return W_f.astype(np.float32), b_f.astype(np.float32)


def build_model() -> tf.keras.Model:
    inp = tf.keras.Input(shape=(128, 8), name="imu_in")
    x = tf.keras.layers.Conv1D(16, 7, padding="same", use_bias=False, name="conv1")(inp)
    x = tf.keras.layers.BatchNormalization(name="bn1")(x)
    x = tf.keras.layers.ReLU(name="relu1")(x)
    x = tf.keras.layers.MaxPool1D(2, name="pool1")(x)

    x = tf.keras.layers.Conv1D(16, 5, padding="same", use_bias=False, name="conv2")(x)
    x = tf.keras.layers.BatchNormalization(name="bn2")(x)
    x = tf.keras.layers.ReLU(name="relu2")(x)
    x = tf.keras.layers.MaxPool1D(2, name="pool2")(x)

    x = tf.keras.layers.Conv1D(16, 5, padding="same", use_bias=False, name="conv3")(x)
    x = tf.keras.layers.BatchNormalization(name="bn3")(x)
    x = tf.keras.layers.ReLU(name="relu3")(x)
    x = tf.keras.layers.MaxPool1D(2, name="pool3")(x)

    x = tf.keras.layers.Flatten(name="flat")(x)  # 16 * 16 = 256
    x = tf.keras.layers.Dense(32, activation="relu", name="fc1")(x)
    out = tf.keras.layers.Dense(6, activation=None, name="fc2")(x)
    return tf.keras.Model(inp, out, name="HAR_1D_CNN")


def profile_tflite_static(tflite_path: Path) -> list[dict]:
    interp = tf.lite.Interpreter(
        model_path=str(tflite_path),
        experimental_op_resolver_type=tf.lite.experimental.OpResolverType.BUILTIN_WITHOUT_DEFAULT_DELEGATES,
    )
    interp.allocate_tensors()
    tensors = {t["index"]: t for t in interp.get_tensor_details()}
    agg: dict[str, dict[str, int]] = {}
    for op in interp._get_ops_details():
        name = op["op_name"]
        ins = [tensors[i] for i in op["inputs"] if i >= 0]
        outs = [tensors[i] for i in op["outputs"] if i >= 0]
        in_b = sum(int(np.prod(t["shape"])) * np.dtype(t["dtype"]).itemsize for t in ins)
        out_b = sum(int(np.prod(t["shape"])) * np.dtype(t["dtype"]).itemsize for t in outs)
        macs = 0
        if name == "CONV_2D" and len(ins) >= 2 and len(outs) >= 1:
            oh, ow, oc = outs[0]["shape"][1], outs[0]["shape"][2], outs[0]["shape"][3]
            kh, kw, ic = ins[1]["shape"][1], ins[1]["shape"][2], ins[1]["shape"][3]
            macs = int(oh * ow * oc * kh * kw * ic)
        elif name == "FULLY_CONNECTED" and len(ins) >= 2 and len(outs) >= 1:
            oc, ic = ins[1]["shape"][0], ins[1]["shape"][1]
            macs = int(oc * ic)
        d = agg.setdefault(name, {"nodes": 0, "macs": 0, "bytes": 0})
        d["nodes"] += 1
        d["macs"] += macs
        d["bytes"] += in_b + out_b
    tot_mac = max(sum(v["macs"] for v in agg.values()), 1)
    tot_ab = max(sum(v["bytes"] for k, v in agg.items() if k in ARITH_OPS), 1)
    rows = []
    for name, d in sorted(agg.items(), key=lambda kv: (0 if kv[0] in ARITH_OPS else 1, -kv[1]["macs"])):
        is_a = name in ARITH_OPS
        rows.append({
            "op_name": name, "category": "arithmetic" if is_a else "shape_view",
            "nodes": d["nodes"], "macs": d["macs"],
            "mac_pct": round(100.0 * d["macs"] / tot_mac, 2),
            "total_bytes": d["bytes"],
            "arith_byte_pct": round(100.0 * d["bytes"] / tot_ab, 2) if is_a else 0.0,
            "oi_op_per_byte": round(2.0 * d["macs"] / d["bytes"], 2) if d["bytes"] > 0 else 0.0,
        })
    return rows


def fmt_i8_array(arr: np.ndarray, per_line: int = 16) -> str:
    flat = [int(v) for v in arr.reshape(-1)]
    lines = []
    for i in range(0, len(flat), per_line):
        lines.append("    " + ", ".join(str(v) for v in flat[i : i + per_line]))
    return ",\n".join(lines)


def fmt_i32_array(arr: np.ndarray, per_line: int = 8) -> str:
    flat = [int(v) for v in arr.reshape(-1)]
    lines = []
    for i in range(0, len(flat), per_line):
        lines.append("    " + ", ".join(str(v) for v in flat[i : i + per_line]))
    return ",\n".join(lines)


def pack_dense_w_for_dot4(w_i8: np.ndarray) -> np.ndarray:
    """w_i8 shape (out_ch, in_ch) -> uint32 (out_ch, in_ch // 4) little-endian."""
    oc, ic = w_i8.shape
    assert ic % 4 == 0
    u = w_i8.view(np.uint8).astype(np.uint32).reshape(oc, ic // 4, 4)
    return u[:, :, 0] | (u[:, :, 1] << 8) | (u[:, :, 2] << 16) | (u[:, :, 3] << 24)


def main():
    ds_dir = download_and_extract_uci_har()
    X_tr_raw, y_tr = load_split(ds_dir, "train")
    X_te_raw, y_te = load_split(ds_dir, "test")

    # Standardize ONLY the 6 physical channels using X_train statistics; keep ch 6..7 == 0
    mu = X_tr_raw[:, :, :6].mean(axis=(0, 1), keepdims=True)
    sd = X_tr_raw[:, :, :6].std(axis=(0, 1), keepdims=True) + 1e-6
    X_tr = np.zeros_like(X_tr_raw, dtype=np.float32)
    X_te = np.zeros_like(X_te_raw, dtype=np.float32)
    X_tr[:, :, :6] = np.clip((X_tr_raw[:, :, :6] - mu) / sd, -6.0, 6.0)
    X_te[:, :, :6] = np.clip((X_te_raw[:, :, :6] - mu) / sd, -6.0, 6.0)
    print(f"UCI-HAR cargado: train={X_tr.shape}, test={X_te.shape} (6 ejes IMU + 2 ceros -> C_in=8)")

    # Stratified small validation split from train (for EarlyStopping)
    rng = np.random.default_rng(SEED)
    idx = rng.permutation(len(X_tr))
    n_val = int(0.15 * len(X_tr))
    val_idx, tr_idx = idx[:n_val], idx[n_val:]

    model = build_model()
    print(f"HAR-1D-CNN parametros totales: {model.count_params():,d}")
    model.compile(
        optimizer=tf.keras.optimizers.Adam(1e-3),
        loss=tf.keras.losses.SparseCategoricalCrossentropy(from_logits=True),
        metrics=["accuracy"],
    )
    cbs = [
        tf.keras.callbacks.ReduceLROnPlateau(monitor="val_loss", factor=0.5, patience=4, min_lr=1e-5, verbose=1),
        tf.keras.callbacks.EarlyStopping(monitor="val_loss", patience=8, restore_best_weights=True, verbose=1),
    ]
    hist = model.fit(
        X_tr[tr_idx], y_tr[tr_idx],
        validation_data=(X_tr[val_idx], y_tr[val_idx]),
        epochs=40, batch_size=64, callbacks=cbs, verbose=2,
    )
    model_path = ART / "har_1d_fp32.keras"
    model.save(model_path)

    logits_fp32 = model.predict(X_te, verbose=0)
    pred_fp32 = logits_fp32.argmax(axis=1)
    acc_fp32 = accuracy_score(y_te, pred_fp32)
    f1_fp32 = f1_score(y_te, pred_fp32, average="macro")
    print(f"FP32 Test: Acc={acc_fp32:.4f} | F1_macro={f1_fp32:.4f}")

    # === 1. Cuantizacion TFLite INT8 completa (para CFU Playground / VexRiscv TFLM) ===
    def rep_ds():
        for i in range(0, min(500, len(X_tr)), 1):
            yield [X_tr[i : i + 1]]

    conv = tf.lite.TFLiteConverter.from_keras_model(model)
    conv.optimizations = [tf.lite.Optimize.DEFAULT]
    conv.representative_dataset = rep_ds
    conv.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS_INT8]
    conv.inference_input_type = tf.int8
    conv.inference_output_type = tf.int8
    tflite_bytes = conv.convert()
    tflite_path = ART / "har_1d_int8.tflite"
    tflite_path.write_bytes(tflite_bytes)
    print(f"TFLite INT8 guardado: {tflite_path} ({len(tflite_bytes):,} B = {len(tflite_bytes)/1024:.2f} KiB)")

    interp = tf.lite.Interpreter(
        model_path=str(tflite_path),
        experimental_op_resolver_type=tf.lite.experimental.OpResolverType.BUILTIN_WITHOUT_DEFAULT_DELEGATES,
    )
    interp.allocate_tensors()
    in_det = interp.get_input_details()[0]
    out_det = interp.get_output_details()[0]
    in_scale, in_zp = in_det["quantization"]
    pred_tfl = np.empty(len(X_te), dtype=np.int32)
    logits_tfl = np.empty((len(X_te), 6), dtype=np.int8)
    for i in range(len(X_te)):
        q_in = np.clip(np.round(X_te[i : i + 1] / in_scale + in_zp), -128, 127).astype(np.int8)
        interp.set_tensor(in_det["index"], q_in)
        interp.invoke()
        o = interp.get_tensor(out_det["index"])[0]
        logits_tfl[i] = o
        pred_tfl[i] = int(o.argmax())
    acc_tfl = accuracy_score(y_te, pred_tfl)
    f1_tfl = f1_score(y_te, pred_tfl, average="macro")
    agree_tfl = float(np.mean(pred_tfl == pred_fp32))
    print(f"TFLite INT8 Test: Acc={acc_tfl:.4f} | F1_macro={f1_tfl:.4f} | agree_fp32={100*agree_tfl:.2f}%")

    # Perfil estatico TFLite sin XNNPACK
    op_rows = profile_tflite_static(tflite_path)
    op_csv = RES / "har_tflite_static_ops.csv"
    with op_csv.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(op_rows[0].keys()))
        w.writeheader()
        w.writerows(op_rows)
    print("\nPerfil estatico TFLite HAR-1D-CNN (sin XNNPACK):")
    for r in op_rows:
        print(f"  {r['op_name']:16s} | nodes={r['nodes']:2d} | MAC={r['macs']:7,d} ({r['mac_pct']:5.2f}%) | arith_B%={r['arith_byte_pct']:5.2f}% | OI={r['oi_op_per_byte']:.2f}")

    # === 2. Cuantizacion HW bit-exacta XLR8ML (zero_point=0, BN doblado, requant exacto) ===
    calib_sub = X_tr[:1000]
    probe = tf.keras.Model(
        model.input,
        [model.get_layer("relu1").output, model.get_layer("relu2").output,
         model.get_layer("relu3").output, model.get_layer("fc1").output,
         model.get_layer("fc2").output],
    )
    a1_c, a2_c, a3_c, a4_c, a5_c = probe.predict(calib_sub, verbose=0)

    s_in = 6.0 / 127.0
    s_a1 = float(np.percentile(a1_c, 99.95)) / 127.0
    s_a2 = float(np.percentile(a2_c, 99.95)) / 127.0
    s_a3 = float(np.percentile(a3_c, 99.95)) / 127.0
    s_fc1 = float(np.percentile(a4_c, 99.95)) / 127.0
    s_out = float(np.max(np.abs(a5_c))) / 127.0

    def q_conv_layer(conv_name, bn_name, s_x, s_y):
        Wf, bf = fold_conv_bn(model.get_layer(conv_name), model.get_layer(bn_name))
        # Per-output-channel symmetric weight quantization
        K, Cin, Cout = Wf.shape
        Wq = np.zeros_like(Wf, dtype=np.int8)
        qb = np.zeros(Cout, dtype=np.int32)
        qm = np.zeros(Cout, dtype=np.int32)
        qe = np.zeros(Cout, dtype=np.int32)
        for oc in range(Cout):
            wmax = float(np.max(np.abs(Wf[:, :, oc])))
            sw = wmax / 127.0 if wmax > 0 else 1.0
            Wq[:, :, oc] = np.clip(np.round(Wf[:, :, oc] / sw), -127, 127).astype(np.int8)
            acc_s = s_x * sw
            qb[oc] = int(round(bf[oc] / acc_s))
            m, e = quant_mult_exp(acc_s / s_y)
            qm[oc], qe[oc] = m, e
        return Wq, qb, qm, qe

    def q_dense_layer(name, s_x, s_y):
        W, b = model.get_layer(name).get_weights()  # (in, out), (out,)
        Wt = W.T.astype(np.float32)  # (out, in)
        Cout, Cin = Wt.shape
        Wq = np.zeros_like(Wt, dtype=np.int8)
        qb = np.zeros(Cout, dtype=np.int32)
        qm = np.zeros(Cout, dtype=np.int32)
        qe = np.zeros(Cout, dtype=np.int32)
        for oc in range(Cout):
            wmax = float(np.max(np.abs(Wt[oc])))
            sw = wmax / 127.0 if wmax > 0 else 1.0
            Wq[oc] = np.clip(np.round(Wt[oc] / sw), -127, 127).astype(np.int8)
            acc_s = s_x * sw
            qb[oc] = int(round(b[oc] / acc_s))
            m, e = quant_mult_exp(acc_s / s_y)
            qm[oc], qe[oc] = m, e
        return Wq, qb, qm, qe

    W1, b1, m1, e1 = q_conv_layer("conv1", "bn1", s_in, s_a1)
    W2, b2, m2, e2 = q_conv_layer("conv2", "bn2", s_a1, s_a2)
    W3, b3, m3, e3 = q_conv_layer("conv3", "bn3", s_a2, s_a3)
    Wf1, bf1, mf1, ef1 = q_dense_layer("fc1", s_a3, s_fc1)
    Wf2, bf2, mf2, ef2 = q_dense_layer("fc2", s_fc1, s_out)

    # Run full test set with bit-exact HW integer math
    X_te_i8 = np.zeros_like(X_te, dtype=np.int8)
    X_te_i8[:, :, :6] = np.clip(np.round(X_te[:, :, :6] / s_in), -127, 127).astype(np.int8)

    y1 = maxpool2_i8(hw_requant_vec(conv1d_same_i32(X_te_i8, W1), b1, m1, e1, 0))
    y2 = maxpool2_i8(hw_requant_vec(conv1d_same_i32(y1, W2), b2, m2, e2, 0))
    y3 = maxpool2_i8(hw_requant_vec(conv1d_same_i32(y2, W3), b3, m3, e3, 0))
    flat = y3.reshape(len(X_te), -1).astype(np.int32)
    h1_raw = flat @ Wf1.T.astype(np.int32)
    h1 = hw_requant_vec(h1_raw, bf1, mf1, ef1, 0)
    h2_raw = h1.astype(np.int32) @ Wf2.T.astype(np.int32)
    logits_hw = hw_requant_vec(h2_raw, bf2, mf2, ef2, -128)
    pred_hw = logits_hw.argmax(axis=1)

    acc_hw = accuracy_score(y_te, pred_hw)
    f1_hw = f1_score(y_te, pred_hw, average="macro")
    agree_hw = float(np.mean(pred_hw == pred_fp32))
    print(f"\nHW bit-exacto (zero_point=0) Test: Acc={acc_hw:.4f} | F1_macro={f1_hw:.4f} | agree_fp32={100*agree_hw:.2f}%")

    # Select 6 unseen test samples (1 per class, correctly classified by both FP32 and HW INT8)
    sample_idx = []
    for c in range(6):
        cands = np.where((y_te == c) & (pred_fp32 == c) & (pred_hw == c) & (pred_tfl == c))[0]
        if len(cands) == 0:
            cands = np.where((y_te == c) & (pred_hw == c))[0]
        sample_idx.append(int(cands[0]))
    sample_idx = np.array(sample_idx, dtype=np.int32)

    # Save npz vectors for CFU Playground + XSim verification
    tfl_in_samples = np.clip(np.round(X_te[sample_idx] / in_scale + in_zp), -128, 127).astype(np.int8)
    np.savez(
        ART / "har_test_vectors.npz",
        class_names=np.array(CLASS_NAMES),
        sample_indices=sample_idx,
        labels=y_te[sample_idx],
        x_hw_i8=X_te_i8[sample_idx],
        x_tfl_i8=tfl_in_samples,
        logits_hw_i8=logits_hw[sample_idx],
        logits_tfl_i8=logits_tfl[sample_idx],
        logits_fp32=logits_fp32[sample_idx],
        in_scale=np.array([in_scale], dtype=np.float32),
        in_zp=np.array([in_zp], dtype=np.int32),
    )

    # Export C header for NEORV32 XSim (weights in RTL layout (K, Cin, Cout))
    Wf1_p = pack_dense_w_for_dot4(Wf1)
    Wf2_p = pack_dense_w_for_dot4(Wf2)
    hdr = f"""#ifndef HAR_REAL_MODEL_H
#define HAR_REAL_MODEL_H
#include <stdint.h>

#define HAR_N_SAMPLES 6U
#define HAR_LEN_IN    128U
#define HAR_C0        8U
#define HAR_C1        16U
#define HAR_C2        16U
#define HAR_C3        16U
#define HAR_FLAT      256U
#define HAR_FC1       32U
#define HAR_FC2       6U

static const char *const kHarClassNames[6] = {{
    "Caminar", "Subir_esc", "Bajar_esc", "Sentado", "De_pie", "Acostado"
}};

// Conv1: (L=128, K=7, Cin=8 -> Cout=16), 896 B
static const int8_t kHarW1[896] = {{
{fmt_i8_array(W1)}
}};
static const int32_t kHarB1[16] = {{ {fmt_i32_array(b1, 8).strip()} }};
static const int32_t kHarM1[16] = {{ {fmt_i32_array(m1, 8).strip()} }};
static const int32_t kHarE1[16] = {{ {fmt_i32_array(e1, 8).strip()} }};

// Conv2: (L=64, K=5, Cin=16 -> Cout=16), 1280 B
static const int8_t kHarW2[1280] = {{
{fmt_i8_array(W2)}
}};
static const int32_t kHarB2[16] = {{ {fmt_i32_array(b2, 8).strip()} }};
static const int32_t kHarM2[16] = {{ {fmt_i32_array(m2, 8).strip()} }};
static const int32_t kHarE2[16] = {{ {fmt_i32_array(e2, 8).strip()} }};

// Conv3: (L=32, K=5, Cin=16 -> Cout=16), 1280 B
static const int8_t kHarW3[1280] = {{
{fmt_i8_array(W3)}
}};
static const int32_t kHarB3[16] = {{ {fmt_i32_array(b3, 8).strip()} }};
static const int32_t kHarM3[16] = {{ {fmt_i32_array(m3, 8).strip()} }};
static const int32_t kHarE3[16] = {{ {fmt_i32_array(e3, 8).strip()} }};

// FC1: 256 -> 32 (ReLU), 8192 B
static const int8_t kHarWf1[32 * 256] = {{
{fmt_i8_array(Wf1)}
}};
static const uint32_t kHarWf1Packed[32][64] = {{
"""
    for r in range(32):
        vals = ", ".join(f"UINT32_C(0x{int(v):08x})" for v in Wf1_p[r])
        hdr += f"    {{ {vals} }},\n"
    hdr += f"""}};
static const int32_t kHarBf1[32] = {{
{fmt_i32_array(bf1, 8)}
}};
static const int32_t kHarMf1[32] = {{
{fmt_i32_array(mf1, 8)}
}};
static const int32_t kHarEf1[32] = {{
{fmt_i32_array(ef1, 8)}
}};

// FC2: 32 -> 6 (logits), 192 B
static const int8_t kHarWf2[6 * 32] = {{
{fmt_i8_array(Wf2)}
}};
static const uint32_t kHarWf2Packed[6][8] = {{
"""
    for r in range(6):
        vals = ", ".join(f"UINT32_C(0x{int(v):08x})" for v in Wf2_p[r])
        hdr += f"    {{ {vals} }},\n"
    hdr += f"""}};
static const int32_t kHarBf2[6] = {{ {fmt_i32_array(bf2, 6).strip()} }};
static const int32_t kHarMf2[6] = {{ {fmt_i32_array(mf2, 6).strip()} }};
static const int32_t kHarEf2[6] = {{ {fmt_i32_array(ef2, 6).strip()} }};

// 6 muestras reales no vistas de X_test (1 por clase)
static const int32_t kHarLabels[6] = {{ {", ".join(str(int(v)) for v in y_te[sample_idx])} }};
static const int8_t kHarGoldenLogits[6][6] = {{
"""
    for i in range(6):
        hdr += f"    {{ {', '.join(str(int(v)) for v in logits_hw[sample_idx[i]])} }},\n"
    hdr += "};\nstatic const int8_t kHarInputs[6][128 * 8] = {\n"
    for i in range(6):
        hdr += f"    {{\n{fmt_i8_array(X_te_i8[sample_idx[i]], 16)}\n    }},\n"
    hdr += "};\n\n#endif\n"
    (FW / "har_real_model.h").write_text(hdr, encoding="utf-8")

    # Summary CSV
    sum_csv = RES / "har_training_summary.csv"
    with sum_csv.open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["variant", "test_samples", "size_bytes", "accuracy", "f1_macro", "agree_fp32_pct"])
        w.writerow(["HAR_1D_FP32", len(X_te), model.count_params() * 4, f"{acc_fp32:.4f}", f"{f1_fp32:.4f}", "100.00"])
        w.writerow(["HAR_1D_TFLite_INT8", len(X_te), len(tflite_bytes), f"{acc_tfl:.4f}", f"{f1_tfl:.4f}", f"{100*agree_tfl:.2f}"])
        w.writerow(["HAR_1D_HW_INT8_zp0", len(X_te), model.count_params(), f"{acc_hw:.4f}", f"{f1_hw:.4f}", f"{100*agree_hw:.2f}"])

    # Confusion matrix plot (FP32 vs HW INT8)
    fig, axes = plt.subplots(1, 2, figsize=(12.4, 5.0))
    for ax, pred, title in [
        (axes[0], pred_fp32, f"HAR-1D-CNN FP32\nAcc={acc_fp32:.4f} | F1={f1_fp32:.4f}"),
        (axes[1], pred_hw, f"HAR-1D-CNN HW INT8 (zero_point=0)\nAcc={acc_hw:.4f} | F1={f1_hw:.4f} | Agree={100*agree_hw:.2f}%"),
    ]:
        cm = confusion_matrix(y_te, pred)
        im = ax.imshow(cm, cmap="Blues")
        ax.set_xticks(range(6)); ax.set_yticks(range(6))
        ax.set_xticklabels(CLASS_NAMES, rotation=30, ha="right", fontsize=8)
        ax.set_yticklabels(CLASS_NAMES, fontsize=8)
        ax.set_title(title, fontsize=10)
        ax.set_xlabel("Predicho"); ax.set_ylabel("Real")
        for i in range(6):
            for j in range(6):
                val = cm[i, j]
                col = "white" if val > cm.max() * 0.55 else "black"
                ax.text(j, i, str(val), ha="center", va="center", color=col, fontsize=8)
    fig.tight_layout()
    fig.savefig(RES / "har_confusion_matrix.png", dpi=140)
    print(f"\nMuestras exportadas (indices X_test): {sample_idx.tolist()}")
    for i, idx_s in enumerate(sample_idx):
        print(f"  [{i}] {CLASS_NAMES[i]:10s} | idx={idx_s:4d} | hw_logits={logits_hw[idx_s].tolist()} | tfl_logits={logits_tfl[idx_s].tolist()}")
    print(f"Guardados artefactos en {ART}, header en {FW / 'har_real_model.h'} y resumen en {RES}")


if __name__ == "__main__":
    main()
