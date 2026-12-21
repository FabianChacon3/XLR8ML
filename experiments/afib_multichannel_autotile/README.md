# `afib_multichannel_autotile` — Auto-Tile Multicanal (`C = 1..16`) + `PRELOAD_FAST v2` + `VDMEM C ≥ 4`

Cierra los frentes **1 y 4** y la extensión multicanal de **`VDMEM`**: extiende el acelerador canónico con **precarga paralela de 4 canales por palabra (`PRELOAD_FAST v2`)** para `C_in ≥ 4`, **DMEM Auto-Tile multicanal** para `C_in ∈ {1..16}`, `C_out ∈ {2..16}`, y **`VDMEM` multicanal** para `PreAct`, `MaxPool` (incluido `ZeroPadding2D` `ch_out = 2×ch_in`) y `AvgPool` en `C ∈ {1, 2, 4, 8, 16}`, eliminando el *fallback* SW en `HAR-1D-CNN` y `CNN4`.

## 1. Cambios clave en RTL unificado
- [`conv1d_sliding_tile_v2.sv`](conv1d_sliding_tile_v2.sv): añade 2 bancos de ventana (`win2`, `win3`) y `fast_c4p` (`C_in ≥ 4, K > 1`) sin `SHIFT_ALIGN`, bajando `PRELOAD` de `C_in` bytes/paso a `⌈C_in/4⌉` palabras/paso (`4` canales/ciclo).
- [`xlr8ml_axi_conv1d_target_v2.vhd`](xlr8ml_axi_conv1d_target_v2.vhd):
  - **Fix MMIO unificado** (*backporteado* a [`afib_real_e2e/xlr8ml_axi_conv1d_target.vhd`](../afib_real_e2e/xlr8ml_axi_conv1d_target.vhd), `ecosystem_validation` 10/10 PASS).
  - Bucle Auto-Tile `at_out_pos` (externo) × `at_og` (interno), escritura con `wstrb = "0011"/"1100"` para `C_out ≥ 4`, y `w_bytes_v` de `14` bits (`4.096 B` = `1.024` palabras).
  - **Pre-registro en `REG_SHAPE (0x00c)`:** `cfg_len_out_r`, `cfg_total_out_words_r`, `cfg_total_in_words_r`, `cfg_w_words_r`.
  - **`VDMEM` multicanal (`REG_VDMEM_CTRL = 0x12c`, retrocompatible con `bits[7:4]=0`):**
    - `bits[6:4] = ch_log2` (`1=C2, 2=C4, 3=C8, 4=C16`) y `bit[7] = zpad2x` (`MaxPool` `ch_out = 2×ch_in`).
    - Nueva primitiva `pool4_hw` (4 canales `INT8` por ciclo) y estados `VD_PM_RD0/CAP0/CAP1/WR/ZWR` + contador `vd_pa_ch` en `PreAct`.
    - **Optimización de timing (0 ciclos extra):** `vd_q2_u` y `vd_q4_u` en paralelo (un solo nivel de sumador, sin *barrel shifters*) y precarga incondicional de registros de configuración/contadores (seguro por `vd_busy='0'`) desacoplada de la comprobación de cotas (`WNS`: `−0,617 ns → +0,183 ns`).

## 2. Verificación bit-exacta en XSim (`xc7a100t @ 100 MHz`)

### A. Regresión `CNN1` ([`results/cnn1_reg/simulation.log`](results/cnn1_reg/simulation.log))
- **Idéntica ciclo por ciclo** a `afib_real_e2e`: `103.688 / 103.688 / 103.682` ciclos de inferencia (`zscore_errors=0, logit_errors=0, pred_correct=3`).

### B. `HAR-1D-CNN` **6/6 muestras reales** ([`results/har_at/simulation.log`](results/har_at/simulation.log))
- **`HAR_AT_SUMMARY,samples=6,logit_errors=0,pred_correct=6`** (incluidas `De_pie` y `Acostado`).

| Capa / Total | MMIO previo (`4/6`) | AutoTile v2 + `MaxPool` SW (`6/6`) | **AutoTile v2 + `VDMEM C=16` (`6/6`)** | Acel. vs MMIO |
|---|---:|---:|---:|---:|
| `conv1..3 (128/64/32)` | `133.584` | `26.364` | **`26.349`** | **`5,07×`** |
| `MaxPool` (`C=16`) | `65.898` *(SW)* | `57.356` *(SW 32b)* | **`1.986`** *(HW `VDMEM`, **`28,9×`**)* | **`33,18×`** |
| `Dense(256→32→6)` (`Xcfu`) | `60.704` | `43.833` | **`43.833`** *(prom.)* | `1,38×` |
| **Total E2E** | **`260.186`** (`2,60 ms`) | `127.553` (`1,28 ms`) | **`72.168` (`0,72 ms`)** *(72.147–72.195; **`−58,3 %`** vs proy. `~173k`)* | **`3,61×`** |

### C. `CNN4` real **3/3 muestras** ([`results/cnn4_at/simulation.log`](results/cnn4_at/simulation.log))
- Exportada desde [`cnn4_cal_fp32.keras`](../afib_training/artifacts/cnn4_cal_fp32.keras) (`N = 2.000`: `FP32 acc=0.8875, F1_macro=0.7956` vs **`HW INT8 acc=0.8930, F1_macro=0.8079, concordancia=98,55 %`**).
- **`CNN4_AT_SUMMARY,samples=3,logit_errors=0,pred_correct=3`** (`Normal_pac15 [27,-87,8]`, `AFib_pac484 [-8,28,-17]`, `Ruido_pac310 [-25,-65,78]`), **cero *fallback* SW**:

| Etapa | AutoTile v2 + SW fallback `C ≥ 4` (`m0`) | **AutoTile v2 + `VDMEM C=1..16` (`3/3`)** | Acel. |
|---|---:|---:|---:|
| **`Conv1D` (29 capas, `C=1..16`)** | `199.697` | **`199.764`** (`2,00 ms`) | `1,00×` |
| **`PreAct / MaxPool / AvgPool / ResAdd`** | `2.050.130` *(SW fallback `90,5 %`)* | **`76.607`** (`0,77 ms`, **`26,2 %`**) | **`26,76×`** |
| **`Dense(1040→3)` (`Xcfu dot4`)** | `15.063` | **`15.063`** (`0,15 ms`) | `1,00×` |
| **Total E2E `CNN4`** | **`2.266.379`** (`22,66 ms`) | **`292.458` (`2,92 ms`)** *(**`−34,0 %`** vs proy. `~443k`)* | **`7,75×`** |

![AutoTile Multicanal, PRELOAD_FAST v2 y VDMEM C=1..16](results/multichannel_autotile_speedup.png)

## 3. P&R del SoC unificado (`v2 + VDMEM C≥4 + Z2_xcfu`, `xc7a100tcsg324-1 @ 100 MHz`)
| Métrica | `afib_real_e2e` *(v1)* | `impl_unified` *(v2 + `Z2_xcfu`, sin `VDMEM C≥4`)* | **`impl_unified` *(v2 + `VDMEM C≥4` + `Z2_xcfu`)* ** |
|---|---:|---:|---:|
| **Slice LUTs** | `11.478` (`18,10 %`) | `14.170` (`22,35 %`) | **`14.735` (`23,24 %`, `+565`)** |
| **Slice Registers (FF)** | `8.988` (`7,09 %`) | `11.568` (`9,12 %`) | **`11.635` (`9,18 %`, `+67`)** |
| **Block RAM Tiles** | `26,5` (`19,63 %`) | `26,5` (`19,63 %`) | **`26,5` (`19,63 %`, `+0`)** |
| **DSPs (`DSP48E1`)** | `84` (`35,00 %`) | `88` (`36,67 %`) | **`88` (`36,67 %`, `+0`)** |
| **`WNS / WHS` (ns)** | `+0,109 / +0,088` | `+0,015 / +0,099` | **`+0,183 / +0,088`** *(guarded `+0,028`, `TNS=0 / THS=0`)* |

## Archivos
- [`conv1d_sliding_tile_v2.sv`](conv1d_sliding_tile_v2.sv) · [`xlr8ml_axi_conv1d_target_v2.vhd`](xlr8ml_axi_conv1d_target_v2.vhd) · [`export_real_cnn4_hw.py`](export_real_cnn4_hw.py) · [`analyze_multichannel.py`](analyze_multichannel.py)
- [`results/summary.csv`](results/summary.csv) · [`results/cnn1_reg/simulation.log`](results/cnn1_reg/simulation.log) · [`results/har_at/simulation.log`](results/har_at/simulation.log) · [`results/cnn4_at/simulation.log`](results/cnn4_at/simulation.log) · [`results/impl_unified/timing-routed.rpt`](results/impl_unified/timing-routed.rpt) · [`results/impl_unified/utilization-routed.rpt`](results/impl_unified/utilization-routed.rpt)
