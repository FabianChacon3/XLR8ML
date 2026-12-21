# Entrenamiento, Auditoría, Calibración Bayesiana y Cuantización `FP32 → INT8` (`ECG-AFib`)

Cuaderno ejecutado paso a paso en español ([`afib_1d_training_and_quantization.ipynb`](afib_1d_training_and_quantization.ipynb)) sobre **`C:\Users\Fabia\Downloads\training_set_500.h5`** (`116.953` tramas `(2049, 1)`, `499` pacientes, `60` con AFib/Flutter).

## Auditoría frente a la literatura y verificación de truncamiento
| Aspecto | Nuestro notebook | Literatura (`Fajardo 2025` / `CL-for-1-D-ECG`) | Resultado / Hallazgo |
|---|---|---|---|
| **Integridad HDF5** | `116.953` tramas `(2049,1)` | Icentia11k (`~2.55M` tramas, `11.000` pac.) | **No truncado** (`1` trama todo-ceros, `1` con `std<1e-6`, `89` con cola de 100 ceros). Cohorte `22×` menor (`499` vs `11.000` pac.). |
| **Arquitectura** | `CNN1 = 4.455` / `CNN4 = 20.289` params | `CNN1 = 4.455` / `CNN4 = 20.289` params (Tabla 3) | **Coincidencia exacta al parámetro.** |
| **Preprocesamiento** | Z-score por trama `[-6, +6]` | No detallado explícitamente en Fajardo 2025 | Recupera **`3.81 → 5.25` bits efectivos INT8** (`14 → 38` niveles, `2.7×`). En HW debe ejecutarse en SW/preproceso. |
| **Convergencia** | `CNN1`: EarlyStopping ep 17 (mejor ep 9) · **`CNN4`: corte en ep 16** | Entrenamiento completo en GPU | **`CNN4` sí se detuvo en el tope de 16 épocas** mientras `val_f1_macro` seguía subiendo (`0.8031 → 0.8043 → 0.8057`). |
| **Sesgo de prior** | Entrenamiento balanceado (`AFib ≈ 36.9%` vs `4.1%` real) | Prevalencia natural / calibración | Desplaza los logits en `ln(π_train / π_real) ≈ +2.19`. Corregido con **ajuste de bias en `Dense(3)` (`0` costo HW)**. |
| **Formato numérico** | `INT8` (`-128..127`, TFLite / XLR8ML) | `UINT8` (`0..255`, Fajardo 2025) | Matemáticamente equivalente (corrimiento afín `+128`). |
| **Métrica F1** | `F1_macro` (3c) **y** `(F1_N + F1_AFib)/2` | `karena2/CL-for-1-D-ECG` usa 2 clases (`N, AFib`) | Ambas se reportan explícitamente. |

## 1. Resultados en Test (`22.995` tramas no vistas, prevalencia natural, `argmax` puro)

| Modelo | Split / Precisión | Acc | F1 Macro (3c) | F1 Paper `(N+AFib)/2` | F1 Normal | F1 AFib | F1 Ruido |
|---|---|---:|---:|---:|---:|---:|---:|
| `CNN1_FP32` (crudo) | `22.995` test | `0.8452` | `0.7718` | `0.7321` | `0.8668` | `0.5974` *(Rec `0.896`, Pre `0.448`)* | `0.8513` |
| **`CNN1_cal_FP32`** *(`α=0.75` en `X_val`, bias `Dense(3)`)* | `22.995` test | **`0.8604`** | **`0.8114`** | **`0.7912`** | **`0.8788`** | **`0.7036`** | **`0.8518`** |
| `CNN4_FP32` (crudo, tope ep 16) | `22.995` test | `0.8861` | `0.7909` | `0.7384` | `0.9061` | `0.5708` | `0.8958` |
| `CNN4_conv_FP32` *(ep 23, EarlyStop ep 27)* | `22.995` test | `0.8864` | `0.7915` | `0.7392` | — | `0.5721` | — |
| **`CNN4_cal_FP32`** *(`α=0.50` en `X_val`, bias `Dense(3)`)* | `22.995` test | **`0.8908`** | **`0.7945`** | **`0.7436`** | — | **`0.5782`** | — |
| **`CNN4_cal_INT8`** *(desplegado en CFU, `101.22 KB`)* | `5.000` test | **`0.8928`** | **`0.8001`** | **`0.7509`** | — | **`0.5911`** | — *(`99.04 %` concordancia)* |

*Con `CNN4` convergida (`finish_cnn4_training.py`), calibración Bayesiana `α = 0.50` escogida en `X_val` y cuantización `INT8 per-channel` (`103.648` B), la concordancia `FP32 vs INT8` sube a **`99.04 %`** (`ΔF1_macro = +0.0046`, cero pérdida).* Ver [`artifacts/cnn4_confusion_matrices.png`](artifacts/cnn4_confusion_matrices.png) y [`artifacts/cnn4_convergence_summary.csv`](artifacts/cnn4_convergence_summary.csv).

*Con `α = 0.75` escogido **exclusivamente sobre `X_val`** (`delta_b = [0.4486, -2.1869, 0.3763]`, bias `Dense(3)` `[0.3003, -0.1459, -0.1727] → [0.6367, -1.7860, 0.1096]`), `CNN1` alcanza **`F1_macro = 0.8114`** sin posproceso ni umbral externo — alineado con Fajardo et al. (2025) (`0.81/0.80` en `11.000` pacientes).*

![Matrices de confusión tras calibración Bayesiana de prior](artifacts/confusion_matrices_prior_calibrated.png)

## 2. Resolución de cuantización y pérdidas `FP32 → INT8` (`5.000` test pareadas)

| Modelo | Formato TFLite | Tamaño (KB) | Acc | F1 Macro | `ΔF1m` vs FP32 | F1 AFib | F1 2c | Concordancia vs FP32 |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| `CNN1` (crudo) | `FP32` | `60.25` | `0.8450` | `0.7732` | `+0.0000` | `0.6036` | `0.7366` | `100.00 %` |
| `CNN1` (crudo) | `FP16` | `64.41` | — | `0.7706` | `−0.0026` | `0.5975` | `0.7329` | `99.80 %` |
| `CNN1` (crudo) | `INT16x8` | `58.88` | `0.8420` | `0.7708` | `−0.0025` | `0.6018` | `0.7338` | `99.34 %` |
| `CNN1` (crudo) | `INT8 per-channel` | `52.98` | `0.8250` | `0.7454` | `−0.0278` | `0.5501` | `0.6987` | `95.92 %` |
| `CNN1` (crudo) | `INT8 per-tensor` | `52.43` | `0.8238` | `0.7461` | `−0.0272` | `0.5568` | `0.7012` | `95.72 %` |
| **`CNN1_cal`** | **`FP32`** | — | **`0.8598`** | **`0.8112`** | `+0.0000` | **`0.7047`** | **`0.7924`** | `100.00 %` |
| **`CNN1_cal`** | **`INT8 per-channel` *(desplegado en CFU)*** | **`52.98`** | **`0.8506`** | **`0.7967`** | **`−0.0145`** | **`0.6758`** | **`0.7734`** | **`97.80 %`** |
| `CNN4` | `FP32` | `148.08` | `0.8882` | `0.7942` | `+0.0000` | `0.5768` | `0.7427` | `100.00 %` |
| `CNN4` | `INT16x8` | `111.45` | `0.8884` | `0.7950` | `+0.0009` | `0.5793` | `0.7438` | `99.86 %` |
| `CNN4` | **`INT8 per-channel`** | `101.20` | **`0.8892`** | **`0.7988`** | **`+0.0046`** | **`0.5905`** | **`0.7494`** | **`98.64 %`** |
| `CNN4` | `INT8 per-tensor` | `98.27` | `0.8884` | `0.7972` | `+0.0031` | `0.5875` | `0.7477` | `98.98 %` |

![Análisis de resolución de cuantización, formatos TFLite y SQNR](artifacts/quantization_resolution_analysis.png)

## 3. Validación visual de 12 muestras reales de `X_test`
![Validación de 12 muestras ECG reales de X_test](artifacts/sample_predictions_validation.png)

- **3 Normal OK** (`pac.217, 119, 98`), **3 AFib OK** (`pac.457, 337, 484`), **3 Ruido OK** (`pac.204, 488, 377`).
- **Caso #10 (`pac.98`, real Normal):** `CNN1` crudo fallaba (`AF`) por el sesgo de prior; **`CNN1_cal_FP32` (`0.74, 0.14, 0.12`) y `CNN1_cal_INT8` (`[39, -75, -92]`) corrigen a `N`** sin costo de hardware.
- **Caso #11 (`pac.25`, real Normal):** error residual `N→AF` en `CNN1_cal` (`[-125, 120, -123]`), que `CNN4_INT8` acierta (`N`).
- **Caso #12 (`pac.312`, real Normal):** ejemplo de frontera donde `FP32` (`0.50, 0.04, 0.46` → `N`) difiere de `INT8` (`[-29, -116, 17]` → `R`).

## Artefactos
- [`afib_1d_training_and_quantization.ipynb`](afib_1d_training_and_quantization.ipynb) — cuaderno ejecutado (20 celdas, salida 0).
- `artifacts/cnn1_cal_fp32.keras` y **`artifacts/cnn1_cal_int8.tflite`** (`54.256` bytes, exportado a CFU Playground).
- `artifacts/afib_cnn1_test_vectors.npz` (3 muestras reales `X_test`: Normal `pac.217`, AFib `pac.457`, Ruido `pac.204` + logits INT8 esperados).
- `artifacts/{cnn1,cnn4}_{fp32,fp16,int16x8,int8,int8_per_tensor}.tflite`
- `artifacts/{metrics_summary,quantization_resolution_sweep,cnn1_layer_sqnr,tflite_ops_profile}.csv`
- `artifacts/{confusion_matrices_prior_calibrated,sample_predictions_validation,quantization_resolution_analysis,input_resolution_normalization}.png`
