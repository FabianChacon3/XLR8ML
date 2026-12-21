# Paso 3 — Segunda arquitectura 1D (`HAR-1D-CNN`, UCI-HAR) y comparación entre 3 redes

Este experimento evalúa una **segunda familia de señales reales** (actividad humana con acelerómetro y giroscopio de 6 ejes, **UCI-HAR**) con una arquitectura distinta a las de ECG (**`K = 7, 5`**, **`C = 8 → 16`**, **`MaxPool` sin `Residual Add`**, y cabeza densa **`256 → 32 → 6`** donde `Xcfu dot4` tiene mucho más peso), además de validar fuera de dominio el modelo analítico del Paso 2 y consolidar la capacidad máxima de memoria del SoC.

> **Alcance honesto de la evidencia:**
> - **Medido en XSim (RTL conductual):** las `3` capas `Conv1D` (`K = 7, 5`, `0` errores bit a bit) y `4` muestras reales completadas en la ventana de `35 ms` (`Caminar`, `Subir_esc`, `Bajar_esc`, `Sentado`; `0` errores de logits frente a Python y `4/4` clases acertadas). Las otras `2` muestras (`De_pie`, `Acostado`) se validaron en Python (`HW INT8`) y en Renode (`VexRiscv`), pero quedaron fuera de la ventana de `35 ms` en XSim.
> - **Medido en Renode (`cfu-playground:latest`):** `HAR-1D-CNN` completa (`3,92M` ciclos, `pred_match = 6/6`, `exact_match = 0/6` por la misma pequeña diferencia de redondeo `±2–14 LSB` de TFLM que en las redes ECG).
> - **Proyección analítica:** los ciclos de `NEORV32` C puro completo (`5,03M`) y `XLR8ML` con **DMEM AutoTile** (`~173k` ciclos), además de las proyecciones equivalentes de `CNN4`.
> - **Pendiente:** mediciones físicas en la **Digilent Nexys A7-100T**.

> **Actualización posterior (21 dic. 2026):** las **6/6 muestras reales** de UCI-HAR se ejecutaron bit-exactas en XSim con **DMEM Auto-Tile v2 + `PRELOAD_FAST v2` + `VDMEM C=16`** (`0` errores de logits, `6/6` aciertos): `Conv1D = 26.349` (`5,07×`), `MaxPool HW = 1.986` (**`28,9×`** vs `57.356` SW) y el total E2E bajó a **`72.168` ciclos (`0,72 ms`, `3,61×` vs MMIO `260.186` y `−58,3 %` vs proyección antigua `~173k`)**. Ver [`afib_multichannel_autotile`](../afib_multichannel_autotile/README.md).

---

## 1. Almacenamiento máximo de nuestro diseño (`XLR8ML`)

| Nivel de memoria | Capacidad actual | Límite máximo hardware | Qué limita / cómo se amplía |
|---|---:|---:|---|
| **IMEM** (código + constantes) | **`64 KiB`** (`65.536 B`) | Potencias de 2 en BRAM | `NEORV32` `IMEM_SIZE` (`xlr8ml_nexys_top.vhd:114`). |
| **DMEM** (scratchpad compartida CPU/acel.) | **`64 KiB`** (`65.536 B`) | Hasta **`256 KiB`** prácticos | Ampliar `spad_addr` de `14 → 16` bits (`xlr8ml_nexys_top.vhd:73,115`). |
| **BRAM de pesos dentro de `Conv1D`** | **`4 KiB`** (`1.024` palabras) | **`4 KiB` por capa** | `WEIGHT_WORDS = 1024` en `conv1d_sliding_tile_fast.sv` (p. ej. `K=16, C=16→16` llena `100 %`). |
| **Búfer circular de entrada `Conv1D`** | **`2 KiB`** (`512` palabras) | `len_in` hasta **`4.095`** | `RING_WORDS = 512` para `32` carriles; la señal entra por bloques. |
| **BRAM total del chip (Artix-7 XC7A100T)** | `26,5 / 135` (`19,63 %`) | **`135` BRAM36 = `607,5 KiB`** | Quedan **`~488 KiB` libres**; techo práctico on-chip ≈ **`256 KiB` DMEM + `128 KiB` IMEM (`384 KiB`)**. |
| **DDR2 externa (Nexys A7-100T)** | Validada con DMA burst | **`128 MiB`** (`134.217.728 B`) | Micron `MT47H64M16HR` ([`ddr2_burst_dma`](../ddr2_burst_dma/README.md)), ráfagas hasta `8 KiB` por orden (`15,5×` más rápida en lectura que single-beat). |
| **Flash QSPI / microSD en placa** | No integrada al arranque aún | **`16 MiB` Flash** + microSD | Para guardar múltiples modelos y firmware sin alimentación. |

---

## 2. Entrenamiento y cuantización de `HAR-1D-CNN` (UCI-HAR real)

El dataset oficial **UCI-HAR** (`7.352` ventanas de entrenamiento, `2.947` de prueba con sujetos separados, `6` ejes IMU: `total_acc_{x,y,z}` + `body_gyro_{x,y,z}`, `L = 128`, rellenados con `2` canales en cero hasta `C_in = 8`) se descargó en `%TEMP%\uci_har_dataset` (nunca dentro del repositorio).

Arquitectura (`12.070` parámetros):
`Conv1D(16, K=7) + BN + ReLU + MaxPool(2)` → `Conv1D(16, K=5) + BN + ReLU + MaxPool(2)` → `Conv1D(16, K=5) + BN + ReLU + MaxPool(2)` → `Flatten(256)` → `Dense(32, ReLU)` → `Dense(6)`.

| Variante ([`results/har_training_summary.csv`](results/har_training_summary.csv)) | Tamaño | Exactitud (`2.947` test) | `F1_macro` | Concordancia vs `FP32` |
|---|---:|---:|---:|---:|
| `HAR_1D_FP32` | `48.280 B` | **`0,9172`** | `0,9182` | `100,00 %` |
| `HAR_1D_TFLite_INT8` | **`23.400 B` (`22,85 KiB`)** | **`0,9189`** | `0,9197` | `99,15 %` |
| **`HAR_1D_HW_INT8_zp0`** (`zero_point=0`) | **`12.070 B` (`11,79 KiB`)** | **`0,9165`** | **`0,9174`** | **`99,12 %`** |

![Matrices de confusión HAR-1D-CNN FP32 vs HW INT8](results/har_confusion_matrix.png)

---

## 3. Verificación bit-exacta en XSim (`NEORV32-SoC`) y peso real de `Xcfu dot4`

En [`results/sim/simulation.log`](results/sim/simulation.log):

| Capa `Conv1D` (muestra 0) | SW C puro est. (cyc) | HW MMIO (cyc) | Aceleración | `core_cyc` medido | FSM exacta | Error `2-reg` | Errores |
|---|---:|---:|---:|---:|---:|---:|---:|
| `conv1 (128, K=7, 8→16)` | `2.352.576` | `60.589` | `38,8×` | `11.872` | `11.872` (`+0`) | `8,4 %` | **`0`** |
| `conv2 ( 64, K=5, 16→16)` | `1.589.080` | `46.311` | `34,3×` | `10.800` | `10.800` (`+0`) | `0,7 %` | **`0`** |
| `conv3 ( 32, K=5, 16→16)` | `795.184` | `26.684` | `29,8×` | `5.400` | `5.400` (`+0`) | `3,7 %` | **`0`** |

**Impacto medido de `Xcfu dot4` en las `4` muestras completadas (`Caminar`, `Subir_esc`, `Bajar_esc`, `Sentado`, `0` errores de logits):**
- `Conv1D` HW MMIO: **`133.584` ciclos** (`core = 28.072`).
- `MaxPool` SW: **`65.898` ciclos**.
- `Dense(256→32→6)` en **C escalar**: **`231.074` ciclos** (**`53,7 %` del tiempo total E2E**, más que toda la `Conv1D` acelerada!).
- `Dense(256→32→6)` con **`Xcfu dot4`**: **`60.704` ciclos** (**`3,81×`** más rápido).
- **Total E2E:** baja de `430.556` → **`260.186` ciclos (`2,60 ms`)**, un ahorro neto del **`39,6 %` en toda la inferencia** únicamente gracias a la instrucción personalizada RISC-V.

![Validación fuera de dominio del modelo Paso 2 en HAR-1D-CNN](results/har_out_of_domain_model_check.png)

> **Validación fuera de dominio (`CNN1 ECG K=16` → `HAR IMU K=7,5`):** el modelo físico de 2 regímenes calibrado exclusivamente en `CNN1` + formas pequeñas (`C_in ≤ 2`) predice las 3 capas de `HAR-1D-CNN` **sin reentrenarse** con **`MAPE = 4,28 %`** y **`diff = +0` ciclos** en la máquina de estados `Conv1D`.

---

## 4. Comparación entre las 3 redes 1D ([`results/three_networks_comparison.csv`](results/three_networks_comparison.csv))

| Métrica | `CNN1` (`AFib ECG`) | `CNN4` (`AFib ECG`) | **`HAR-1D-CNN` (`UCI-HAR`)** |
|---|---:|---:|---:|
| Entrada / Kernels / Canales | `2049×1` / `K=16` / `1..2` | `2049×1` / `K=16` / `2..16` | `128×8` / **`K=7, 5`** / `8..16` |
| `Residual Add` | Sí (`9`) | Sí (`13`) | **No (solo `MaxPool`)** |
| Parámetros / `TFLite INT8` | `4.455` / `52,98 KiB` | `20.289` / `101,22 KiB` | `12.070` / **`22,85 KiB`** |
| Pico en `DMEM` (cabe en `64 KiB`) | `~13,5 KiB` (Sí) | `~32,1 KiB` (Sí) | `~16,0 KiB` (Sí) |
| MACs totales / `%` en `Dense` | `853k` / `0,4 %` | `3,16M` / `0,1 %` | `246k` / **`3,41 %`** |
| Exactitud `HW INT8` (`FP32`) | `0,862` (`F1_AF=0,718`) | `0,893` (`F1_AF=0,591`, TFL) | **`0,917` (`F1=0,917`)** |
| `VexRiscv` TFLM C++ (Renode) | `27,68M` cyc (`276,8 ms`) | `64,33M` cyc (`643,3 ms`) | **`3,92M` cyc (`39,2 ms`)** |
| — Reparto `Conv / +Vec / Dense` | `84,3 / 14,4 / 0,1 %` | `89,8 / 9,2 / 0,05 %` | **`93,9 / 2,7 / 2,2 %`** |
| `NEORV32` C puro (`100 MHz`) | `20,79M` cyc (med.) | `195,44M` cyc (est.) | `5,03M` cyc (est.) |
| `XLR8ML` HW MMIO + `Xcfu` | `922k` cyc | `1,65M` cyc | **`260k` cyc (`2,60 ms`)** |
| `XLR8ML` DMEM AutoTile + `Xcfu` | **`104k` cyc (med. XSim)** | `~443k` cyc (proy.) | **`~173k` cyc (proy.)** |
| Aceleración `Xcfu dot4` en `Dense` | `3,14×` | `3,93×` | **`3,81×` (`−39,6 %` E2E)** |

![Comparación transversal de las 3 redes 1D](results/three_networks_profile_and_speedup.png)

> **Lección de arquitectura:** no existe un único cuello de botella para toda red 1D. En **`CNN1`** el cuello fue `+Vec` (`Residual Add` en memoria → resuelto con puerto B de `DMEM`); en **`CNN4`** pesa la precarga byte a byte de `C_in ≥ 4`; y en **`HAR-1D-CNN`** la cabeza `Dense` domina cuando se acelera `Conv1D`, haciendo que la extensión **`Xcfu dot4`** reduzca el tiempo total E2E en **`39,6 %`**.

---

## 5. Reproducción

```powershell
# 1. Entrenar, cuantizar y exportar HAR-1D-CNN (descarga UCI-HAR en %TEMP%)
.\experiments\afib_training\.venv\Scripts\python.exe .\experiments\har_1d_cnn\train_har_1d.py

# 2. Simular HAR-1D-CNN bit-exacta en XSim (NEORV32-SoC)
.\experiments\har_1d_cnn\run.ps1 -RuntimeMs 35

# 3. Parsear perfil Renode (VexRiscv TFLM) y comparar las 3 redes
.\experiments\afib_training\.venv\Scripts\python.exe .\experiments\afib_cfu_profile\parse_cfu_profile.py --model HAR_1D .\experiments\afib_cfu_profile\results\vexrisc-tflm\renode_har_1d.log
.\experiments\afib_training\.venv\Scripts\python.exe .\experiments\har_1d_cnn\compare_three_networks.py
```
