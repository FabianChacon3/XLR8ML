"""Completa convergencia de CNN4 (cortada en ep 16), aplica calibracion Bayesiana de prior y cuantiza a INT8."""
from __future__ import annotations

import csv
import gc
import os
import time
from pathlib import Path

os.environ["TF_CPP_MIN_LOG_LEVEL"] = "2"

import h5py
import matplotlib.pyplot as plt
import numpy as np
import tensorflow as tf
from sklearn.metrics import accuracy_score, confusion_matrix, f1_score
from sklearn.model_selection import train_test_split
from tensorflow import keras

SEED = 42
np.random.seed(SEED)
tf.random.set_seed(SEED)

HERE = Path(__file__).resolve().parent
ART = HERE / "artifacts"
DATA_PATH = Path(os.environ.get("XLR8ML_AFIB_DATA", Path.home() / "Downloads" / "training_set_500.h5"))
CLASS_NAMES = ["Normal (0)", "AFib/Flutter (1)", "Ruido (2)"]
CLIP_Z = 6.0
BATCH_SIZE = 128


def zscore_clip(arr: np.ndarray, clip_z: float = CLIP_Z) -> np.ndarray:
    mu = arr.mean(axis=1, keepdims=True)
    sd = arr.std(axis=1, keepdims=True)
    return np.clip((arr - mu) / (sd + 1e-6), -clip_z, clip_z).astype(np.float32)


def augment_ecg(X_in: np.ndarray, rng: np.random.Generator, clip_z: float = CLIP_Z) -> np.ndarray:
    n = len(X_in)
    out = np.empty_like(X_in)
    scales = rng.uniform(0.85, 1.15, size=(n, 1, 1)).astype(np.float32)
    shifts = rng.integers(-25, 26, size=n)
    noise = rng.normal(0.0, 0.015, size=X_in.shape).astype(np.float32)
    for i in range(n):
        sig = X_in[i] * scales[i] + noise[i]
        s = int(shifts[i])
        if s != 0:
            sig = np.concatenate([sig[-s:], sig[:-s]], axis=0)
        out[i] = np.clip(sig, -clip_z, clip_z)
    return out


def make_balanced_train(X_src, y_src, n_norm, n_noise, afib_mult, seed):
    rng = np.random.default_rng(seed)
    idx_n = rng.choice(np.where(y_src == 0)[0], size=min(n_norm, int((y_src == 0).sum())), replace=False)
    idx_z = rng.choice(np.where(y_src == 2)[0], size=min(n_noise, int((y_src == 2).sum())), replace=False)
    idx_a = np.where(y_src == 1)[0]
    parts_x = [X_src[idx_n], X_src[idx_z], X_src[idx_a]]
    parts_y = [np.zeros(len(idx_n), np.int32), np.full(len(idx_z), 2, np.int32), np.ones(len(idx_a), np.int32)]
    for _ in range(afib_mult - 1):
        parts_x.append(augment_ecg(X_src[idx_a], rng))
        parts_y.append(np.ones(len(idx_a), np.int32))
    Xb = np.concatenate(parts_x, axis=0)
    yb = np.concatenate(parts_y, axis=0)
    perm = rng.permutation(len(yb))
    return Xb[perm], yb[perm]


def compute_metrics(y_true, y_pred, name: str) -> dict:
    f1s = f1_score(y_true, y_pred, labels=[0, 1, 2], average=None, zero_division=0)
    return {
        "model": name,
        "acc": float(accuracy_score(y_true, y_pred)),
        "f1_macro": float(f1s.mean()),
        "f1_weighted": float(f1_score(y_true, y_pred, average="weighted", zero_division=0)),
        "f1_2cls": float((f1s[0] + f1s[1]) / 2.0),
        "f1_normal": float(f1s[0]),
        "f1_afib": float(f1s[1]),
        "f1_noise": float(f1s[2]),
        "cm": confusion_matrix(y_true, y_pred, labels=[0, 1, 2]),
    }


def eval_tflite(tflite_path: Path, X_ev: np.ndarray, y_ev: np.ndarray):
    interp = tf.lite.Interpreter(
        model_path=str(tflite_path),
        experimental_op_resolver_type=tf.lite.experimental.OpResolverType.BUILTIN_WITHOUT_DEFAULT_DELEGATES,
    )
    interp.allocate_tensors()
    in_det = interp.get_input_details()[0]
    out_det = interp.get_output_details()[0]
    in_sc, in_zp = in_det["quantization"]
    q_in = np.clip(np.round(X_ev / in_sc + in_zp), -128, 127).astype(np.int8)
    preds = np.empty(len(y_ev), dtype=np.int32)
    t0 = time.perf_counter()
    for i in range(len(y_ev)):
        interp.set_tensor(in_det["index"], q_in[i : i + 1])
        interp.invoke()
        preds[i] = int(np.argmax(interp.get_tensor(out_det["index"])[0]))
    ms = 1000.0 * (time.perf_counter() - t0) / len(y_ev)
    return preds, ms, interp


class ValF1Checkpoint(keras.callbacks.Callback):
    def __init__(self, X_v, y_v, save_path: Path, init_best: float):
        super().__init__()
        self.X_v = X_v
        self.y_v = y_v
        self.save_path = save_path
        self.best = init_best
        self.t0 = 0.0

    def on_epoch_begin(self, epoch, logs=None):
        self.t0 = time.perf_counter()

    def on_epoch_end(self, epoch, logs=None):
        pv = np.argmax(self.model.predict(self.X_v, batch_size=512, verbose=0), axis=1)
        f1s = f1_score(self.y_v, pv, labels=[0, 1, 2], average=None, zero_division=0)
        f1m = float(f1s.mean())
        logs = logs or {}
        logs["val_f1_macro"] = f1m
        mark = ""
        if f1m > self.best:
            self.best = f1m
            self.model.save(self.save_path)
            mark = " *"
        dt = time.perf_counter() - self.t0
        print(
            f"[CNN4+] ep={epoch+1:02d} dt={dt:4.1f}s loss={logs.get('loss',0):.4f} acc={logs.get('accuracy',0):.4f} "
            f"val_f1m={f1m:.4f} val_f1_afib={f1s[1]:.4f} val_f1_2c={(f1s[0]+f1s[1])/2:.4f}{mark}",
            flush=True,
        )


def main():
    with h5py.File(DATA_PATH, "r") as f:
        X_all = f["data"][:].astype(np.float32)
        y_all = f["labels"][:].ravel().astype(np.int32)
        p_all = f["patient"][:].ravel().astype(np.int32)

    up = np.unique(p_all)
    ac = np.array([int(np.sum(y_all[p_all == pid] == 1)) for pid in up])
    bk = np.where(ac == 0, 0, np.where(ac < 50, 1, 2))
    p_tv, p_test, b_tv, _ = train_test_split(up, bk, test_size=0.20, random_state=SEED, stratify=bk)
    p_train, p_val, _, _ = train_test_split(p_tv, b_tv, test_size=0.20, random_state=SEED, stratify=b_tv)
    assert len(set(p_train) & set(p_val)) == 0
    assert len(set(p_train) & set(p_test)) == 0
    assert len(set(p_val) & set(p_test)) == 0

    idx_train = np.where(np.isin(p_all, p_train))[0]
    idx_val = np.where(np.isin(p_all, p_val))[0]
    idx_test = np.where(np.isin(p_all, p_test))[0]

    X_train = zscore_clip(X_all[idx_train]); y_train = y_all[idx_train]
    X_val = zscore_clip(X_all[idx_val]); y_val = y_all[idx_val]
    X_test = zscore_clip(X_all[idx_test]); y_test = y_all[idx_test]

    # Guardar referencia exacta de las 3 muestras de CNN1 (global_idx)
    ref_c1 = np.load(ART / "afib_cnn1_test_vectors.npz")
    gidxs = ref_c1["global_idx"]
    X_s3 = zscore_clip(X_all[gidxs])
    y_s3 = y_all[gidxs]
    p_s3 = p_all[gidxs]

    del X_all, y_all, p_all
    gc.collect()

    X_tr, y_tr = make_balanced_train(X_train, y_train, n_norm=7500, n_noise=6000, afib_mult=2, seed=SEED + 1)
    pi_real = np.bincount(y_train, minlength=3) / float(len(y_train))
    pi_tr = np.bincount(y_tr, minlength=3) / float(len(y_tr))
    print(f"Train balanceado CNN4: {X_tr.shape}, conteo={np.bincount(y_tr).tolist()}", flush=True)
    print(f"pi_real={np.round(pi_real,4)} | pi_tr={np.round(pi_tr,4)}", flush=True)

    # Cargar checkpoint ep 16 existente y medir su val_f1_macro inicial
    init_path = ART / "cnn4_fp32.keras"
    best_path = ART / "cnn4_converged_fp32.keras"
    m = keras.models.load_model(init_path)
    pv0 = np.argmax(m.predict(X_val, batch_size=512, verbose=0), axis=1)
    r_init_val = compute_metrics(y_val, pv0, "CNN4_ep16_val")
    print(f"Inicial ep16 en X_val: F1m={r_init_val['f1_macro']:.4f} | AFib={r_init_val['f1_afib']:.4f} | Acc={r_init_val['acc']:.4f}", flush=True)
    m.save(best_path)

    # Continuar entrenamiento hasta 14 epocas extra
    m.compile(
        optimizer=keras.optimizers.Adam(learning_rate=5e-4),
        loss="sparse_categorical_crossentropy",
        metrics=["accuracy"],
    )
    cbs = [
        ValF1Checkpoint(X_val, y_val, best_path, init_best=r_init_val["f1_macro"]),
        keras.callbacks.ReduceLROnPlateau(monitor="val_f1_macro", mode="max", factor=0.5, patience=2, min_lr=1e-5, verbose=1),
        keras.callbacks.EarlyStopping(monitor="val_f1_macro", mode="max", patience=4, verbose=1),
    ]
    m.fit(
        X_tr, y_tr,
        validation_data=(X_val, y_val),
        epochs=14,
        batch_size=BATCH_SIZE,
        callbacks=cbs,
        verbose=0,
    )

    cnn4_conv = keras.models.load_model(best_path)
    print(f"\nMejor CNN4 cargado de {best_path}", flush=True)

    # Calibracion Bayesiana de prior en Dense(3) (costo HW = 0), alpha elegido SOLO en X_val
    delta_b = np.log(pi_real / pi_tr).astype(np.float32)
    val_logp = np.log(np.clip(cnn4_conv.predict(X_val, batch_size=512, verbose=0), 1e-9, 1.0))
    alpha_grid = [0.0, 0.25, 0.4, 0.5, 0.65, 0.75, 0.85, 1.0]
    best_alpha, best_val_f1m = 0.0, -1.0
    print("\n=== Seleccion de alpha en X_val (CNN4) ===", flush=True)
    for a in alpha_grid:
        rv = compute_metrics(y_val, np.argmax(val_logp + a * delta_b, axis=1), f"val_a{a:.2f}")
        print(f"  alpha={a:.2f} | Val F1m={rv['f1_macro']:.4f} | Val F1_AFib={rv['f1_afib']:.4f} | Val Acc={rv['acc']:.4f}", flush=True)
        if rv["f1_macro"] > best_val_f1m:
            best_val_f1m = rv["f1_macro"]
            best_alpha = a
    print(f"--> alpha seleccionado en X_val: {best_alpha:.2f} (Val F1_macro={best_val_f1m:.4f})", flush=True)

    cnn4_cal = keras.models.clone_model(cnn4_conv)
    cnn4_cal.set_weights(cnn4_conv.get_weights())
    W_d, b_d = cnn4_cal.layers[-1].get_weights()
    b_d_new = b_d + best_alpha * delta_b
    cnn4_cal.layers[-1].set_weights([W_d, b_d_new])
    cal_keras_path = ART / "cnn4_cal_fp32.keras"
    cnn4_cal.save(cal_keras_path)
    print(f"Bias Dense(3) antes={np.round(b_d,4)} -> despues={np.round(b_d_new,4)}", flush=True)

    # Cuantizar CNN4_cal a INT8 per-channel con 300 muestras de X_val
    rng_v = np.random.default_rng(SEED)
    v_idx = rng_v.choice(len(X_val), size=min(300, len(X_val)), replace=False)

    def rep_val():
        for i in v_idx:
            yield [X_val[i : i + 1].astype(np.float32)]

    conv = tf.lite.TFLiteConverter.from_keras_model(cnn4_cal)
    conv.optimizations = [tf.lite.Optimize.DEFAULT]
    conv.representative_dataset = rep_val
    conv.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS_INT8]
    conv.inference_input_type = tf.int8
    conv.inference_output_type = tf.int8
    cal_int8_path = ART / "cnn4_cal_int8.tflite"
    cal_int8_path.write_bytes(conv.convert())
    size_kb = cal_int8_path.stat().st_size / 1024.0
    print(f"Exportado {cal_int8_path} ({cal_int8_path.stat().st_size:,} B = {size_kb:.2f} KB)", flush=True)

    # Evaluar en X_test completo (22,995) y en 5,000 pareadas (FP32 vs INT8)
    m_ep16 = keras.models.load_model(init_path)
    r_ep16 = compute_metrics(y_test, np.argmax(m_ep16.predict(X_test, batch_size=512, verbose=0), axis=1), "CNN4_ep16_FP32_full")
    r_conv = compute_metrics(y_test, np.argmax(cnn4_conv.predict(X_test, batch_size=512, verbose=0), axis=1), "CNN4_conv_FP32_full")
    r_cal = compute_metrics(y_test, np.argmax(cnn4_cal.predict(X_test, batch_size=512, verbose=0), axis=1), "CNN4_cal_FP32_full")

    idx_q, _ = train_test_split(np.arange(len(y_test)), train_size=5000, random_state=SEED, stratify=y_test)
    X_te_q, y_te_q = X_test[idx_q], y_test[idx_q]
    p_fp32_q = np.argmax(cnn4_cal.predict(X_te_q, batch_size=512, verbose=0), axis=1)
    r_fp32_q = compute_metrics(y_te_q, p_fp32_q, "CNN4_cal_FP32_5k")
    p_int8_q, ms_i8, interp = eval_tflite(cal_int8_path, X_te_q, y_te_q)
    r_int8_q = compute_metrics(y_te_q, p_int8_q, "CNN4_cal_INT8_5k")
    agree = 100.0 * float(np.mean(p_fp32_q == p_int8_q))

    rows = []
    for rr, sp, sz, ag in [
        (r_ep16, f"full_{len(y_test)}", "", ""),
        (r_conv, f"full_{len(y_test)}", "", ""),
        (r_cal, f"full_{len(y_test)}", "", ""),
        (r_fp32_q, "strat_5000", "", 100.0),
        (r_int8_q, "strat_5000", round(size_kb, 2), round(agree, 2)),
    ]:
        rows.append({
            "model": rr["model"], "split": sp, "size_kb": sz, "alpha": round(best_alpha, 2) if "cal" in rr["model"] else 0.0,
            "acc": round(rr["acc"], 4), "f1_macro": round(rr["f1_macro"], 4), "f1_weighted": round(rr["f1_weighted"], 4),
            "f1_2cls": round(rr["f1_2cls"], 4), "f1_normal": round(rr["f1_normal"], 4),
            "f1_afib": round(rr["f1_afib"], 4), "f1_noise": round(rr["f1_noise"], 4), "agree_vs_fp32_pct": ag,
        })
        print(f"  {rr['model']:22s} [{sp:10s}] | Acc={rr['acc']:.4f} | F1m={rr['f1_macro']:.4f} | AFib={rr['f1_afib']:.4f} | 2c={rr['f1_2cls']:.4f}", flush=True)
    print(f"  Concordancia CNN4_cal FP32 vs INT8: {agree:.2f}% | delta F1m={r_int8_q['f1_macro']-r_fp32_q['f1_macro']:+.4f}", flush=True)

    csv_path = ART / "cnn4_convergence_summary.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)

    # Exportar las mismas 3 muestras reales de X_test para VexRiscv CNN4
    in_det = interp.get_input_details()[0]
    out_det = interp.get_output_details()[0]
    sc, zp = in_det["quantization"]
    xq_s3 = np.clip(np.round(X_s3 / sc + zp), -128, 127).astype(np.int8)
    out_s3 = []
    for i in range(len(gidxs)):
        interp.set_tensor(in_det["index"], xq_s3[i : i + 1])
        interp.invoke()
        out_s3.append(interp.get_tensor(out_det["index"])[0].copy())
    out_s3 = np.array(out_s3, dtype=np.int8)
    np.savez_compressed(
        ART / "afib_cnn4_test_vectors.npz",
        x_int8=xq_s3, out_int8=out_s3, y_true=y_s3.astype(np.int32),
        pred_int8=np.argmax(out_s3, axis=1).astype(np.int32),
        patient_id=p_s3.astype(np.int32), global_idx=gidxs.astype(np.int32),
        in_scale=np.array([sc], dtype=np.float32), in_zp=np.array([zp], dtype=np.int32),
    )
    print("\n=== 3 muestras reales X_test en CNN4_cal_INT8 ===", flush=True)
    for i in range(len(gidxs)):
        print(f"  Muestra {i} ({CLASS_NAMES[y_s3[i]]:16s} pac.{p_s3[i]:3d}): out_int8={out_s3[i].tolist()} pred={int(np.argmax(out_s3[i]))}", flush=True)

    # Grafica matrices de confusion ep16 vs conv+cal FP32 vs cal INT8
    fig, axes = plt.subplots(1, 3, figsize=(13.5, 4.1))
    for ax, rr in zip(axes, [r_ep16, r_fp32_q, r_int8_q]):
        cm = rr["cm"]
        cmn = cm / np.maximum(cm.sum(axis=1, keepdims=True), 1)
        ax.imshow(cmn, cmap="Blues", vmin=0, vmax=1)
        ax.set_xticks([0, 1, 2]); ax.set_xticklabels(["N", "AFib", "Ruido"])
        ax.set_yticks([0, 1, 2]); ax.set_yticklabels(["N", "AFib", "Ruido"])
        ax.set_xlabel("Predicho"); ax.set_ylabel("Real")
        ax.set_title(f"{rr['model']}\nF1m={rr['f1_macro']:.3f} | AFib={rr['f1_afib']:.3f} | 2c={rr['f1_2cls']:.3f}")
        for i in range(3):
            for j in range(3):
                ax.text(j, i, f"{cmn[i,j]:.2f}\n({cm[i,j]})", ha="center", va="center", fontsize=8.5,
                        color="white" if cmn[i, j] > 0.55 else "black")
    fig.tight_layout()
    fig.savefig(ART / "cnn4_confusion_matrices.png", dpi=140)
    print(f"Guardados {csv_path} y {ART / 'cnn4_confusion_matrices.png'}", flush=True)


if __name__ == "__main__":
    main()
