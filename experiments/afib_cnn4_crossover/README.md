# Paso 2 — Escalado a `CNN4`, puntos de cruce y validación del modelo predictivo (`afib_cnn4_crossover`)

Este experimento evalúa cómo escala el acelerador **XLR8ML (`NEORV32-SoC`)** desde la red pequeña **`CNN1`** (`4.455` parámetros, `1–2` canales) hasta la red multicanal **`CNN4`** (`20.289` parámetros, hasta `16` canales) en **XSim (Vivado 2024.2)**, mide las formas pequeñas de frontera y las capas finales `Dense`, e integra los barridos reales previos de **`+Vec` (DMEM)** y **DDR2 DMA burst**.

> **Alcance honesto de la evidencia:**
> - **Medido en XSim (RTL conductual):** las `16` capas `Conv1D` (`C = 1..16`, `0` errores bit a bit), las `2` capas `Dense` (`C` vs `Xcfu dot4`, `0` errores), los barridos previos `+Vec` (`sweep.csv`) y DDR2 DMA (`transfers.csv`).
> - **Medido en Renode (`cfu-playground:latest`):** referencias `VexRiscv` + TFLM C++ de `CNN1` (`27,68M` ciclos) y `CNN4` (`64,33M` ciclos).
> - **Proyección analítica:** el total E2E de `CNN4` con **DMEM AutoTile** (`~443k` ciclos) y el tiempo de `NEORV32` C puro de `CNN4` completo (`~195,44M` ciclos), ya que simular los `195M` ciclos enteros en XSim no es viable y el modo `AutoTile` completo para `CNN4` aún no se ha ejecutado en RTL.
> - **Pendiente:** mediciones físicas en la placa **Digilent Nexys A7-100T** (aún no conectada).

> **Actualización posterior (21 dic. 2026):** el fix de arranque MMIO se *backporteó* a [`afib_real_e2e/xlr8ml_axi_conv1d_target.vhd`](../afib_real_e2e/xlr8ml_axi_conv1d_target.vhd) (`ecosystem_validation` 10/10 PASS), y con `PRELOAD_FAST v2` + **`VDMEM C=1..16`** (cero *fallback* SW) las **3/3 muestras reales de `CNN4`** corrieron bit-exactas en XSim en **`292.458` ciclos (`2,92 ms`)**: `Conv1D = 199.764`, `VDMEM (PreAct/Pool/ResAdd) = 76.607` (`26,8×` vs SW), `Dense(1040→3) = 15.063`, **`−34,0 %`** frente a la proyección antigua (`~443k`). Ver [`afib_multichannel_autotile`](../afib_multichannel_autotile/README.md).

---

## 1. Hallazgos arquitectónicos encontrados en el RTL durante este paso

1. **Corrección del arranque en modo MMIO (copia aislada):** en la copia de referencia de `afib_timing_closure/xlr8ml_axi_conv1d_target.vhd`, el disparo `core_start_pending → core_start` quedó dentro del bloque `if AFIB_SCRATCHPAD then`, impidiendo que el modo MMIO (`AFIB_SCRATCHPAD=false`) iniciara tiles. No se modificó el archivo original: se corrigió únicamente en la copia aislada [`xlr8ml_axi_conv1d_target.vhd`](xlr8ml_axi_conv1d_target.vhd) de esta carpeta (líneas 739–743).
2. **Cambio de régimen `PRELOAD` para `C_in >= 4` en [`conv1d_sliding_tile_fast.sv`](../afib_timing_closure/conv1d_sliding_tile_fast.sv):**
   - Para `C_in = 1` o `C_in = 2` (`K > 1`), el núcleo usa **`PRELOAD_FAST`** (carga paralela por palabra de 32 bits, `61` ciclos por tile en `C_in = 2, s = 1`).
   - Para `C_in >= 4`, el núcleo vuelve automáticamente a **`PRELOAD` byte a byte** por cada canal de entrada (`ci × (preload_len + 1 + K) + 3` ciclos por tile: `259` ciclos en `C_in = 4`, `515` en `C_in = 8`, `1.027` en `C_in = 16`).
   - Por ejemplo, `(257, 4→4)` consume `4.662` ciclos de núcleo frente a `2.074` en `(513, 2→4)` aunque ambos tienen la misma cantidad de trabajo. **Nuestra fórmula exacta de la máquina de estados (FSM) predice `core_cyc` con `0` ciclos de diferencia en las `16` filas medidas.**

---

## 2. Mediciones XSim: `16` capas `Conv1D` (`0` errores) y `2` capas `Dense`

Las simulaciones se ejecutaron en dos tramos limpios y quedaron registradas en [`results/sim/simulation.log`](results/sim/simulation.log) (casos `0..9`, `65 ms`) y [`results/sim_tail/simulation.log`](results/sim_tail/simulation.log) (casos `10..17`, `45 ms`, `total_errors = 0`). Todos los datos consolidados están en [`results/cnn4_conv_measured.csv`](results/cnn4_conv_measured.csv).

| Grupo | Forma `(L, C_in→C_out, s)` | SW `NEORV32` C puro (cyc) | HW MMIO (cyc) | Aceleración vs C | `core_cyc` medido | FSM exacta | Error `2-reg` | Errores |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| `cnn1` | `(2049, 1→2, s=1)` | `17.358.744` | `107.317` | `161,8×` | `2.145` | `2.145` | `0,3 %` | `0` |
| `cnn1` | `(2049, 2→2, s=1)` | `19.127.287` | `122.209` | `156,5×` | `3.965` | `3.965` | `0,1 %` | `0` |
| `cnn1` | `(2049, 2→2, s=2)` | `9.568.439` | `75.766` | `126,3×` | `2.541` | `2.541` | `0,1 %` | `0` |
| `cnn1` | `(1025, 2→2, s=1)` | `9.564.531` | `61.761` | `154,9×` | `2.013` | `2.013` | `0,1 %` | `0` |
| `cnn1` | `( 513, 2→2, s=1)` | `4.790.234` | `31.537` | `151,9×` | `1.037` | `1.037` | `0,3 %` | `0` |
| `cnn4` | `( 513, 2→4, s=1)` | `5.442.000` | `50.986` | `106,7×` | `2.074` | `2.074` | `5,3 %` | `0` |
| `cnn4` | `( 257, 4→4, s=1)` | `3.671.020` | `34.489` | `106,4×` | `4.662` | `4.662` | `3,6 %` | `0` |
| `cnn4` | `( 257, 4→8, s=1)` | `5.366.835` | `59.316` | `90,5×` | `9.324` | `9.324` | `6,4 %` | `0` |
| `cnn4` | `( 129, 8→8, s=1)` | `4.389.838` | `44.465` | `98,7×` | `10.300` | `10.300` | `4,9 %` | `0` |
| `cnn4` | `( 129, 8→16, s=1)` | `7.760.269` | `80.444` | `96,5×` | `20.600` | `20.600` | `6,3 %` | `0` |
| `cnn4` | `( 129, 16→16, s=1)` | `14.257.628` | `120.635` | `118,2×` | `41.080` | `41.080` | `4,5 %` | `0` |
| `small` | `(   8, 2→2, s=1)` | `39.764` | `1.683` | `23,6×` | `61` | `61` | `0,3 %` | `0` |
| `small` | `(  16, 2→2, s=1)` | `114.532` | `2.003` | `57,2×` | `61` | `61` | `0,2 %` | `0` |
| `small` | `(  32, 2→2, s=1)` | `263.618` | `2.643` | `99,7×` | `61` | `61` | `0,1 %` | `0` |
| `small` | `(  16, 4→4, s=1)` | `174.714` | `4.636` | `37,7×` | `518` | `518` | `2,4 %` | `0` |
| `small` | `(  32, 8→8, s=1)` | `957.654` | `15.524` | `61,7×` | `2.060` | `2.060` | `2,7 %` | `0` |

### Capas `Dense` (C escalar vs. instrucción personalizada `Xcfu dot4`)

| Capa | SW C puro (cyc) | `Xcfu dot4` (cyc) | Aceleración | Errores |
|---|---:|---:|---:|---:|
| **`Dense(1040→3)`** (cabeza `CNN4`) | `84.661` | `21.542` | **`3,93×`** | `0` |
| **`Dense(64→3)`** (referencia corta) | `5.617` | `1.790` | **`3,14×`** | `0` |

---

## 3. Puntos de cruce (`Conv1D`, `+Vec` DMEM y `DDR2` DMA)

![Puntos de cruce Conv1D, Residual Add (+Vec) y DDR2 DMA](results/crossover_conv1d_and_vec.png)

- **`Conv1D` (SW vs HW MMIO):** incluso en la capa más pequeña medida `(8, 2→2)`, el acelerador gana **`23,6×`** (`1.683` vs `39.764` ciclos). En todas las capas reales de `CNN1` y `CNN4` la ganancia está entre **`90,5×` y `161,8×`** incluso usando el camino lento MMIO.
- **`+Vec` Residual Add** (desde [`sweep.csv`](../afib_vec_transport/results/sweep-crossover/sweep.csv), `46` formas reales): para tensores `≤ 4 B` gana MMIO; a partir de **`≥ 6 B` gana DMEM** (puerto B compartido).
- **`DDR2` single-beat vs. DMA burst** (desde [`transfers.csv`](../ddr2_burst_dma/results/sim-5c69987934/transfers.csv)): las transferencias en ráfaga `INCR` reducen la lectura hasta **`15,5×`** frente a accesos individuales.

---

## 4. Validación fuera de muestra del modelo predictivo (`CNN1 → CNN4`)

![Validación fuera de muestra CNN1 a CNN4](results/model_validation_cnn1_to_cnn4.png)

Ambos modelos se calibraron **únicamente** con las `8` filas de `CNN1` + formas pequeñas con `C_in ≤ 2` (cero datos de `CNN4`):

- **Modelo lineal ingenuo 1-régimen (`MAC/64`):** `MAPE = 4,18 %` en `CNN4`, pero infló el costo por palabra de peso de `26,16` a `48,42` ciclos para absorber el `PRELOAD` byte a byte — por eso falla en las formas pequeñas con `C_in ≥ 4` (**`MAPE = 24,44 %`**).
- **Modelo físico 2-regímenes por sub-bloques + FSM exacta:** separa los `5` costos reales de la interfaz AXI4-Lite (`cfg = 26,16·w + 74,71`, `push = 25,92·in + 149,71·t_tile`, `run_oh = 158,50·n_tile`, `read = 54,22·out + 43,37·n_tile`, `loop = 192,99·n_tile + 259,17`) y suma **`rtl_core_cycles()`** exacto (`diff = 0` en los `16` casos). Resultado fuera de muestra:
  - **`CNN4` (`C = 4..16`, no vistas): `MAPE = 5,17 %`**
  - **Formas pequeñas `C_in ≥ 4` (no vistas): `MAPE = 2,58 %`**
  - **Software C puro (`NEORV32`): `MAPE = 3,82 %`**

---

## 5. Presupuesto de memoria y resumen E2E (`CNN1` vs `CNN4`)

- **¿Cabe `CNN4` sin DDR2?** Sí:
  - Pesos `INT8`: `20.289 B` (`19,8 KiB`).
  - Activaciones pico (`buf0 + buf1 + skip`): `3 × 4.100 B = 12.300 B` (`12,0 KiB`).
  - Total en `64 KiB` DMEM: **`~32,1 KiB` (`50,2 %` de la memoria interna)**. No requiere DDR2 para inferencia.

| Plataforma / modo | `CNN1` (`4.455` params, `OI=29`) | `CNN4` (`20.289` params, `OI=61`) | Origen del dato |
|---|---:|---:|---|
| `VexRiscv` TFLM C++ (`100 MHz`) | `27,68M` cyc (`276,8 ms`) | `64,33M` cyc (`643,3 ms`) | Medido (Renode) |
| `NEORV32` C puro (`-O3`) | `20,79M` cyc (`207,9 ms`) | `195,44M` cyc (`1.954,4 ms`) | `CNN1` medido / `CNN4` est. |
| `XLR8ML` HW MMIO + `+Vec` DMEM + `Xcfu` | `922k` cyc (`9,22 ms`) | `1,65M` cyc (`16,51 ms`, `118,4×` vs C) | Suma por capa desde XSim |
| `XLR8ML` HW DMEM AutoTile + `+Vec` + `Xcfu` | `104k` cyc (`1,04 ms`) | `443k` cyc (`4,43 ms`, `441,4×` vs C) | `CNN1` medido / `CNN4` proy. |

![Resumen E2E CNN1 vs CNN4](results/cnn1_vs_cnn4_e2e_summary.png)

> **Conclusión práctica para la tesis:** aunque `CNN4` tiene `3,71×` más MACs que `CNN1`, en `HW MMIO` solo tarda `1,79×` más (`922k → 1,65M` ciclos), y en **DMEM AutoTile** proyecta **`~4,43 ms`** — aún **~22×** por debajo del tiempo entre latidos (~`100 ms` a `100` lpm) — siempre que se optimice el `PRELOAD` de `C_in ≥ 4` si se busca reducir más los `209k` ciclos de núcleo. En calidad de detección, sin embargo, en nuestro dataset `CNN1` calibrada obtuvo mejor `F1_AFib` (`0,6758` vs `0,5911` en `INT8`), mientras que `CNN4` obtuvo mayor exactitud global (`0,8928` vs `0,8506`).

---

## 6. Reproducción

```powershell
# 1. Simular casos 0..9 (65 ms) y 10..17 (45 ms) en XSim
.\experiments\afib_cnn4_crossover\run.ps1 -StartCase 0 -RuntimeMs 65 -OutputDir .\experiments\afib_cnn4_crossover\results\sim
.\experiments\afib_cnn4_crossover\run.ps1 -StartCase 10 -RuntimeMs 45 -OutputDir .\experiments\afib_cnn4_crossover\results\sim_tail

# 2. Analizar datos, validar modelo 1-reg vs 2-reg y generar CSV + 3 figuras
.\experiments\afib_training\.venv\Scripts\python.exe .\experiments\afib_cnn4_crossover\analyze_crossover.py
```
