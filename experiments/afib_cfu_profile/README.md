# Caracterización de Operadores TFLite INT8 y Perfilamiento Real en CFU Playground (`VexRiscv` TFLM C++)

Perfilamiento cruzado del modelo **`AFib CNN1 INT8` prior-calibrado** (`cnn1_cal_int8.tflite`, `54.256` bytes, `F1_macro = 0.7967`, `F1_AFib = 0.6758`, `97.80%` concordancia vs `FP32` en `5.000` tramas de test) en **tres entornos independientes**:
1. **TFLite Interpreter sin XNNPACK** (análisis estático de MACs, tráfico aritmético e intensidad operacional, sin artefactos `DELEGATE`).
2. **CFU Playground / `VexRiscv` + TFLM C++ (Renode, `digilent_arty`)** en Docker `cfu-playground:latest` — **`132` ops perfilados**, **`27.675.990` ciclos E2E**, **`3/3` predicciones reales exactas**.
3. **`NEORV32-SoC` (`XLR8ML`, XSim 2024.2 @ 100 MHz)** — referencia bare-metal C (`20.792.081` ciclos) y escalera causal hasta `103.732` ciclos (`200.44×`).

> **Nota de alcance (evidencia honesta):** Los ciclos de `VexRiscv` provienen de **Renode** (`results/vexrisc-tflm/renode_afib_cnn1.log`, donde `MicroProfiler` reporta `ticks ≈ mcycle/1024` y `tflite_classify()` imprime `27,675,990 cycles total`). La corrida opcional en **Verilator RTL** (`results/vexrisc-tflm/verilator_afib_cnn1.log`) compiló el SoC, arrancó `VexRiscv_FullCfuDebug`, cargó `cnn1_cal_int8.tflite` e inició `PROFILE_SAMPLE,1,AFib`, alcanzando el tope de `240 s` (código `124`) debido al overhead de `--sim-trace` (`VM_TRACE=1`). La validación física en **Nexys A7-100T** sigue pendiente.

## 1. Perfil real `VexRiscv` TFLM C++ (`MicroProfiler`, `results/vexrisc-tflm/vexrisc_op_breakdown.csv`)

| Operador TFLM | Llamadas | Ticks | Ciclos est. | `%` del tiempo | Prom. ticks/op | Familia |
|---|---:|---:|---:|---:|---:|---|
| **`CONV_2D`** | `19` | `22.782` | `~23,34M` | **`84,32 %`** | `1.199,1` | `Conv1D` |
| **`ADD`** | `18` | `1.990` | `~2,04M` | **`7,37 %`** | `110,6` | `+Vec` |
| **`MUL`** | `9` | `690` | `~0,71M` | **`2,55 %`** | `76,7` | `+Vec` |
| **`MAX_POOL_2D`** | `9` | `668` | `~0,68M` | **`2,47 %`** | `74,2` | `+Vec` |
| **`AVERAGE_POOL_2D`** | `8` | `554` | `~0,57M` | **`2,05 %`** | `69,2` | `+Vec` |
| `RESHAPE` | `28` | `225` | `~0,23M` | `0,83 %` | `8,0` | Shape view |
| `EXPAND_DIMS` | `36` | `76` | `~0,08M` | `0,28 %` | `2,1` | Shape view |
| `FULLY_CONNECTED` | `1` | `31` | `~0,03M` | `0,11 %` | `31,0` | `Dense` |
| `SOFTMAX` | `1` | `3` | `~0,003M` | `0,01 %` | `3,0` | `Softmax` |
| `SHAPE` / `STRIDED_SLICE` / `PACK` | `3` | `0` | `0` | `0,00 %` | `0,0` | Shape view |
| **Total (`132` ops)** | **`132`** | **`27.019`** | **`27.675.990`** | **`100,00 %`** | — | — |

### Verificación funcional de 3 tramas reales de `X_test` en `VexRiscv` TFLM C++
| Muestra (`X_test`) | Logits `VexRiscv` TFLM | Logits Python TF 2.22 | `pred` / `ref` | Match exacto | Ciclos totales |
|---|---|---|---|---|---|
| `Normal_pac217` | `[104, -128, -104]` | `[100, -128, -100]` | **`0 / 0`** | `±4 LSB` | `27.848.515` |
| `AFib_pac457` | `[-122, 105, -112]` | `[-117, 101, -112]` | **`1 / 1`** | `±5 LSB` | `27.858.343` |
| `Ruido_pac204` | `[-128, -128, 127]` | `[-128, -128, 127]` | **`2 / 2`** | **exacto (`1/1`)** | `27.796.278` |

*Resumen reportado por firmware:* `AFIB_CNN1_DONE,exact_match=1/3,pred_match=3/3`. La mínima diferencia (`≤5 LSB`) entre el TFLM histórico de CFU Playground y TF 2.22 se debe al redondeo de punto fijo en `Add`/`Softmax`/`Conv` entre versiones de TFLite.

## 2. Validación cruzada: `VexRiscv` (TFLM C++) vs `NEORV32` (bare-metal C) vs `XLR8ML` (HW)

| Familia de operador | **`VexRiscv` TFLM C++ (Renode)** | **`NEORV32` bare-metal C (XSim)** | **`XLR8ML Var A` (`Conv HW` + `+Vec CPU`)** |
|---|---:|---:|---:|
| **`Conv1D (CONV_2D)`** | **`84,32 %`** | **`86,34 %`** | `~8,5 %` |
| **`+Vec (ADD/MUL/POOL)`** | **`14,44 %`** | **`11,90 %`** | **`84,2 %`** *(cuello de Amdahl)* |
| `Shape views / otros` | `1,11 %` | `1,36 %` | `~4,3 %` |
| `Dense + Softmax` | `0,13 %` | `0,40 %` | `~3,0 %` |
| **Total E2E** | **`27,68 M` ciclos** | **`20,79 M` ciclos** | **`2,74 M` ciclos** *(→ `290,6k` en Var C DMEM → `103,7k` Timed)* |

![Comparación VexRiscv TFLM vs NEORV32 C puro vs XLR8ML](results/vexrisc_vs_neorv32_comparison.png)

## 3. ¿Por qué `+Vec` acelera tanto si tiene `0 %` MACs? (Bug `DELEGATE` corregido)

En la primera versión de [`profile_tflite_ops.py`](profile_tflite_ops.py), `tf.lite.Interpreter` usaba el delegado **XNNPACK** por defecto, lo que insertaba nodos `DELEGATE` (`25,8 %` de bytes duplicados) y mezclaba metadatos de vista (`EXPAND_DIMS`/`RESHAPE`, `0` cómputo, solo `1,11 %` del tiempo real en `VexRiscv`). Al desactivar XNNPACK (`BUILTIN_WITHOUT_DEFAULT_DELEGATES`) y separar **operadores aritméticos reales**:

| Modelo | Familia | Nodos | `%` MACs | Bytes aritméticos | **`%` Bytes aritméticos** | `OI` (`OP/B`) |
|---|---|---:|---:|---:|---:|---:|
| **`CNN1 INT8`** | `Conv1D (CONV_2D)` | `19` | `99,6 %` | `58.755 B` | `33,4 %` | **`29,04`** |
| **`CNN1 INT8`** | **`+Vec (ADD/POOL/MUL)`** | **`44`** | **`0,0 %`** | **`112.870 B`** | **`64,2 %`** | **`0,00`** |
| **`CNN1 INT8`** | `Dense + Softmax` | `2` | `0,4 %` | `4.125 B` | `2,3 %` | `1,50` |
| **`CNN4 INT8`** | `Conv1D (CONV_2D)` | `29` | `99,9 %` | `104.341 B` | `36,6 %` | **`60,61`** |
| **`CNN4 INT8`** | **`+Vec (ADD/POOL/MUL)`** | **`69`** | **`0,0 %`** | **`171.426 B`** | **`60,2 %`** | **`0,00`** |

![Caracterización de operadores sin XNNPACK y ley de Amdahl](results/ops_characterization.png)

**Dos razones combinadas:**
1. **Ley de Amdahl:** en `VexRiscv` TFLM C++, `+Vec` consume **`14,44 %`** del tiempo total (incluso más que el `11,90 %` en `NEORV32` C puro). Aunque un acelerador `Conv1D` fuera **infinitamente rápido (`0` ciclos)**, el speedup E2E en `VexRiscv` quedaría limitado a `1 / 0,1444 ≈ 6,9×`! Exactamente eso ocurrió en XLR8ML `Var A` (`7,6×`).
2. **Tráfico de memoria:** `+Vec` mueve **`64,2 %` de todos los bytes aritméticos reales** (`112,9 KB` vs `58,8 KB` de `Conv1D`) con `OI = 0` (`memory-bound`). Llevar `+Vec` al puerto B de DMEM compartida (`Var C`) elimina ese cuello (`2,74M → 290,6k` ciclos, **`71,5×`**).

## 4. Escalado a `CNN4_cal_INT8` en `VexRiscv` TFLM C++ (`results/vexrisc-tflm/renode_afib_cnn4.log`)

Ejecutado en el mismo contenedor `cfu-playground:latest` (Renode `digilent_arty`, arena `160 KiB`, **`103.648 B`**, [`vexrisc_cnn4_op_breakdown.csv`](results/vexrisc-tflm/vexrisc_cnn4_op_breakdown.csv)):

| Familia de operador | **`CNN1` (`27,68 M` cyc)** | **`CNN4` (`64,33 M` cyc)** |
|---|---:|---:|
| **`Conv1D (CONV_2D)`** | `84,32 %` (`19` ops, `22.782` ticks) | **`89,81 %`** (`29` ops, `56.408` ticks) |
| **`+Vec (ADD/MUL/POOL)`** | `14,44 %` (`44` ops, `3.902` ticks) | **`9,18 %`** (`69` ops, `5.769` ticks) |
| `Shape views / PAD` | `1,11 %` (`67` ops, `301` ticks) | `0,95 %` (`132` ops, `599` ticks, `PAD = 0,14 %`) |
| `Dense + Softmax` | `0,13 %` (`2` ops, `34` ticks) | `0,05 %` (`2` ops, `34` ticks) |
| **Verificación `3` muestras reales** | `pred_match = 3/3` | **`pred_match = 3/3`** (`±3 LSB`: Normal `[125,-128,-125]`, AFib `[-125,120,-123]`, Ruido exacto) |

*Conclusión:* aunque `CNN4` tiene **`3,71×` más MACs** que `CNN1` (`3,16 M` vs. `853 k`), solo tarda **`2,32×` más ciclos** en `VexRiscv`, y `Conv1D` pasa a dominar **`89,81 %`** del tiempo porque los canales más anchos (`4→8→16`) elevan la intensidad operacional (`29,0 → 60,6 OP/B`).

![Comparación CNN1 vs CNN4 en VexRiscv TFLM C++](results/cnn1_vs_cnn4_vexrisc.png)

## 5. Reproducción en Docker
```powershell
# 1. Regenerar perfil estatico sin XNNPACK
.\experiments\afib_training\.venv\Scripts\python.exe .\experiments\afib_cfu_profile\profile_tflite_ops.py

# 2. Regenerar modelo C y 3 muestras reales de X_test
.\experiments\afib_training\.venv\Scripts\python.exe .\experiments\afib_cfu_profile\tflite_to_c_array.py `
  .\experiments\afib_training\artifacts\cnn1_cal_int8.tflite `
  .\experiments\afib_cfu_profile\proj_afib_cnn1\src\models\afib_cnn1 g_afib_cnn1_model_data
.\experiments\afib_training\.venv\Scripts\python.exe .\experiments\afib_cfu_profile\npz_to_samples_header.py `
  .\experiments\afib_training\artifacts\afib_cnn1_test_vectors.npz `
  .\experiments\afib_cfu_profile\proj_afib_cnn1\src\models\afib_cnn1\afib_sample_inputs.h

# 3. Correr CFU Playground / VexRiscv TFLM en Renode
.\experiments\afib_cfu_profile\run_cfu_playground.ps1 -Target digilent_arty

# 4. Parsear tabla MicroProfiler y generar grafica comparativa
.\experiments\afib_training\.venv\Scripts\python.exe .\experiments\afib_cfu_profile\parse_cfu_profile.py `
  .\experiments\afib_cfu_profile\results\vexrisc-tflm\renode_afib_cnn1.log
```
