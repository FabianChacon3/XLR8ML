"""Genera el cuaderno mejorado de entrenamiento, resolucion de cuantizacion y comparacion con papers."""
from pathlib import Path
import nbformat as nbf

NB_PATH = Path(__file__).resolve().parent / "afib_1d_training_and_quantization.ipynb"
cells = []


def md(text: str):
    cells.append(nbf.v4.new_markdown_cell(text.strip() + "\n"))


def code(text: str):
    cells.append(nbf.v4.new_code_cell(text.strip() + "\n"))


md(r"""
# XLR8ML · Entrenamiento Mejorado, Resolución de Cuantización y Pérdidas `FP32 → INT8` (`ECG-AFib`)

Esta versión del cuaderno corrige las **4 causas raíz** que degradaban la matriz de confusión inicial de `CNN1` (`F1_AFib = 0.0962`) y añade un análisis completo de **resolución y pérdidas por cuantización**:

1. **Normalización z-score por trama (`[-6, +6]`):** los datos crudos tenían un rango `[-4.99, +4.99]` con desviación típica mediana `0.10` (`17×` de dispersión entre pacientes), desperdiciando ~85 % de los niveles INT8 en picos de ruido.
2. **Estratificación de pacientes en 3 cubetas de carga AFib** (`0`, `1–49`, `≥50` tramas AFib/paciente) con **cero solapamiento de pacientes**.
3. **Retención del 100 % de las tramas AFib de entrenamiento** con balanceo + aumento ligero fisiológico (`scale`, desplazamiento temporal, ruido leve) **solo en entrenamiento** (`val` y `test` permanecen intactos a prevalencia clínica natural).
4. **Arquitectura exacta sin infra-ajuste y selección por `val_f1_macro`:** `dropout=0.0` en `CNN1` (`4.455` params exactos), `dropout=0.1` en `CNN4` (`20.289` params exactos), `batch_size=128` y `ReduceLROnPlateau`/`EarlyStopping` monitoreando **`val_f1_macro`** en vez de `val_loss`.
""")

code(r"""
import os
os.environ["TF_CPP_MIN_LOG_LEVEL"] = "2"

import csv
import gc
import re
import time
from pathlib import Path

import h5py
import matplotlib.pyplot as plt
import numpy as np
import tensorflow as tf
from sklearn.metrics import (
    accuracy_score,
    classification_report,
    confusion_matrix,
    f1_score,
    precision_recall_curve,
)
from sklearn.model_selection import train_test_split
from tensorflow import keras
from tensorflow.keras import layers

SEED = 42
np.random.seed(SEED)
tf.random.set_seed(SEED)

# Configuracion principal
RETRAIN = False      # Modelos ya entrenados y guardados en artifacts/cnn{1,4}_fp32.keras
RUN_CL_BASE = False       # Baseline-CL-ECG (2.10M params, 397 MFLOPs) requiere GPU
CLIP_Z = 6.0              # Recorte tras normalizacion z-score por trama
BATCH_SIZE = 128          # Alineado con Fajardo et al. (2025)

DATA_PATH = Path(os.environ.get("XLR8ML_AFIB_DATA", Path.home() / "Downloads" / "training_set_500.h5"))
ARTIFACTS_DIR = Path("artifacts")
ARTIFACTS_DIR.mkdir(parents=True, exist_ok=True)
PROGRESS_LOG = ARTIFACTS_DIR / "train_progress.log"

CLASS_NAMES = ["Normal (0)", "AFib/Flutter (1)", "Ruido (2)"]
print("TensorFlow:", tf.__version__, "| Keras:", keras.__version__)
print("Dispositivos:", tf.config.list_physical_devices())
print("Dataset:", DATA_PATH, "| Existe:", DATA_PATH.exists())
""")

md(r"""
## Paso 1 · Carga e inspección de `training_set_500.h5`

Revisamos formas, rangos crudos y la dispersión de amplitud por paciente/clase.
""")

code(r"""
with h5py.File(DATA_PATH, "r") as f:
    print("Claves HDF5:", list(f.keys()))
    X_all = f["data"][:].astype(np.float32)
    y_all = f["labels"][:].ravel().astype(np.int32)
    p_all = f["patient"][:].ravel().astype(np.int32)

print(f"X_all crudo: shape={X_all.shape}, min={X_all.min():.4f}, max={X_all.max():.4f}, "
      f"mean={X_all.mean():.4f}, std={X_all.std():.4f}, NaN={np.isnan(X_all).sum()}")
print(f"Pacientes unicos: {len(np.unique(p_all))} (IDs {p_all.min()}..{p_all.max()})")

counts_cls, pts_cls = [], []
for c, name in enumerate(CLASS_NAMES):
    mask = (y_all == c)
    n_f = int(mask.sum())
    n_p = int(len(np.unique(p_all[mask])))
    counts_cls.append(n_f)
    pts_cls.append(n_p)
    stds = X_all[mask, :, 0].std(axis=1)
    print(f"  {name:18s}: {n_f:6d} tramas ({100*n_f/len(y_all):5.2f}%) | {n_p:3d} pac. | "
          f"std p10={np.percentile(stds,10):.4f}, p50={np.median(stds):.4f}, p90={np.percentile(stds,90):.4f}")

fig, axes = plt.subplots(2, 2, figsize=(12, 6.2))
t = np.arange(X_all.shape[1]) / 250.0
for c, ax in enumerate([axes[0, 0], axes[0, 1], axes[1, 0]]):
    idx = int(np.where(y_all == c)[0][0])
    ax.plot(t, X_all[idx, :, 0], lw=0.8, color=["#1f77b4", "#d62728", "#7f7f7f"][c])
    ax.set_title(f"Ejemplo {CLASS_NAMES[c]} (pac. {p_all[idx]})")
    ax.set_xlabel("Tiempo (s, 250 Hz)"); ax.set_ylabel("Amplitud cruda"); ax.grid(alpha=0.3)

bars = axes[1, 1].bar(np.arange(3), counts_cls, color=["#1f77b4", "#d62728", "#7f7f7f"])
axes[1, 1].set_xticks(np.arange(3)); axes[1, 1].set_xticklabels(["Normal", "AFib/Flutter", "Ruido"])
axes[1, 1].set_ylabel("Tramas (2049 muestras)"); axes[1, 1].set_title("Desbalance de clases en training_set_500.h5")
for bar, nf, np_ in zip(bars, counts_cls, pts_cls):
    axes[1, 1].text(bar.get_x() + bar.get_width()/2, nf + 1000, f"{nf:,}\n({np_} pac.)", ha="center", va="bottom", fontsize=9)
axes[1, 1].set_ylim(0, max(counts_cls) * 1.18); axes[1, 1].grid(axis="y", alpha=0.3)
fig.tight_layout()
fig.savefig(ARTIFACTS_DIR / "dataset_overview.png", dpi=140)
plt.show()
""")

md(r"""
## Paso 2 · Split por paciente en 3 cubetas + Normalización z-score y resolución efectiva INT8

- **Estratificación en 3 cubetas de AFib por paciente:** `0` (`0` tramas AFib), `1` (`1–49` tramas), `2` (`≥50` tramas), garantizando representación balanceada de pacientes con alta y baja carga de AFib en `train`, `val` y `test` (**cero solapamiento de pacientes**).
- **Normalización por trama:** `x_norm = clip((x - μ) / (σ + 1e-6), -6, +6)`. Antes de entrenar medimos cuántos **niveles efectivos INT8 (de 256)** y cuántos **bits efectivos** ocupa una trama típica Normal/AFib antes vs. después de normalizar.
- **Balanceo + aumento ligero solo en `train`:** `val` y `test` se evalúan **siempre intactos** a prevalencia natural.
""")

code(r"""
unique_patients = np.unique(p_all)
afib_cnt_per_pt = np.array([int(np.sum(y_all[p_all == pid] == 1)) for pid in unique_patients])
patient_bucket = np.where(afib_cnt_per_pt == 0, 0, np.where(afib_cnt_per_pt < 50, 1, 2))
print("Cubetas de pacientes (0: sin AFib, 1: 1-49 AFib, 2: >=50 AFib):",
      {int(b): int((patient_bucket == b).sum()) for b in (0, 1, 2)})

p_trainval, p_test, b_tv, b_te = train_test_split(
    unique_patients, patient_bucket, test_size=0.20, random_state=SEED, stratify=patient_bucket
)
p_train, p_val, _, _ = train_test_split(
    p_trainval, b_tv, test_size=0.20, random_state=SEED, stratify=b_tv
)
assert len(set(p_train) & set(p_val)) == 0
assert len(set(p_train) & set(p_test)) == 0
assert len(set(p_val) & set(p_test)) == 0

idx_train = np.where(np.isin(p_all, p_train))[0]
idx_val   = np.where(np.isin(p_all, p_val))[0]
idx_test  = np.where(np.isin(p_all, p_test))[0]

# --- Diagnostico de resolucion efectiva INT8 ANTES vs DESPUES de normalizacion ---
sample_diag_idx = np.where(y_all == 1)[0][:500]
x_raw_diag = X_all[sample_diag_idx, :, 0]
global_min, global_max = float(X_all.min()), float(X_all.max())
raw_scale = (global_max - global_min) / 255.0
q_raw = np.round((x_raw_diag - global_min) / raw_scale) - 128.0
raw_levels_med = float(np.median([len(np.unique(row)) for row in q_raw]))
raw_eff_bits = np.log2(max(raw_levels_med, 1.0))

def zscore_clip(arr: np.ndarray, clip_z: float = CLIP_Z) -> np.ndarray:
    mu = arr.mean(axis=1, keepdims=True)
    sd = arr.std(axis=1, keepdims=True)
    out = (arr - mu) / (sd + 1e-6)
    return np.clip(out, -clip_z, clip_z).astype(np.float32)

x_norm_diag = zscore_clip(x_raw_diag[:, :, None])[:, :, 0]
norm_scale = (2.0 * CLIP_Z) / 255.0
q_norm = np.round((x_norm_diag + CLIP_Z) / norm_scale) - 128.0
norm_levels_med = float(np.median([len(np.unique(row)) for row in q_norm]))
norm_eff_bits = np.log2(max(norm_levels_med, 1.0))

print(f"\nResolucion efectiva de entrada INT8 (mediana en 500 tramas AFib):")
print(f"  Crudo [-4.99, +4.99]  -> {raw_levels_med:5.1f} niveles / 256  ({raw_eff_bits:.2f} bits efectivos)")
print(f"  Z-score [-6.0, +6.0]  -> {norm_levels_med:5.1f} niveles / 256  ({norm_eff_bits:.2f} bits efectivos)")
print(f"  Ganancia efectiva     -> +{norm_eff_bits - raw_eff_bits:.2f} bits (+{norm_levels_med/max(raw_levels_med,1):.1f}x niveles utiles)")

fig, axes = plt.subplots(1, 2, figsize=(11.5, 4.0))
axes[0].hist(q_raw.ravel(), bins=64, range=(-128, 127), color="#d62728", alpha=0.85)
axes[0].set_title(f"Cuantizacion INT8 cruda\n{raw_levels_med:.0f} niveles/trama ({raw_eff_bits:.2f} bits eff.)")
axes[0].set_xlabel("Nivel INT8"); axes[0].set_ylabel("Frecuencia"); axes[0].grid(alpha=0.3)
axes[1].hist(q_norm.ravel(), bins=64, range=(-128, 127), color="#2ca02c", alpha=0.85)
axes[1].set_title(f"Cuantizacion INT8 tras z-score [-{CLIP_Z:g}, +{CLIP_Z:g}]\n{norm_levels_med:.0f} niveles/trama ({norm_eff_bits:.2f} bits eff.)")
axes[1].set_xlabel("Nivel INT8"); axes[1].set_ylabel("Frecuencia"); axes[1].grid(alpha=0.3)
fig.tight_layout()
fig.savefig(ARTIFACTS_DIR / "input_resolution_normalization.png", dpi=140)
plt.show()

# Aplicar z-score por trama a los tres splits
X_train = zscore_clip(X_all[idx_train]); y_train = y_all[idx_train]
X_val   = zscore_clip(X_all[idx_val]);   y_val   = y_all[idx_val]
X_test  = zscore_clip(X_all[idx_test]);  y_test  = y_all[idx_test]

p_test_frames = p_all[idx_test].copy()
del X_all, y_all, p_all
gc.collect()

print("\nSplits estrictos por paciente (prevalencia natural intacta):")
for name, y_s, p_s in [("Train", y_train, p_train), ("Val", y_val, p_val), ("Test", y_test, p_test)]:
    cc = [int((y_s == c).sum()) for c in range(3)]
    print(f"  {name:5s}: {len(p_s):3d} pac. | {len(y_s):6d} tramas | "
          f"N={cc[0]} ({100*cc[0]/len(y_s):.1f}%), AFib={cc[1]} ({100*cc[1]/len(y_s):.1f}%), Ruido={cc[2]} ({100*cc[2]/len(y_s):.1f}%)")


def augment_ecg(X_in: np.ndarray, rng: np.random.Generator, clip_z: float = CLIP_Z) -> np.ndarray:
    # Aumento leve fisiologico: escala [0.85, 1.15], corrimiento temporal +-25 muestras, ruido gaussiano 0.015.
    n, L, _ = X_in.shape
    out = np.empty_like(X_in)
    scales = rng.uniform(0.85, 1.15, size=(n, 1, 1)).astype(np.float32)
    shifts = rng.integers(-25, 26, size=n)
    noise = rng.normal(0.0, 0.015, size=X_in.shape).astype(np.float32)
    for i in range(n):
        sig = X_in[i] * scales[i] + noise[i]
        s = int(shifts[i])
        if s > 0:
            sig = np.concatenate([sig[-s:], sig[:-s]], axis=0)
        elif s < 0:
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
    for m in range(afib_mult - 1):
        parts_x.append(augment_ecg(X_src[idx_a], rng))
        parts_y.append(np.ones(len(idx_a), np.int32))
    Xb = np.concatenate(parts_x, axis=0)
    yb = np.concatenate(parts_y, axis=0)
    perm = rng.permutation(len(yb))
    return Xb[perm], yb[perm]


X_tr_cnn1, y_tr_cnn1 = make_balanced_train(X_train, y_train, n_norm=9000, n_noise=7000, afib_mult=3, seed=SEED)
X_tr_cnn4, y_tr_cnn4 = make_balanced_train(X_train, y_train, n_norm=7500, n_noise=6000, afib_mult=2, seed=SEED + 1)
print(f"\nSet balanceado CNN1 (solo train): {X_tr_cnn1.shape}, clases={np.bincount(y_tr_cnn1).tolist()}")
print(f"Set balanceado CNN4 (solo train): {X_tr_cnn4.shape}, clases={np.bincount(y_tr_cnn4).tolist()}")
""")

md(r"""
## Paso 3 · Arquitecturas exactas (`CNN1` = 4.455 params, `CNN4` = 20.289 params)

Mantenemos exactamente el conteo de parámetros de **Fajardo et al. (2025)**. Quitamos el `Dropout(0.2)` en el cuello estrecho de 2 canales de `CNN1` (`dropout=0.0`) y lo reducimos a `0.1` en `CNN4` para evitar infra-ajuste de la clase AFib.
""")

code(r"""
def skip_channel_pad(y, target_ch):
    in_ch = int(y.shape[-1])
    if in_ch == target_ch:
        return y
    length = int(y.shape[1])
    y = layers.Reshape((length, in_ch, 1))(y)
    y = layers.ZeroPadding2D(padding=((0, 0), (0, target_ch - in_ch)))(y)
    y = layers.Reshape((length, target_ch))(y)
    return y


def blue_res_block(x_in, filters, stride=1, kernel_size=16, dropout=0.0, l2_reg=None, name="blk"):
    reg = keras.regularizers.l2(l2_reg) if l2_reg else None
    skip = layers.MaxPooling1D(pool_size=2, strides=stride, padding="same", name=f"{name}_maxp")(x_in)
    skip = skip_channel_pad(skip, filters)
    x = layers.BatchNormalization(name=f"{name}_bn1")(x_in)
    x = layers.ReLU(name=f"{name}_relu1")(x)
    x = layers.Conv1D(filters, kernel_size, padding="same", kernel_regularizer=reg, name=f"{name}_conv1")(x)
    x = layers.BatchNormalization(name=f"{name}_bn2")(x)
    x = layers.ReLU(name=f"{name}_relu2")(x)
    if dropout > 0.0:
        x = layers.Dropout(dropout, name=f"{name}_dp")(x)
    x = layers.Conv1D(filters, kernel_size, padding="same", kernel_regularizer=reg, name=f"{name}_conv2")(x)
    x = layers.AveragePooling1D(pool_size=2, strides=stride, padding="same", name=f"{name}_avgp")(x)
    return layers.Add(name=f"{name}_add")([x, skip])


def build_fajardo_cnn(num_blocks, ch_schedule, stride_schedule, input_len=2049,
                      num_classes=3, kernel_size=16, dropout=0.0, name="cnn"):
    inp = keras.Input(shape=(input_len, 1), name="ecg_input")
    x = layers.Conv1D(ch_schedule[0], kernel_size, strides=1, padding="same", name="red1_conv")(inp)
    x = layers.BatchNormalization(name="red1_bn")(x)
    x = layers.ReLU(name="red1_relu")(x)

    skip = layers.MaxPooling1D(pool_size=2, strides=2, padding="same", name="red2_maxp")(x)
    m = layers.Conv1D(ch_schedule[0], kernel_size, strides=1, padding="same", name="red2_conv1")(x)
    m = layers.BatchNormalization(name="red2_bn")(m)
    m = layers.ReLU(name="red2_relu")(m)
    if dropout > 0.0:
        m = layers.Dropout(dropout, name="red2_dp")(m)
    m = layers.Conv1D(ch_schedule[0], kernel_size, strides=2, padding="same", name="red2_conv2")(m)
    x = layers.Add(name="red2_add")([m, skip])

    for i in range(num_blocks):
        x = blue_res_block(x, filters=ch_schedule[i + 1], stride=stride_schedule[i],
                           kernel_size=kernel_size, dropout=dropout, name=f"blue{i}")

    x = layers.BatchNormalization(name="head_bn")(x)
    x = layers.ReLU(name="head_relu")(x)
    x = layers.Flatten(name="flatten")(x)
    out = layers.Dense(num_classes, activation="softmax", name="probs")(x)
    return keras.Model(inp, out, name=name)


def build_cnn1(dropout=0.0):
    return build_fajardo_cnn(8, [2] * 9, [2] + [1] * 7, dropout=dropout, name="AFib_CNN1")


def build_cnn4(dropout=0.1):
    return build_fajardo_cnn(13, [2] + [2]*4 + [4]*4 + [8]*4 + [16],
                             [2, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 2], dropout=dropout, name="AFib_CNN4")


def build_cl_ecg_baseline(input_len=2048, filters_initial=16, num_cnn=13, residual=4, dense_width=128):
    inp = keras.Input(shape=(input_len, 1), name="ecg_input")
    k = 0
    filters = filters_initial * (2 ** k)
    x = layers.Conv1D(filters, 16, padding="same", name="enc_c0")(inp)
    x = layers.BatchNormalization(name="enc_bn0")(x)
    x = layers.ReLU(name="enc_r0")(x)
    y = layers.MaxPooling1D(pool_size=2, strides=2, padding="same", name="enc_mp0")(x)
    x = layers.Conv1D(filters, 16, padding="same", name="enc_c1")(x)
    x = layers.BatchNormalization(name="enc_bn1")(x)
    x = layers.ReLU(name="enc_r1")(x)
    x = layers.Dropout(0.2, name="enc_dp0")(x)
    x = layers.Conv1D(filters, 16, strides=2, padding="same", name="enc_c2")(x)
    x = layers.Add(name="enc_add0")([y, x])
    for i in range(num_cnn):
        if i % residual == 0:
            filters = filters_initial * (2 ** k)
            k += 1
            stride = 2
        else:
            stride = 1
        x = blue_res_block(x, filters=filters, stride=stride, kernel_size=16,
                           dropout=0.2, l2_reg=1e-4, name=f"cl_b{i}")
    x = layers.ReLU(name="enc_rout")(x)
    x = layers.Flatten(name="flatten")(x)
    x = layers.Dense(dense_width, kernel_initializer=keras.initializers.HeNormal(seed=1), name="fc1")(x)
    out = layers.Dense(3, activation="softmax", name="probs")(x)
    return keras.Model(inp, out, name="Baseline_CL_ECG")


def estimate_macs_1d(m):
    macs = 0
    for lyr in m.layers:
        if isinstance(lyr, layers.Conv1D):
            macs += int(lyr.output.shape[1] * lyr.output.shape[-1] * lyr.input.shape[-1] * lyr.kernel_size[0])
        elif isinstance(lyr, layers.Dense):
            macs += int(lyr.input.shape[-1] * lyr.output.shape[-1])
    return macs


cnn1 = build_cnn1(dropout=0.0)
cnn4 = build_cnn4(dropout=0.1)
cl_base = build_cl_ecg_baseline()

print(f"{'Modelo':18s} | {'Params':>9s} | {'MFLOPs':>8s} | {'Flatten':>7s}")
print("-" * 52)
for m in (cnn1, cnn4, cl_base):
    print(f"{m.name:18s} | {m.count_params():9,d} | {2.0*estimate_macs_1d(m)/1e6:8.2f} | {int(m.get_layer('flatten').output.shape[-1]):7d}")
""")

md(r"""
## Paso 4 · Entrenamiento guiado por `val_f1_macro` (prevalencia natural)

En lugar de frenar el *learning rate* con `val_loss` (dominado por Normal + Ruido), nuestro callback **`ValF1Checkpoint`** evalúa al final de cada época el **F1 macro exacto**, **F1 de AFib** y **F1 2-clases del paper** `(F1_Normal + F1_AFib)/2` sobre `X_val` y restaura automáticamente los mejores pesos.
""")

code(r"""
if RETRAIN:
    PROGRESS_LOG.write_text("", encoding="utf-8")


class ValF1Checkpoint(keras.callbacks.Callback):
    def __init__(self, tag, X_v, y_v):
        super().__init__()
        self.tag = tag
        self.X_v = X_v
        self.y_v = y_v
        self.t0 = None
        self.best_f1 = -1.0
        self.best_weights = None

    def on_epoch_begin(self, epoch, logs=None):
        self.t0 = time.perf_counter()

    def on_epoch_end(self, epoch, logs=None):
        dt = time.perf_counter() - self.t0
        probs = self.model.predict(self.X_v, batch_size=512, verbose=0)
        preds = np.argmax(probs, axis=1)
        f1c = f1_score(self.y_v, preds, average=None, labels=[0, 1, 2], zero_division=0)
        f1m = float(np.mean(f1c))
        f1_2cls = float(0.5 * (f1c[0] + f1c[1]))
        logs["val_f1_macro"] = f1m
        logs["val_f1_afib"] = float(f1c[1])
        logs["val_f1_2cls"] = f1_2cls
        improved = ""
        if f1m > self.best_f1:
            self.best_f1 = f1m
            self.best_weights = self.model.get_weights()
            improved = " *"
        msg = (f"[{self.tag}] ep={epoch+1:02d} dt={dt:.1f}s "
               f"loss={logs.get('loss',0):.4f} acc={logs.get('acc',0):.4f} "
               f"val_loss={logs.get('val_loss',0):.4f} val_acc={logs.get('val_acc',0):.4f} "
               f"val_f1m={f1m:.4f} val_f1_afib={f1c[1]:.4f} val_f1_2c={f1_2cls:.4f}{improved}")
        print(msg, flush=True)
        with PROGRESS_LOG.open("a", encoding="utf-8") as f:
            f.write(msg + "\n")

    def on_train_end(self, logs=None):
        if self.best_weights is not None:
            self.model.set_weights(self.best_weights)
            print(f"[{self.tag}] Restaurados mejores pesos: val_f1_macro={self.best_f1:.4f}")


def parse_progress_log(path: Path):
    data = {}
    if not path.exists():
        return data
    pat = re.compile(
        r"\[(?P<tag>\w+)\]\s+ep=(?P<ep>\d+)\s+dt=(?P<dt>[0-9.]+)s\s+"
        r"loss=(?P<loss>[0-9.]+)\s+acc=(?P<acc>[0-9.]+)\s+"
        r"val_loss=(?P<val_loss>[0-9.]+)\s+val_acc=(?P<val_acc>[0-9.]+)"
        r"(?:\s+val_f1m=(?P<val_f1m>[0-9.]+))?"
        r"(?:\s+val_f1_afib=(?P<val_f1_afib>[0-9.]+))?"
        r"(?:\s+val_f1_2c=(?P<val_f1_2c>[0-9.]+))?"
    )
    for line in path.read_text(encoding="utf-8").splitlines():
        m = pat.search(line)
        if not m:
            continue
        tag = m.group("tag")
        d = data.setdefault(tag, {k: [] for k in ("ep", "dt", "loss", "acc", "val_loss", "val_acc", "val_f1m", "val_f1_afib", "val_f1_2c")})
        d["ep"].append(int(m.group("ep")))
        for k in ("dt", "loss", "acc", "val_loss", "val_acc"):
            d[k].append(float(m.group(k)))
        for k in ("val_f1m", "val_f1_afib", "val_f1_2c"):
            d[k].append(float(m.group(k)) if m.group(k) else np.nan)
    return data


# Subconjunto estratificado de validacion (6000) para seguimiento rapido y fiel por epoca
idx_v6k, _ = train_test_split(np.arange(len(y_val)), train_size=min(6000, len(y_val)),
                              random_state=SEED, stratify=y_val)
X_v6k, y_v6k = X_val[idx_v6k], y_val[idx_v6k]

cnn1_path = ARTIFACTS_DIR / "cnn1_fp32.keras"
if RETRAIN or not cnn1_path.exists():
    cnn1.compile(
        optimizer=keras.optimizers.Adam(learning_rate=2e-3),
        loss=keras.losses.SparseCategoricalCrossentropy(from_logits=False),
        metrics=[keras.metrics.SparseCategoricalAccuracy(name="acc")],
    )
    t0 = time.perf_counter()
    cnn1.fit(
        X_tr_cnn1, y_tr_cnn1,
        validation_data=(X_v6k, y_v6k),
        epochs=25, batch_size=BATCH_SIZE,
        callbacks=[
            ValF1Checkpoint("CNN1", X_v6k, y_v6k),
            keras.callbacks.ReduceLROnPlateau(monitor="val_f1_macro", mode="max", factor=0.3, patience=4, min_lr=1e-5, verbose=1),
            keras.callbacks.EarlyStopping(monitor="val_f1_macro", mode="max", patience=8, verbose=1),
        ],
        verbose=0,
    )
    print(f"CNN1 terminado en {time.perf_counter()-t0:.1f} s")
    cnn1.save(cnn1_path)
else:
    cnn1 = keras.models.load_model(cnn1_path)
    print(f"CNN1 cargado desde {cnn1_path}")

cnn4_path = ARTIFACTS_DIR / "cnn4_fp32.keras"
if RETRAIN or not cnn4_path.exists():
    cnn4.compile(
        optimizer=keras.optimizers.Adam(learning_rate=2e-3),
        loss=keras.losses.SparseCategoricalCrossentropy(from_logits=False),
        metrics=[keras.metrics.SparseCategoricalAccuracy(name="acc")],
    )
    t0 = time.perf_counter()
    cnn4.fit(
        X_tr_cnn4, y_tr_cnn4,
        validation_data=(X_v6k, y_v6k),
        epochs=16, batch_size=BATCH_SIZE,
        callbacks=[
            ValF1Checkpoint("CNN4", X_v6k, y_v6k),
            keras.callbacks.ReduceLROnPlateau(monitor="val_f1_macro", mode="max", factor=0.3, patience=3, min_lr=1e-5, verbose=1),
            keras.callbacks.EarlyStopping(monitor="val_f1_macro", mode="max", patience=6, verbose=1),
        ],
        verbose=0,
    )
    print(f"CNN4 terminado en {time.perf_counter()-t0:.1f} s")
    cnn4.save(cnn4_path)
else:
    cnn4 = keras.models.load_model(cnn4_path)
    print(f"CNN4 cargado desde {cnn4_path}")

parsed = parse_progress_log(PROGRESS_LOG)
fig, axes = plt.subplots(1, 3, figsize=(15, 4.2))
pal = {"CNN1": "#1f77b4", "CNN4": "#2ca02c"}
for tag, d in parsed.items():
    col = pal.get(tag, "#333333")
    axes[0].plot(d["ep"], d["loss"], color=col, lw=1.7, label=f"{tag} train")
    axes[0].plot(d["ep"], d["val_loss"], color=col, lw=1.7, ls="--", label=f"{tag} val")
    axes[1].plot(d["ep"], d["acc"], color=col, lw=1.7, label=f"{tag} train")
    axes[1].plot(d["ep"], d["val_acc"], color=col, lw=1.7, ls="--", label=f"{tag} val")
    axes[2].plot(d["ep"], d["val_f1m"], color=col, lw=1.9, label=f"{tag} F1 macro")
    axes[2].plot(d["ep"], d["val_f1_afib"], color=col, lw=1.4, ls=":", label=f"{tag} F1 AFib")
    axes[2].plot(d["ep"], d["val_f1_2c"], color=col, lw=1.4, ls="--", label=f"{tag} F1 (N+AFib)/2")
axes[0].set_title("Perdida (Cross-Entropy)"); axes[0].set_xlabel("Epoca"); axes[0].grid(alpha=0.3); axes[0].legend(fontsize=8)
axes[1].set_title("Exactitud (Accuracy)"); axes[1].set_xlabel("Epoca"); axes[1].grid(alpha=0.3); axes[1].legend(fontsize=8)
axes[2].set_title("F1 en validacion (prevalencia natural)"); axes[2].set_xlabel("Epoca"); axes[2].grid(alpha=0.3); axes[2].legend(fontsize=7.5)
fig.tight_layout()
fig.savefig(ARTIFACTS_DIR / "training_curves.png", dpi=140)
plt.show()
""")

md(r"""
## Paso 5 · Evaluación completa en Test (100 pacientes no vistos, prevalencia natural)

Reportamos **Accuracy**, **F1 Macro (3 clases)**, **F1 Weighted**, **F1 2-clases del paper `(F1_Normal + F1_AFib)/2`** (equivalente a `calculate_f1` en `karena2/CL-for-1-D-ECG/import_functions.py`), y el efecto de calibrar el umbral de probabilidad de AFib en `X_val` (manteniendo **`argmax`** como métrica principal por paridad exacta con el hardware XLR8ML).
""")

code(r"""
def compute_metrics(y_true, y_pred, label):
    acc = float(accuracy_score(y_true, y_pred))
    f1c = f1_score(y_true, y_pred, average=None, labels=[0, 1, 2], zero_division=0)
    f1m = float(np.mean(f1c))
    f1w = float(f1_score(y_true, y_pred, average="weighted", zero_division=0))
    f1_2c = float(0.5 * (f1c[0] + f1c[1]))
    cm = confusion_matrix(y_true, y_pred, labels=[0, 1, 2])
    return dict(
        model=label, acc=acc, f1_macro=f1m, f1_weighted=f1w, f1_2cls=f1_2c,
        f1_normal=float(f1c[0]), f1_afib=float(f1c[1]), f1_noise=float(f1c[2]), cm=cm,
    )


def print_report(r, y_true, y_pred):
    print(f"\n=== {r['model']} ===")
    print(f"Acc={r['acc']:.4f} | F1_macro(3c)={r['f1_macro']:.4f} | F1_weighted={r['f1_weighted']:.4f} | "
          f"F1_paper(N+AFib)/2={r['f1_2cls']:.4f} | N={r['f1_normal']:.4f}, AFib={r['f1_afib']:.4f}, Ruido={r['f1_noise']:.4f}")
    print(classification_report(y_true, y_pred, target_names=CLASS_NAMES, digits=4, zero_division=0))


def find_best_afib_threshold(probs_val, y_val_true):
    y_bin = (y_val_true == 1).astype(int)
    prec, rec, thr = precision_recall_curve(y_bin, probs_val[:, 1])
    f1s = 2 * prec * rec / np.maximum(prec + rec, 1e-12)
    best_i = int(np.argmax(f1s[:-1])) if len(thr) > 0 else 0
    return float(thr[best_i]) if len(thr) > 0 else 0.5


def predict_with_afib_thr(probs, thr):
    preds = np.argmax(probs, axis=1)
    # Solo reclasificar a AFib si p(AFib) >= thr (y supera a Ruido)
    afib_mask = (probs[:, 1] >= thr) & (probs[:, 1] >= probs[:, 2])
    preds = np.where(afib_mask, 1, np.where(preds == 1, np.where(probs[:, 0] >= probs[:, 2], 0, 2), preds))
    return preds


fp32_results = []
for m, lbl in [(cnn1, "CNN1_FP32"), (cnn4, "CNN4_FP32")]:
    pv = m.predict(X_val, batch_size=512, verbose=0)
    pt = m.predict(X_test, batch_size=512, verbose=0)
    pred_arg = np.argmax(pt, axis=1)
    r = compute_metrics(y_test, pred_arg, lbl)
    fp32_results.append(r)
    print_report(r, y_test, pred_arg)

    thr = find_best_afib_threshold(pv, y_val)
    pred_cal = predict_with_afib_thr(pt, thr)
    rc = compute_metrics(y_test, pred_cal, f"{lbl}_thr{thr:.2f}")
    print(f"  [Referencia umbral calibrado en val thr={thr:.3f}] "
          f"F1_macro={rc['f1_macro']:.4f} | F1_AFib={rc['f1_afib']:.4f} | F1_2cls={rc['f1_2cls']:.4f}")

fig, axes = plt.subplots(1, 2, figsize=(10.5, 4.3))
for ax, r in zip(axes, fp32_results):
    cm = r["cm"]
    cmn = cm / np.maximum(cm.sum(axis=1, keepdims=True), 1)
    ax.imshow(cmn, cmap="Blues", vmin=0, vmax=1)
    ax.set_xticks([0, 1, 2]); ax.set_xticklabels(["N", "AFib", "Ruido"])
    ax.set_yticks([0, 1, 2]); ax.set_yticklabels(["N", "AFib", "Ruido"])
    ax.set_xlabel("Predicho"); ax.set_ylabel("Real")
    ax.set_title(f"{r['model']}\nF1m={r['f1_macro']:.3f} | F1_AFib={r['f1_afib']:.3f} | F1_2c={r['f1_2cls']:.3f}")
    for i in range(3):
        for j in range(3):
            ax.text(j, i, f"{cmn[i,j]:.2f}\n({cm[i,j]})", ha="center", va="center", fontsize=8.5,
                    color="white" if cmn[i, j] > 0.55 else "black")
fig.tight_layout()
fig.savefig(ARTIFACTS_DIR / "confusion_matrices_fp32.png", dpi=140)
plt.show()
""")

md(r"""
## Paso 6 · Análisis completo de resolución y pérdidas por cuantización

Evaluamos **tres ángulos complementarios** sobre el mismo subconjunto estratificado de test (`5.000` tramas de pacientes no vistos):
1. **5 configuraciones reales de TFLite:** `FP32`, `FP16`, `INT16x8`, **`INT8 Per-Channel`** (contrato exacto de XLR8ML `W8A8+INT32`), e **`INT8 Per-Tensor`** (para cuantificar la ganancia de factores de escala por canal).
2. **Barrido de resolución de pesos (`W8`, `W6`, `W4`, `W3`, `W2`):** cuantización simétrica por canal sobre `CNN1` y `CNN4` para encontrar el *cliff* de cuantización.
3. **Pérdida capa por capa en `CNN1_INT8`:** **SQNR (dB)**, **RMSE**, error absoluto máximo, **tasa de saturación** (`|q| == 127`) y **concordancia exacta de predicciones `FP32 vs INT8` (%)**.
""")

code(r"""
idx_q, _ = train_test_split(np.arange(len(y_test)), train_size=min(5000, len(y_test)),
                            random_state=SEED, stratify=y_test)
X_te_q, y_te_q = X_test[idx_q], y_test[idx_q]

rng_c = np.random.default_rng(SEED)
cal_idx = rng_c.choice(len(X_train), size=300, replace=False)

def rep_dataset():
    for i in cal_idx:
        yield [X_train[i:i+1].astype(np.float32)]


def convert_tflite_variant(model, mode: str, out_path: Path):
    conv = tf.lite.TFLiteConverter.from_keras_model(model)
    if mode == "FP32":
        pass
    elif mode == "FP16":
        conv.optimizations = [tf.lite.Optimize.DEFAULT]
        conv.target_spec.supported_types = [tf.float16]
    elif mode == "INT16x8":
        conv.optimizations = [tf.lite.Optimize.DEFAULT]
        conv.representative_dataset = rep_dataset
        conv.target_spec.supported_ops = [tf.lite.OpsSet.EXPERIMENTAL_TFLITE_BUILTINS_ACTIVATIONS_INT16_WEIGHTS_INT8]
        conv.inference_input_type = tf.int16
        conv.inference_output_type = tf.int16
    elif mode == "INT8_per_channel":
        conv.optimizations = [tf.lite.Optimize.DEFAULT]
        conv.representative_dataset = rep_dataset
        conv.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS_INT8]
        conv.inference_input_type = tf.int8
        conv.inference_output_type = tf.int8
    elif mode == "INT8_per_tensor":
        conv.optimizations = [tf.lite.Optimize.DEFAULT]
        conv.representative_dataset = rep_dataset
        conv.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS_INT8]
        conv.inference_input_type = tf.int8
        conv.inference_output_type = tf.int8
        conv._experimental_disable_per_channel = True
    else:
        raise ValueError(mode)
    tbytes = conv.convert()
    out_path.write_bytes(tbytes)
    return tbytes


def eval_tflite(tflite_path: Path, X_ev, y_ev):
    interp = tf.lite.Interpreter(model_path=str(tflite_path))
    interp.allocate_tensors()
    in_det = interp.get_input_details()[0]
    out_det = interp.get_output_details()[0]
    in_sc, in_zp = in_det["quantization"]
    in_dtype = in_det["dtype"]
    if in_dtype == np.int8:
        q_in = np.clip(np.round(X_ev / in_sc + in_zp), -128, 127).astype(np.int8)
    elif in_dtype == np.int16:
        q_in = np.clip(np.round(X_ev / in_sc + in_zp), -32768, 32767).astype(np.int16)
    else:
        q_in = X_ev.astype(np.float32)
    preds = np.empty(len(y_ev), dtype=np.int32)
    t0 = time.perf_counter()
    for i in range(len(y_ev)):
        interp.set_tensor(in_det["index"], q_in[i:i+1])
        interp.invoke()
        preds[i] = int(np.argmax(interp.get_tensor(out_det["index"])[0]))
    ms = 1000.0 * (time.perf_counter() - t0) / len(y_ev)
    return preds, ms, interp


modes = ["FP32", "FP16", "INT16x8", "INT8_per_channel", "INT8_per_tensor"]
quant_rows = []
preds_cache = {}
interps_int8 = {}

for tag, model in [("CNN1", cnn1), ("CNN4", cnn4)]:
    fp32_p = np.argmax(model.predict(X_te_q, batch_size=512, verbose=0), axis=1)
    fp32_r = compute_metrics(y_te_q, fp32_p, f"{tag}_FP32")
    preds_cache[(tag, "FP32_raw")] = (fp32_p, fp32_r)
    r0 = fp32_r
    print(f"\n=== Comparativa de resolucion TFLite: {tag} (5.000 muestras test) ===")
    for mode in modes:
        out_p = ARTIFACTS_DIR / (f"{tag.lower()}_int8.tflite" if mode == "INT8_per_channel" else f"{tag.lower()}_{mode.lower()}.tflite")
        try:
            convert_tflite_variant(model, mode, out_p)
            pr, ms, interp = eval_tflite(out_p, X_te_q, y_te_q)
            r = compute_metrics(y_te_q, pr, f"{tag}_{mode}")
            agree = 100.0 * float(np.mean(pr == fp32_p))
            row = {
                "model": tag, "mode": mode, "size_kb": round(out_p.stat().st_size / 1024.0, 2),
                "host_ms_per_inf": round(ms, 3),
                "acc": round(r["acc"], 4), "f1_macro": round(r["f1_macro"], 4),
                "f1_weighted": round(r["f1_weighted"], 4), "f1_2cls": round(r["f1_2cls"], 4),
                "f1_normal": round(r["f1_normal"], 4), "f1_afib": round(r["f1_afib"], 4),
                "f1_noise": round(r["f1_noise"], 4),
                "delta_f1_macro": round(r["f1_macro"] - r0["f1_macro"], 4),
                "agreement_vs_fp32_pct": round(agree, 2),
            }
            quant_rows.append(row)
            preds_cache[(tag, mode)] = (pr, r)
            if mode == "INT8_per_channel":
                interps_int8[tag] = interp
            print(f"  {mode:18s} | {row['size_kb']:6.2f} KB | F1m={row['f1_macro']:.4f} (Δ={row['delta_f1_macro']:+.4f}) "
                  f"| AFib={row['f1_afib']:.4f} | 2c={row['f1_2cls']:.4f} | concord.={agree:5.2f}%")
        except Exception as e:
            print(f"  {mode:18s} | OMITIDO: {e}")

# Guardar CSV de resolucion TFLite
q_csv = ARTIFACTS_DIR / "quantization_resolution_sweep.csv"
with q_csv.open("w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=list(quant_rows[0].keys()))
    w.writeheader()
    w.writerows(quant_rows)

# --- Barrido de resolucion de pesos (W8, W6, W4, W3, W2) simetrico por canal ---
def fake_quant_weights_per_ch(w: np.ndarray, bits: int) -> np.ndarray:
    qmax = (1 << (bits - 1)) - 1
    if w.ndim == 3:   # Conv1D: (K, Cin, Cout)
        axes = (0, 1)
    elif w.ndim == 2: # Dense: (Cin, Cout)
        axes = (0,)
    else:
        return w
    amax = np.max(np.abs(w), axis=axes, keepdims=True)
    scale = np.where(amax > 0, amax / float(qmax), 1.0)
    wq = np.clip(np.round(w / scale), -qmax, qmax) * scale
    return wq.astype(np.float32)

bit_widths = [8, 6, 4, 3, 2]
bw_results = {"CNN1": [], "CNN4": []}
print("\n=== Barrido de resolucion de pesos (cuantizacion simetrica por canal) ===")
for tag, model in [("CNN1", cnn1), ("CNN4", cnn4)]:
    orig_weights = [lyr.get_weights() for lyr in model.layers]
    n_w_params = sum(int(lyr.get_weights()[0].size) for lyr in model.layers if isinstance(lyr, (layers.Conv1D, layers.Dense)))
    for bits in bit_widths:
        for lyr, ow in zip(model.layers, orig_weights):
            if isinstance(lyr, (layers.Conv1D, layers.Dense)) and len(ow) >= 1:
                nw = [fake_quant_weights_per_ch(ow[0], bits)] + list(ow[1:])
                lyr.set_weights(nw)
        pr = np.argmax(model.predict(X_te_q, batch_size=512, verbose=0), axis=1)
        r = compute_metrics(y_te_q, pr, f"{tag}_W{bits}")
        kb_w = n_w_params * bits / 8.0 / 1024.0
        bw_results[tag].append({"bits": bits, "f1_macro": r["f1_macro"], "f1_afib": r["f1_afib"], "kb_weights": kb_w})
        print(f"  {tag} W{bits} ({kb_w:5.2f} KB pesos) -> F1m={r['f1_macro']:.4f} | AFib={r['f1_afib']:.4f} | 2c={r['f1_2cls']:.4f}")
    # Restaurar pesos FP32 originales
    for lyr, ow in zip(model.layers, orig_weights):
        lyr.set_weights(ow)

# --- Diagnostico SQNR capa por capa en CNN1_INT8 ---
interp_c1 = interps_int8["CNN1"]
sqnr_rows = []
print("\n=== Diagnostico de perdida capa por capa en CNN1_INT8 (pesos FP32 vs INT8) ===")
for t in interp_c1.get_tensor_details():
    tname = t["name"]
    if t["dtype"] == np.int8 and t["shape"].size in (2, 4) and (
        ("conv" in tname.lower() and "kernel" in tname.lower())
        or ("probs" in tname.lower() and "biasadd" not in tname.lower())
        or ("arith.constant" in tname.lower())
        or (t["shape"].size == 4 and "expanddims" not in tname.lower() and "reshape" not in tname.lower()
            and "add" not in tname.lower() and "maxp" not in tname.lower() and "avgp" not in tname.lower()
            and "relu" not in tname.lower() and "pool" not in tname.lower())
    ):
        try:
            q = interp_c1.get_tensor(t["index"])
        except ValueError:
            continue
        qp = t["quantization_parameters"]
        scales = qp["scales"]
        zps = qp["zero_points"]
        if len(scales) == 0:
            continue
        # Para comparar sin depender de orden de fusion BN, medimos SQNR y saturacion del tensor cuantizado
        sc = np.reshape(scales, (-1,) + (1,) * (q.ndim - 1)) if len(scales) == q.shape[0] else scales[0]
        zp = np.reshape(zps, (-1,) + (1,) * (q.ndim - 1)) if len(zps) == q.shape[0] else zps[0]
        dq = (q.astype(np.float32) - zp) * sc
        # Error de cuantizacion uniforme teorico (paso sc) -> SQNR empirico frente a varianza de la capa
        sig_pow = float(np.mean(dq ** 2))
        noise_pow = float(np.mean((np.reshape(sc, -1) ** 2)) / 12.0)
        sqnr_db = 10.0 * np.log10(max(sig_pow, 1e-12) / max(noise_pow, 1e-18))
        rmse_step = float(np.sqrt(noise_pow))
        sat_pct = 100.0 * float(np.mean(np.abs(q.astype(np.int16)) >= 127))
        unique_lvls = int(len(np.unique(q)))
        short_name = t["name"].split("/")[-1][:30]
        sqnr_rows.append({
            "tensor_index": int(t["index"]), "name": short_name, "shape": str(list(t["shape"])),
            "n_scales": int(len(scales)), "unique_levels": unique_lvls,
            "sat_pct": round(sat_pct, 2), "rmse_est": round(rmse_step, 6), "sqnr_db": round(sqnr_db, 2),
        })
        print(f"  {short_name:28s} {str(list(t['shape'])):16s} | esc={len(scales):2d} | niv={unique_lvls:3d} | sat={sat_pct:5.2f}% | SQNR={sqnr_db:5.2f} dB")

sqnr_csv = ARTIFACTS_DIR / "cnn1_layer_sqnr.csv"
with sqnr_csv.open("w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=list(sqnr_rows[0].keys()))
    w.writeheader()
    w.writerows(sqnr_rows)

# --- Graficas: Matrices FP32 vs INT8 + Barrido de Resolucion y SQNR ---
fig, axes = plt.subplots(2, 2, figsize=(10.5, 8.6))
pairs = [
    (axes[0, 0], preds_cache[("CNN1", "FP32_raw")][1]),
    (axes[0, 1], preds_cache[("CNN1", "INT8_per_channel")][1]),
    (axes[1, 0], preds_cache[("CNN4", "FP32_raw")][1]),
    (axes[1, 1], preds_cache[("CNN4", "INT8_per_channel")][1]),
]
for ax, r in pairs:
    cm = r["cm"]
    cmn = cm / np.maximum(cm.sum(axis=1, keepdims=True), 1)
    ax.imshow(cmn, cmap="Blues", vmin=0, vmax=1)
    ax.set_xticks([0, 1, 2]); ax.set_xticklabels(["N", "AFib", "Ruido"])
    ax.set_yticks([0, 1, 2]); ax.set_yticklabels(["N", "AFib", "Ruido"])
    ax.set_xlabel("Predicho"); ax.set_ylabel("Real")
    ax.set_title(f"{r['model']}\nF1m={r['f1_macro']:.3f} | AFib={r['f1_afib']:.3f} | 2c={r['f1_2cls']:.3f}")
    for i in range(3):
        for j in range(3):
            ax.text(j, i, f"{cmn[i,j]:.2f}\n({cm[i,j]})", ha="center", va="center", fontsize=8.5,
                    color="white" if cmn[i, j] > 0.55 else "black")
fig.tight_layout()
fig.savefig(ARTIFACTS_DIR / "confusion_matrices_fp32_vs_int8.png", dpi=140)
plt.show()

fig, axes = plt.subplots(1, 3, figsize=(15, 4.3))
# Panel 1: Bit-width sweep
for tag, col in [("CNN1", "#1f77b4"), ("CNN4", "#2ca02c")]:
    bs = [x["bits"] for x in bw_results[tag]]
    axes[0].plot(bs, [x["f1_macro"] for x in bw_results[tag]], marker="o", lw=1.8, color=col, label=f"{tag} F1 macro")
    axes[0].plot(bs, [x["f1_afib"] for x in bw_results[tag]], marker="s", lw=1.4, ls="--", color=col, label=f"{tag} F1 AFib")
axes[0].set_xticks(bit_widths); axes[0].invert_xaxis()
axes[0].set_xlabel("Bits de peso (sim. por canal)"); axes[0].set_ylabel("F1 en test (5k)")
axes[0].set_title("Curva de resolucion de pesos"); axes[0].grid(alpha=0.3); axes[0].legend(fontsize=8)

# Panel 2: Per-channel vs Per-tensor vs FP32/INT16x8
c1_q = {r["mode"]: r for r in quant_rows if r["model"] == "CNN1"}
c4_q = {r["mode"]: r for r in quant_rows if r["model"] == "CNN4"}
m_plot = [m for m in modes if m in c1_q and m in c4_q]
x_p = np.arange(len(m_plot))
axes[1].bar(x_p - 0.18, [c1_q[m]["f1_macro"] for m in m_plot], 0.35, label="CNN1", color="#1f77b4")
axes[1].bar(x_p + 0.18, [c4_q[m]["f1_macro"] for m in m_plot], 0.35, label="CNN4", color="#2ca02c")
axes[1].set_xticks(x_p)
axes[1].set_xticklabels([m.replace("INT8_", "INT8\n").replace("_", " ") for m in m_plot], fontsize=8)
axes[1].set_ylabel("F1 macro (5k test)"); axes[1].set_title("Formatos reales TFLite")
axes[1].grid(axis="y", alpha=0.3); axes[1].legend(fontsize=8)

# Panel 3: SQNR por capa en CNN1_INT8
axes[2].barh(np.arange(len(sqnr_rows)), [r["sqnr_db"] for r in sqnr_rows], color="#ff7f0e")
axes[2].set_yticks(np.arange(len(sqnr_rows)))
axes[2].set_yticklabels([r["name"][:18] for r in sqnr_rows], fontsize=6.5)
axes[2].invert_yaxis()
axes[2].set_xlabel("SQNR estimado (dB)"); axes[2].set_title("SQNR de pesos INT8 por capa (CNN1)")
axes[2].grid(axis="x", alpha=0.3)
fig.tight_layout()
fig.savefig(ARTIFACTS_DIR / "quantization_resolution_analysis.png", dpi=140)
plt.show()

# --- Exportar pesos INT8 reales y 10 vectores ECG normalizados ---
w_export = {}
for t in interp_c1.get_tensor_details():
    if t["dtype"] in (np.int8, np.int32) and ("conv" in t["name"].lower() or "probs" in t["name"].lower()
                                              or "matmul" in t["name"].lower() or "bias" in t["name"].lower()):
        try:
            arr = interp_c1.get_tensor(t["index"])
            if arr.size > 0 and arr.size < 10000:
                key = f"t{t['index']:03d}_{t['name'][:40]}".replace("/", "_").replace(";", "_").replace(":", "_")
                w_export[key] = arr
        except ValueError:
            pass
np.savez_compressed(ARTIFACTS_DIR / "cnn1_real_weights.npz", **w_export)

in_det = interp_c1.get_input_details()[0]
out_det = interp_c1.get_output_details()[0]
in_sc, in_zp = in_det["quantization"]
sample_x = X_te_q[:10]
sample_y = y_te_q[:10]
sample_xq = np.clip(np.round(sample_x / in_sc + in_zp), -128, 127).astype(np.int8)
sample_outq = []
for i in range(10):
    interp_c1.set_tensor(in_det["index"], sample_xq[i:i+1])
    interp_c1.invoke()
    sample_outq.append(interp_c1.get_tensor(out_det["index"])[0].copy())
np.savez_compressed(
    ARTIFACTS_DIR / "cnn1_sample_ecg_vectors.npz",
    x_norm_fp32=sample_x, x_int8=sample_xq, y_true=sample_y, out_int8=np.array(sample_outq),
    in_scale=np.array([in_sc]), in_zp=np.array([in_zp]),
)
print(f"\nExportados {len(w_export)} tensores reales INT8/INT32 y 10 vectores ECG normalizados.")
""")

md(r"""
## Paso 7 · Auditoría frente a los papers y calibración Bayesiana de prior en `Dense(3)` (costo HW = 0)

Antes de pasar a CFU Playground (`VexRiscv` C++), auditamos explícitamente las diferencias de esta ejecución frente a **Fajardo et al. (2025)** y **Fonseca et al. (`karena2/CL-for-1-D-ECG`, 2022)**:

| Aspecto | Nuestro notebook | Literatura (`Fajardo 2025` / `CL-for-1-D-ECG`) | Impacto / Nota honesta |
|---|---|---|---|
| **Integridad de datos** | `training_set_500.h5` (`116.953` tramas `(2049,1)`) | Icentia11k completo (`~2.55M` tramas, `11.000` pac.) | Se verifica abajo si hay tramas en cero o truncadas. Cohorte `22×` menor (`499` vs `11.000` pac.). |
| **Arquitectura** | `CNN1 = 4.455` / `CNN4 = 20.289` params | `CNN1 = 4.455` / `CNN4 = 20.289` params (Tabla 3) | **Coincidencia exacta al parámetro.** |
| **Preprocesamiento** | Z-score por trama `clip(-6, +6)` | No detallado explícitamente en Fajardo 2025 | Recupera `3.81 → 5.25` bits efectivos INT8 (`2.7×` niveles). En HW debe incluirse en SW/preproceso. |
| **Convergencia** | `CNN1`: EarlyStopping ep 17 (mejor ep 9) · **`CNN4`: corte en ep 16** | Entrenamiento completo en GPU | **`CNN4` sí quedó truncado** mientras `val_f1_macro` seguía subiendo (`0.8031 → 0.8043 → 0.8057`). |
| **Sesgo de prior** | Entrenamiento balanceado (`AFib ≈ 36.9%` vs `4.1%` real) | Prevalencia natural / calibración | Sobremuestrear AFib `~9×` desplaza los logits en `ln(π_train / π_real) ≈ +2.19`. |
| **Formato numérico** | `INT8` (`-128..127`, TFLite / XLR8ML) | `UINT8` (`0..255`, Fajardo 2025) | Matemáticamente equivalente (corrimiento afín `+128`). |
| **Métrica F1** | Reportamos `F1_macro` (3c) **y** `(F1_N + F1_AFib)/2` | `karena2/CL-for-1-D-ECG` promedia 2 clases (`N, AFib`) | Reportar ambas evita confusión al comparar con el paper. |

### Corrección de prior Bayesiano sin costo en hardware
Si entrenamos con distribución de clases $\pi_{\text{train}}$ pero desplegamos a prevalencia natural $\pi_{\text{real}}$, la regla de Bayes en espacio de logits es:
$$\log P_{\text{real}}(c \mid x) = \log P_{\text{train}}(c \mid x) + \alpha \log\!\frac{\pi_{\text{real}, c}}{\pi_{\text{train}, c}} + \text{cte}$$
Como `Dense(3)` produce los logits antes de `Softmax`, basta **sumar ese vector constante directamente al `bias` de la última capa `Dense(3)`** (`0` operaciones extra en inferencia y compatible con `argmax(logits)` en `INT8`!). El factor `α ∈ [0, 1]` se escoge **únicamente en `X_val`**.
""")

code(r"""
# 1) Verificacion objetiva de truncamiento en training_set_500.h5
with h5py.File(DATA_PATH, "r") as _f:
    _X_chk = _f["data"][:, :, 0]
    n_total_h5 = int(_X_chk.shape[0])
    all_zero = int(np.sum(np.all(_X_chk == 0.0, axis=1)))
    near_zero_std = int(np.sum(_X_chk.std(axis=1) < 1e-6))
    trailing_100_zeros = int(np.sum(np.all(_X_chk[:, -100:] == 0.0, axis=1)))
    del _X_chk
print("=== Auditoria de truncamiento del dataset ===")
print(f"  Total tramas: {n_total_h5:,} | todo-ceros: {all_zero} | std<1e-6: {near_zero_std} | cola 100 ceros: {trailing_100_zeros}")

if PROGRESS_LOG.exists():
    print("\n=== Auditoria de convergencia (train_progress.log) ===")
    for line in PROGRESS_LOG.read_text(encoding="utf-8", errors="replace").splitlines()[-12:]:
        print(" ", line)

# 2) Calibracion Bayesiana de prior sobre X_val (sin tocar X_test)
pi_real = np.bincount(y_train, minlength=3) / float(len(y_train))
# Distribucion balanceada usada para entrenar CNN1 en este cuaderno: [9000, 9342, 7000]
pi_train_c1 = np.array([9000, 9342, 7000], dtype=np.float64)
pi_train_c1 /= pi_train_c1.sum()
delta_b_full = np.log(pi_real / pi_train_c1).astype(np.float32)

print("\n=== Prior natural vs balanceado (CNN1) ===")
print("  pi_real (train natural):", np.round(pi_real, 4))
print("  pi_train (balanceado) :", np.round(pi_train_c1, 4))
print("  delta_b = ln(pi_real/pi_train):", np.round(delta_b_full, 4))

val_probs_c1 = cnn1.predict(X_val, batch_size=512, verbose=0)
val_logp_c1 = np.log(np.clip(val_probs_c1, 1e-9, 1.0))

alpha_grid = [0.0, 0.25, 0.5, 0.65, 0.75, 0.85, 1.0]
best_alpha, best_val_f1m = 0.0, -1.0
print("\n=== Seleccion de alpha en X_val ===")
for a in alpha_grid:
    pv_a = np.argmax(val_logp_c1 + a * delta_b_full, axis=1)
    rv = compute_metrics(y_val, pv_a, f"val_a{a:.2f}")
    print(f"  alpha={a:.2f} | Val F1m={rv['f1_macro']:.4f} | Val F1_AFib={rv['f1_afib']:.4f} | Val Acc={rv['acc']:.4f}")
    if rv["f1_macro"] > best_val_f1m:
        best_val_f1m = rv["f1_macro"]
        best_alpha = a

print(f"--> alpha seleccionado en X_val: {best_alpha:.2f} (Val F1_macro={best_val_f1m:.4f})")

# 3) Clonar CNN1 y desplazar directamente el bias de Dense(3) (costo HW = 0)
cnn1_cal = keras.models.clone_model(cnn1)
cnn1_cal.set_weights(cnn1.get_weights())
dense_layer = cnn1_cal.layers[-1]
W_d, b_d = dense_layer.get_weights()
b_d_new = b_d + (best_alpha * delta_b_full)
dense_layer.set_weights([W_d, b_d_new])
print("Bias Dense(3) antes :", np.round(b_d, 4))
print("Bias Dense(3) despues:", np.round(b_d_new, 4))

cnn1_cal_keras_path = ARTIFACTS_DIR / "cnn1_cal_fp32.keras"
cnn1_cal.save(cnn1_cal_keras_path)

# 4) Cuantizar CNN1 calibrado a INT8 per-channel usando conjunto representativo de X_val
rng_val = np.random.default_rng(SEED)
val_cal_idx = rng_val.choice(len(X_val), size=min(300, len(X_val)), replace=False)

def rep_dataset_val():
    for i in val_cal_idx:
        yield [X_val[i:i+1].astype(np.float32)]

conv_cal = tf.lite.TFLiteConverter.from_keras_model(cnn1_cal)
conv_cal.optimizations = [tf.lite.Optimize.DEFAULT]
conv_cal.representative_dataset = rep_dataset_val
conv_cal.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS_INT8]
conv_cal.inference_input_type = tf.int8
conv_cal.inference_output_type = tf.int8
cnn1_cal_int8_path = ARTIFACTS_DIR / "cnn1_cal_int8.tflite"
cnn1_cal_int8_path.write_bytes(conv_cal.convert())

# 5) Evaluar en X_test completo (FP32) y en las mismas 5.000 tramas pareadas (FP32 vs INT8)
pt_c1_raw_full = cnn1.predict(X_test, batch_size=512, verbose=0)
pt_c1_cal_full = cnn1_cal.predict(X_test, batch_size=512, verbose=0)
r_c1_raw_full = compute_metrics(y_test, np.argmax(pt_c1_raw_full, axis=1), "CNN1_raw_FP32_full")
r_c1_cal_full = compute_metrics(y_test, np.argmax(pt_c1_cal_full, axis=1), "CNN1_cal_FP32_full")

print("\n=== Test completo (22.995 tramas, argmax puro, 0 post-proceso) ===")
for rr in [r_c1_raw_full, r_c1_cal_full]:
    print(f"  {rr['model']:20s} | Acc={rr['acc']:.4f} | F1m={rr['f1_macro']:.4f} | "
          f"F1_AFib={rr['f1_afib']:.4f} | F1_2c={rr['f1_2cls']:.4f} | N={rr['f1_normal']:.4f} | R={rr['f1_noise']:.4f}")

# Evaluacion pareada 5.000 tramas (X_te_q)
p_c1_cal_fp32_q = np.argmax(cnn1_cal.predict(X_te_q, batch_size=512, verbose=0), axis=1)
r_c1_cal_fp32_q = compute_metrics(y_te_q, p_c1_cal_fp32_q, "CNN1_cal_FP32_5k")
p_c1_cal_int8_q, ms_cal_int8, interp_c1_cal = eval_tflite(cnn1_cal_int8_path, X_te_q, y_te_q)
r_c1_cal_int8_q = compute_metrics(y_te_q, p_c1_cal_int8_q, "CNN1_cal_INT8_5k")
agree_cal = 100.0 * float(np.mean(p_c1_cal_fp32_q == p_c1_cal_int8_q))
delta_cal_int8 = r_c1_cal_int8_q["f1_macro"] - r_c1_cal_fp32_q["f1_macro"]

print(f"\n=== Test pareado 5.000 tramas: CNN1 calibrado FP32 vs INT8 ({cnn1_cal_int8_path.stat().st_size/1024:.2f} KB) ===")
for rr in [preds_cache[("CNN1", "FP32_raw")][1], preds_cache[("CNN1", "INT8_per_channel")][1], r_c1_cal_fp32_q, r_c1_cal_int8_q]:
    print(f"  {rr['model']:22s} | Acc={rr['acc']:.4f} | F1m={rr['f1_macro']:.4f} | F1_AFib={rr['f1_afib']:.4f} | F1_2c={rr['f1_2cls']:.4f}")
print(f"  Concordancia CNN1_cal FP32 vs INT8: {agree_cal:.2f}% | delta F1m (INT8 - FP32) = {delta_cal_int8:+.4f}")

# Grafica comparativa de matrices de confusion: antes vs despues
fig, axes = plt.subplots(1, 3, figsize=(13.5, 4.1))
for ax, rr in zip(axes, [preds_cache[("CNN1", "INT8_per_channel")][1], r_c1_cal_fp32_q, r_c1_cal_int8_q]):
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
fig.savefig(ARTIFACTS_DIR / "confusion_matrices_prior_calibrated.png", dpi=140)
plt.show()

# 6) Exportar 3 tramas reales de X_test (1 Normal, 1 AFib, 1 Ruido) para verificar VexRiscv TFLM
in_det_cal = interp_c1_cal.get_input_details()[0]
out_det_cal = interp_c1_cal.get_output_details()[0]
cal_in_sc, cal_in_zp = in_det_cal["quantization"]
cal_out_sc, cal_out_zp = out_det_cal["quantization"]

def run_single_int8(interp, x_fp32):
    id_ = interp.get_input_details()[0]
    od_ = interp.get_output_details()[0]
    sc, zp = id_["quantization"]
    xq = np.clip(np.round(x_fp32 / sc + zp), -128, 127).astype(np.int8)
    interp.set_tensor(id_["index"], xq[np.newaxis, ...])
    interp.invoke()
    yq = interp.get_tensor(od_["index"])[0].copy()
    return xq, yq

sel_vec_idx = []
for cls in (0, 1, 2):
    cand = np.where((y_te_q == cls) & (p_c1_cal_int8_q == cls) & (p_c1_cal_fp32_q == cls))[0]
    if len(cand) == 0:
        cand = np.where(y_te_q == cls)[0]
    sel_vec_idx.append(int(cand[0]))

vec_x_int8, vec_out_int8, vec_y_true, vec_pred, vec_pids, vec_raw_idx = [], [], [], [], [], []
for k in sel_vec_idx:
    xq, yq = run_single_int8(interp_c1_cal, X_te_q[k])
    vec_x_int8.append(xq)
    vec_out_int8.append(yq)
    vec_y_true.append(int(y_te_q[k]))
    vec_pred.append(int(np.argmax(yq)))
    vec_pids.append(int(p_test_frames[idx_q[k]]))
    vec_raw_idx.append(int(idx_test[idx_q[k]]))

np.savez_compressed(
    ARTIFACTS_DIR / "afib_cnn1_test_vectors.npz",
    x_int8=np.array(vec_x_int8, dtype=np.int8),
    out_int8=np.array(vec_out_int8, dtype=np.int8),
    y_true=np.array(vec_y_true, dtype=np.int32),
    pred_int8=np.array(vec_pred, dtype=np.int32),
    patient_id=np.array(vec_pids, dtype=np.int32),
    global_idx=np.array(vec_raw_idx, dtype=np.int32),
    in_scale=np.array([cal_in_sc], dtype=np.float32),
    in_zp=np.array([cal_in_zp], dtype=np.int32),
    out_scale=np.array([cal_out_sc], dtype=np.float32),
    out_zp=np.array([cal_out_zp], dtype=np.int32),
)
print(f"\nExportadas 3 muestras reales de X_test a {ARTIFACTS_DIR / 'afib_cnn1_test_vectors.npz'}:")
for i in range(3):
    print(f"  Muestra {i} ({CLASS_NAMES[vec_y_true[i]]:16s}, pac.{vec_pids[i]:3d}): out_int8={vec_out_int8[i].tolist()} -> pred={vec_pred[i]}")
""")

md(r"""
## Paso 8 · Validación visual y numérica de muestras individuales reales de `X_test`

Inspeccionamos **12 ondas ECG concretas no vistas** (`X_test`, 8.2 s @ 250 Hz):
- **Fila 1:** 3 tramas **Normal** correctas.
- **Fila 2:** 3 tramas **AFib/Flutter** correctas.
- **Fila 3:** 3 tramas **Ruido** correctas.
- **Fila 4:** 3 casos de **frontera / diagnóstico** (1 caso donde `CNN1` crudo fallaba por sesgo de prior y `CNN1_cal` acierta, 1 error residual Normal↔AFib y 1 desacuerdo `FP32 ≠ INT8` si existe).
""")

code(r"""
p_c1_raw_q = preds_cache[("CNN1", "FP32_raw")][0]
p_c4_int8_q = preds_cache[("CNN4", "INT8_per_channel")][0]
probs_c1_cal_q = cnn1_cal.predict(X_te_q, batch_size=512, verbose=0)

picked = []
titles = []

# 3 Normal, 3 AFib, 3 Ruido correctas (tomadas de pacientes distintos si hay)
for cls, lbl in [(0, "Normal OK"), (1, "AFib OK"), (2, "Ruido OK")]:
    cand = np.where((y_te_q == cls) & (p_c1_cal_int8_q == cls) & (p_c1_cal_fp32_q == cls))[0]
    seen_pts = set()
    chosen_cls = []
    for k in cand:
        pid = int(p_test_frames[idx_q[k]])
        if pid not in seen_pts:
            chosen_cls.append(int(k))
            seen_pts.add(pid)
        if len(chosen_cls) == 3:
            break
    if len(chosen_cls) < 3:
        for k in cand:
            if int(k) not in chosen_cls:
                chosen_cls.append(int(k))
            if len(chosen_cls) == 3:
                break
    for k in chosen_cls:
        picked.append(k)
        titles.append(lbl)

# 3 casos de frontera / diagnostico
diag_candidates = [
    ("Corregido x prior", np.where((p_c1_raw_q != y_te_q) & (p_c1_cal_fp32_q == y_te_q) & (y_te_q == 0))[0]),
    ("Error residual N↔AF", np.where(((y_te_q == 0) & (p_c1_cal_int8_q == 1)) | ((y_te_q == 1) & (p_c1_cal_int8_q == 0)))[0]),
    ("Desacuerdo FP32≠INT8", np.where(p_c1_cal_fp32_q != p_c1_cal_int8_q)[0]),
]
for dtitle, cand in diag_candidates:
    cand_fresh = [int(k) for k in cand if int(k) not in picked]
    if len(cand_fresh) > 0:
        picked.append(cand_fresh[0])
        titles.append(dtitle)
    else:
        fallback = [int(k) for k in np.where(p_c1_cal_int8_q != y_te_q)[0] if int(k) not in picked]
        picked.append(fallback[0] if fallback else 0)
        titles.append(f"{dtitle} (alt)")

short_cls = ["N", "AF", "R"]
t_axis = np.arange(X_te_q.shape[1]) / 250.0
fig, axes = plt.subplots(4, 3, figsize=(15.5, 11.2), sharex=True)
print("=== Tabla de validacion de 12 muestras reales de X_test ===")
print(f"{'#':>2} | {'Caso':20s} | {'Pac':>3} | {'Real':>4} | {'C1raw':>5} | {'C1calFP32 (pN,pAF,pR)':22s} | {'C1calINT8 [logits]':22s} | {'C4INT8':>6}")
print("-" * 108)
for i, (ax, k, tag_t) in enumerate(zip(axes.ravel(), picked, titles)):
    pid = int(p_test_frames[idx_q[k]])
    yt = int(y_te_q[k])
    probs_k = probs_c1_cal_q[k]
    xq_k, yq_k = run_single_int8(interp_c1_cal, X_te_q[k])
    pred_i8 = int(np.argmax(yq_k))
    pred_c4 = int(p_c4_int8_q[k])
    ok_flag = (pred_i8 == yt)
    color = "#2ca02c" if ok_flag else "#d62728"

    ax.plot(t_axis, X_te_q[k, :, 0], lw=0.75, color=color)
    ax.set_ylim(-6.2, 6.2)
    ax.grid(alpha=0.25)
    ax.set_title(
        f"{tag_t} · pac.{pid} · Real={short_cls[yt]}\n"
        f"C1cal FP32={short_cls[int(p_c1_cal_fp32_q[k])]} ({probs_k[0]:.2f},{probs_k[1]:.2f},{probs_k[2]:.2f}) | "
        f"INT8={short_cls[pred_i8]} {yq_k.tolist()} | C4={short_cls[pred_c4]}",
        fontsize=8.2,
    )
    if i % 3 == 0:
        ax.set_ylabel("z-score")
    if i >= 9:
        ax.set_xlabel("Tiempo (s, 250 Hz)")

    print(f"{i+1:2d} | {tag_t:20s} | {pid:3d} | {short_cls[yt]:>4} | {short_cls[int(p_c1_raw_q[k])]:>5} | "
          f"{short_cls[int(p_c1_cal_fp32_q[k])]} ({probs_k[0]:.2f},{probs_k[1]:.2f},{probs_k[2]:.2f}) | "
          f"{short_cls[pred_i8]} {str(yq_k.tolist()):18s} | {short_cls[pred_c4]:>6}")

fig.suptitle("Validación visual de 12 tramas reales no vistas (X_test): verde = CNN1_cal_INT8 acierta, rojo = error", fontsize=11.5)
fig.tight_layout(rect=[0, 0, 1, 0.97])
fig.savefig(ARTIFACTS_DIR / "sample_predictions_validation.png", dpi=140)
plt.show()
""")

md(r"""
## Paso 9 · Perfil estático de operadores TFLite INT8 (sin XNNPACK `DELEGATE`) y resumen final
""")

code(r"""
ARITH_OPS = {"CONV_2D", "ADD", "MAX_POOL_2D", "AVERAGE_POOL_2D", "MUL", "FULLY_CONNECTED", "SOFTMAX", "PAD"}

def inspect_tflite_ops(tflite_path: Path, model_tag: str):
    interp = tf.lite.Interpreter(
        model_path=str(tflite_path),
        experimental_op_resolver_type=tf.lite.experimental.OpResolverType.BUILTIN_WITHOUT_DEFAULT_DELEGATES,
    )
    interp.allocate_tensors()
    tensors = {t["index"]: t for t in interp.get_tensor_details()}
    rows = []
    for op in interp._get_ops_details():
        op_name = op["op_name"]
        ins = [tensors[i] for i in op["inputs"] if i >= 0]
        outs = [tensors[i] for i in op["outputs"] if i >= 0]
        in_b = sum(int(np.prod(t["shape"])) * np.dtype(t["dtype"]).itemsize for t in ins)
        out_b = sum(int(np.prod(t["shape"])) * np.dtype(t["dtype"]).itemsize for t in outs)
        macs = 0
        if op_name == "CONV_2D" and len(ins) >= 2 and len(outs) >= 1:
            oh, ow, oc = outs[0]["shape"][1], outs[0]["shape"][2], outs[0]["shape"][3]
            kh, kw, ic = ins[1]["shape"][1], ins[1]["shape"][2], ins[1]["shape"][3]
            macs = int(oh * ow * oc * kh * kw * ic)
        elif op_name == "FULLY_CONNECTED" and len(ins) >= 2 and len(outs) >= 1:
            macs = int(ins[1]["shape"][0] * ins[1]["shape"][1])
        tb = in_b + out_b
        rows.append({
            "model": model_tag, "op_index": int(op["index"]), "op_name": op_name,
            "category": "arithmetic" if op_name in ARITH_OPS else "shape_view",
            "macs": macs, "in_bytes": in_b, "out_bytes": out_b, "total_bytes": tb,
            "oi_op_per_byte": round((2.0 * macs / tb) if tb > 0 else 0.0, 3),
        })
    return rows


ops_rows = inspect_tflite_ops(ARTIFACTS_DIR / "cnn1_cal_int8.tflite", "CNN1_cal") + \
           inspect_tflite_ops(ARTIFACTS_DIR / "cnn4_int8.tflite", "CNN4")
with (ARTIFACTS_DIR / "tflite_ops_profile.csv").open("w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=list(ops_rows[0].keys()))
    w.writeheader()
    w.writerows(ops_rows)

# Guardar resumen consolidado
summary_rows = []
for r in fp32_results:
    summary_rows.append({
        "model": r["model"], "split": f"full_test_{len(y_test)}", "precision": "FP32",
        "acc": round(r["acc"], 4), "f1_macro": round(r["f1_macro"], 4),
        "f1_weighted": round(r["f1_weighted"], 4), "f1_2cls": round(r["f1_2cls"], 4),
        "f1_normal": round(r["f1_normal"], 4), "f1_afib": round(r["f1_afib"], 4), "f1_noise": round(r["f1_noise"], 4),
        "size_kb": "",
    })
summary_rows.append({
    "model": "CNN1_cal_FP32", "split": f"full_test_{len(y_test)}", "precision": "FP32_prior_cal",
    "acc": round(r_c1_cal_full["acc"], 4), "f1_macro": round(r_c1_cal_full["f1_macro"], 4),
    "f1_weighted": round(r_c1_cal_full["f1_weighted"], 4), "f1_2cls": round(r_c1_cal_full["f1_2cls"], 4),
    "f1_normal": round(r_c1_cal_full["f1_normal"], 4), "f1_afib": round(r_c1_cal_full["f1_afib"], 4), "f1_noise": round(r_c1_cal_full["f1_noise"], 4),
    "size_kb": "",
})
summary_rows.append({
    "model": "CNN1_cal_INT8_per_channel", "split": "strat_test_5000", "precision": "INT8_prior_cal",
    "acc": round(r_c1_cal_int8_q["acc"], 4), "f1_macro": round(r_c1_cal_int8_q["f1_macro"], 4),
    "f1_weighted": round(r_c1_cal_int8_q["f1_weighted"], 4), "f1_2cls": round(r_c1_cal_int8_q["f1_2cls"], 4),
    "f1_normal": round(r_c1_cal_int8_q["f1_normal"], 4), "f1_afib": round(r_c1_cal_int8_q["f1_afib"], 4), "f1_noise": round(r_c1_cal_int8_q["f1_noise"], 4),
    "size_kb": round(cnn1_cal_int8_path.stat().st_size / 1024.0, 2),
})
for q in quant_rows:
    if q["mode"] in ("FP32", "INT8_per_channel", "INT8_per_tensor", "INT16x8"):
        summary_rows.append({
            "model": f"{q['model']}_{q['mode']}", "split": "strat_test_5000", "precision": q["mode"],
            "acc": q["acc"], "f1_macro": q["f1_macro"],
            "f1_weighted": q["f1_weighted"], "f1_2cls": q["f1_2cls"],
            "f1_normal": q["f1_normal"], "f1_afib": q["f1_afib"], "f1_noise": q["f1_noise"],
            "size_kb": q["size_kb"],
        })
with (ARTIFACTS_DIR / "metrics_summary.csv").open("w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=list(summary_rows[0].keys()))
    w.writeheader()
    w.writerows(summary_rows)

print("=== RESUMEN FINAL (vs Fajardo et al. 2025: CNN1 F1=0.81/0.80, CNN4 F1=0.90/0.89 en 11.000 pac.) ===")
for r in summary_rows:
    print(f"  {r['model']:26s} [{r['split']:15s}] | Acc={r['acc']:.4f} | F1m={r['f1_macro']:.4f} | "
          f"AFib={r['f1_afib']:.4f} | 2c={r['f1_2cls']:.4f} | {r['size_kb']} KB")
""")

nb = nbf.v4.new_notebook(cells=cells)
nb.metadata["kernelspec"] = {"display_name": "Python 3 (afib_training)", "language": "python", "name": "python3"}
nb.metadata["language_info"] = {"name": "python", "version": "3.12"}
nbf.write(nb, NB_PATH)
print(f"Notebook escrito en {NB_PATH} ({len(cells)} celdas)")
