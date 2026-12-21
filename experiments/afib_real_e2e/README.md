# `afib_real_e2e` — Inferencia Real Completa (`ECG crudo Q12 → z-score → CNN1_cal_INT8`), `REG_VEC_ADD_CFG`, Timing y Potencia SAIF

Experimento **100 % aislado** que cierra el lazo completo de **co-diseño HW/SW** sobre `NEORV32-SoC` (`xc7a100tcsg324-1`, `100 MHz`), integrando por primera vez:
- Los **pesos reales** de [`cnn1_cal_fp32.keras`](../afib_training/artifacts/cnn1_cal_fp32.keras) (con calibración Bayesiana de prior en `Dense(3)`).
- El **preprocesamiento `z-score` 100 % entero (`Q12 → INT8`)** ejecutándose en `NEORV32` (1 sola división por trama de `2.049` muestras).
- El **registro `REG_VEC_ADD_CFG` (`0x118`)** con pipeline de entrada BRAM (`vec_b_r` + `VD_RES_MUL`) para ajustar dinámicamente los pesos `(w_a, w_b)/128` de los 9 `Residual Add` (`0` DSPs extra).
- Las **3 tramas ECG reales no vistas de `X_test`** (`Normal_pac217`, `AFib_pac457`, `Ruido_pac204`) verificadas **bit a bit** en XSim.
- **P&R endurecido**, bitstream [`xlr8ml-real-e2e-timed.bit`](results/impl_power/xlr8ml-real-e2e-timed.bit) y **potencia posruteo SAIF** ([`power-real-e2e.rpt`](results/impl_power/power-real-e2e.rpt)).

## 1. Hallazgo clave de co-diseño: ablación `69a+59b` fijo vs. `REG_VEC_ADD_CFG` (`5.000` tramas de `X_test`)

| Variante ([`results/hw_quant_ablation.csv`](results/hw_quant_ablation.csv)) | Acc | **F1 Macro (3c)** | **F1 AFib** | F1 2c `(N+AF)/2` | Concordancia vs `FP32` |
|---|---:|---:|---:|---:|---:|
| `CNN1_cal_FP32` (referencia) | `0.8598` | `0.8112` | `0.7047` | `0.7924` | `100,00 %` |
| `HW fijo (69a+59b)/128` *(sin `0x118`)* | `0.5616` | **`0.2398`** | **`0.0000`** | `0.3596` | `50,82 %` |
| `HW + REG_VEC_ADD_CFG` (`z-score FP32`) | `0.8616` | `0.8142` | `0.7123` | `0.7970` | `97,44 %` |
| **`HW + REG_VEC_ADD_CFG` + `z-score Q12 entero`** | **`0.8620`** | **`0.8162`** *(+0,50 pp)* | **`0.7175`** *(+1,28 pp)* | **`0.7993`** | **`97,38 %`** |

*El `Residual Add` con razón fija `(69a+59b)/128` colapsaba completamente la clase AFib (`F1_AFib = 0.0000`) al desplegar pesos reales, porque las escalas del camino residual varían entre `w_a ∈ [34, 90]` y `w_b ∈ [103, 132]`. Añadir el registro `REG_VEC_ADD_CFG` (`0x118`, `uint8` × 2) rescata la red completa y alcanza `F1_macro = 0.8162` con **`0` DSPs extra**.*

![Ablación de co-diseño: Residual Add fijo vs REG_VEC_ADD_CFG](results/real_hw_ablation.png)

## 2. Verificación bit-exacta en RTL `NEORV32-SoC` (`results/sim/simulation.log`, XSim @ 100 MHz)

| Muestra real (`X_test`) | `z-score` Q12→INT8 (ciclos) | Inferencia HW (ciclos) | Total (ciclos / ms) | Logits RTL | Logits Python | `pred / real` | `z_err / l_err` |
|---|---:|---:|---:|---|---|---|---|
| `Normal_pac217` | `312.553` (`3,13 ms`) | `103.688` (`1,04 ms`) | `416.241` (`4,16 ms`) | `[37, -70, 12]` | `[37, -70, 12]` | **`0 / 0`** | **`0 / 0`** |
| `AFib_pac457` | `305.554` (`3,06 ms`) | `103.688` (`1,04 ms`) | `409.242` (`4,09 ms`) | `[-12, 0, -12]` | `[-12, 0, -12]` | **`1 / 1`** | **`0 / 0`** |
| `Ruido_pac204` | `305.118` (`3,05 ms`) | `103.682` (`1,04 ms`) | `408.800` (`4,09 ms`) | `[-28, -128, 106]` | `[-28, -128, 106]` | **`2 / 2`** | **`0 / 0`** |

- Resumen UART: `REAL_E2E_SUMMARY,samples=3,zscore_errors=0,logit_errors=0,pred_correct=3,cfu_vectors=8`
- Memoria firmware (`SimUart=0`): **`IMEM = 29.752 B` (`45,4 %` de `64 KiB`)**, **`DMEM = 13.808 B` (`21,1 %` de `64 KiB`)**.
- **Hallazgo de sistema:** el `z-score` entero en SW sobre `NEORV32` cuesta **`~305k–313k` ciclos (`3,05–3,13 ms`)**, **`~3×` más que toda la inferencia en hardware (`103,7k` ciclos = `1,04 ms`, `200,5×` vs. C puro)**. Aun así, el flujo completo (`ECG crudo → diagnóstico`) tarda **`4,11 ms` promedio (`243,1 inf/s`)** — **`~2.000×` más rápido que el tiempo real** de una ventana de `8,2 s`.

## 3. Cierre de timing posruteo y evolución frente a `afib_timing_closure`

Al conectar `REG_VEC_ADD_CFG` (`0x118`) directamente a `spad_rdata_i`, la primera implementación violó setup (`WNS = −0,817 ns`, camino `dmem_inst` BRAM → multiplicador `9×9` en LUT → `vec_prod_r`). Al registrar la salida BRAM en **`vec_b_r`** y añadir el estado **`VD_RES_MUL`** (`+2.520` ciclos = `+2,49 %` en inferencia, `0` DSPs extra), el diseño cerró limpiamente a `100 MHz`:

| Métrica (`xc7a100tcsg324-1` @ 100 MHz) | `afib_timing_closure` *(fijo)* | **`afib_real_e2e` *(real + `0x118` + `VD_RES_MUL`)* ** |
|---|---:|---:|
| **Inferencia `CNN1` (ciclos)** | `103.732` | **`103.688`** (`103.682–103.688`) |
| **Setup `WNS` (endpoints fallidos)** | `+0,157 ns` (`0`) | **`+0,109 ns`** (`0 / 27.646`) |
| **Hold `WHS` (endpoints fallidos)** | `+0,104 ns` (`0`) | **`+0,088 ns`** (`0 / 27.646`) |
| **Pulse Width `WPWS`** | — | **`+3,750 ns`** (`0 / 9.187`) |
| **Slice LUTs** | `10.688` (`16,86 %`) | **`11.478`** (`18,10 %`) |
| **Slice Registers (FF)** | `8.940` (`7,05 %`) | **`8.988`** (`7,09 %`) |
| **Block RAM Tiles** | `22,5` (`16,67 %`) | **`26,5`** (`19,63 %`, `+4` por pesos reales + 3 tramas Q12 en IMEM) |
| **DSPs (`DSP48E1`)** | `84` (`35,00 %`) | **`84`** (`35,00 %`, **`+0` DSP**) |
| **DRC / `TIMING-18`** | `0` errores / `0` | **`0` errores / `0`** |

## 4. Potencia y energía posruteo con actividad **SAIF** ([`power-real-e2e.rpt`](results/impl_power/power-real-e2e.rpt))

- **Ventana SAIF real** ([`xsim-window.log`](results/impl_power/xsim-window.log)): `4.068.455.100 ps → 4.944.275.100 ps` (**`875,82 µs`**), **`414` escrituras AXI**, **`3.781` lecturas AXI**, `XLR8ML_SAIF_HIT_END = 1`.
- **Anotación / Confianza Vivado:** **`17.221 / 29.864` nets (`58 %`)**, **`Confidence Level: High`**.
- **Potencia total en chip:** **`0,166 W` (`166 mW`)** = **`0,081 W` dinámica** + **`0,085 W` estática**.
  - Por jerarquía dinámica: `afib_target.conv1d = 51 mW` (`array_inst = 31 mW`, `requantizer_0..3 = 11 mW`), `neorv32_top_inst = 29 mW` (`core = 17 mW`, `dmem = 9 mW`, `imem = 2 mW`).
  - Por recurso: `Clocks 28 mW`, `Signals 19 mW`, `Block RAM 17 mW`, `Slice Logic 13 mW`, `DSPs 5 mW`, `I/O <1 mW`.

| Régimen (`@ 100 MHz`, `166 mW` total) | Latencia | Throughput | **Energía total** | Energía dinámica | **Eficiencia** |
|---|---:|---:|---:|---:|---:|
| **Solo inferencia HW (`CNN1_cal_INT8`)** | **`1,037 ms`** (`103.688` cyc) | **`964,4 inf/s`** | **`0,172 mJ/inf`** | `0,084 mJ/inf` | **`5.810 inf/s/W`** |
| **Flujo completo (`z-score` SW + inferencia HW)** | **`4,114 ms`** *(prom. `411.428` cyc)* | **`243,1 inf/s`** | `≤ 0,683 mJ/trama`* | `≤ 0,333 mJ/trama`* | `≥ 356 inf/s/W`* |

*\*Cota superior conservadora: durante `z-score` SW el acelerador está inactivo, por lo que su potencia instantánea es menor que `166 mW`. Comparado con las variantes MMIO anteriores de la matriz (`AFib-MinArea = 5,36 mJ/inf`, `AFib-MaxEff16 = 2,11 mJ/inf`, `AFib-MaxEff32 = 2,07 mJ/inf`), la energía total por inferencia HW baja **`12,0× – 31,2×`**.*

## 5. Artefactos principales y alcance
- [`export_real_cnn1_hw.py`](export_real_cnn1_hw.py) · [`firmware/cnn1_real_model.h`](firmware/cnn1_real_model.h) · [`firmware/main.c`](firmware/main.c)
- [`xlr8ml_axi_conv1d_target.vhd`](xlr8ml_axi_conv1d_target.vhd) (`REG_VEC_ADD_CFG = 0x118`, `vec_b_r`, `VD_RES_MUL`)
- [`results/sim/simulation.log`](results/sim/simulation.log) — verificación bit-exacta de las 3 tramas reales en XSim.
- [`results/impl_power/xlr8ml-real-e2e-timed.bit`](results/impl_power/xlr8ml-real-e2e-timed.bit) — bitstream endurecido (`SimUart = 0`) listo para Nexys A7-100T.
- [`results/impl_power/power-real-e2e.rpt`](results/impl_power/power-real-e2e.rpt), [`utilization-routed.rpt`](results/impl_power/utilization-routed.rpt), [`timing-routed.rpt`](results/impl_power/timing-routed.rpt), [`methodology-routed.rpt`](results/impl_power/methodology-routed.rpt), [`drc-routed.rpt`](results/impl_power/drc-routed.rpt), [`xsim-window.log`](results/impl_power/xsim-window.log).

> **Alcance de evidencia:** Simulación conductual XSim, P&R estático (`Slow/Fast Corners`) y potencia estimada con actividad SAIF posruteo en Vivado 2024.2. La medición física en la **Digilent Nexys A7-100T** queda pendiente para cuando se conecte la placa (el bitstream `xlr8ml-real-e2e-timed.bit` ya está listo para programar).
