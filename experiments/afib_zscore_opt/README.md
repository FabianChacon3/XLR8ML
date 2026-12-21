# `afib_zscore_opt` — Optimización HW/SW del preprocesamiento `z-score Q12 → INT8`

En [`afib_real_e2e`](../afib_real_e2e/README.md), `zscore_q12_to_int8` en software representaba **`~74,8 %`** del tiempo total E2E (`~307,7k` ciclos vs. `103,7k` de toda la inferencia `CNN1` en hardware). Este experimento evalúa de forma **bit-exacta** dos alternativas sin cambiar la salida `INT8`:

1. **`Z1_sw_opt` (0 LUT, 0 DSP extra):** optimización C de 32 bits eliminando `__divdi3`, `__udivdi3` (raíz cuadrada entera bit a bit sin divisiones) y `__muldi3` (usando `mul + mulh` nativo RV32M).
2. **`Z2_xcfu` (`+303 LUT`, `+211 FF`, `+4 DSP`, `+0 BRAM`):** extensión de [`neorv32_cpu_alu_cfu_zscore.vhd`](neorv32_cpu_alu_cfu_zscore.vhd) preservando `funct3=000` (`dot4`) intacto y añadiendo:
   - `funct3=001` (`zsq_init`, `zsq_acc2`, `zsq_rdlo`, `zsq_rdhi`): acumulador de varianza de `48` bits para `2` muestras `int16` por instrucción.
   - `funct3=010` (`zscale_cfg`, `zscale_2x`): escalado `(s - mean) * inv_q20` con redondeo *half-away-from-zero* y saturación `[-127, 127]` para `2` muestras por instrucción en pipeline de 3 etapas.

## Resultados medidos (XSim bit-exact + P&R `xc7a100tcsg324-1` @ `100 MHz`)

| Variante | Muestra (`X_test`) | `z-score` (cyc) | Inferencia HW (cyc) | Total E2E (cyc / ms) | Acel. `z` vs `Z0` | `z_err / l_err` | LUT / FF / DSP | `WNS / WHS` (ns) |
|---|---|---:|---:|---:|---:|---|---|---|
| `Z0_baseline` | Promedio 3 tramas | `307.742` | `103.686` | `411.428` (`4,11 ms`) | `1,00×` | `0 / 0` | `11.478 / 8.988 / 84` | `+0,109 / +0,088` |
| **`Z1_sw_opt`** | `Normal_pac217` | `236.169` | `103.688` | `339.857` (`3,40 ms`) | `1,32×` | **`0 / 0`** | **`11.478 / 8.988 / 84`** *(+0)* | `+0,109 / +0,088` |
| **`Z1_sw_opt`** | `AFib_pac457` | `227.477` | `103.688` | `331.165` (`3,31 ms`) | `1,34×` | **`0 / 0`** | *(sin cambios RTL)* | *(sin cambios)* |
| **`Z1_sw_opt`** | `Ruido_pac204` | `226.935` | `103.682` | `330.617` (`3,31 ms`) | `1,34×` | **`0 / 0`** | *(sin cambios)* | *(sin cambios)* |
| **`Z2_xcfu`** | `Normal_pac217` *(alineado 4 B)* | **`68.458`** | `103.688` | **`172.146` (`1,72 ms`)** | **`4,57×`** | **`0 / 0`** | **`11.781 / 9.199 / 88`** | **`+0,052 / +0,068`** |
| **`Z2_xcfu`** | `AFib_pac457` *(no alineado\*)* | `100.995` | `103.688` | `204.683` (`2,05 ms`) | `3,03×` | **`0 / 0`** | `(+303 LUT / +211 FF / +4 DSP)` | `TNS=0 / THS=0` |
| **`Z2_xcfu`** | `Ruido_pac204` *(alineado 4 B)* | **`68.439`** | `103.682` | **`172.121` (`1,72 ms`)** | **`4,46×`** | **`0 / 0`** | `26,5 BRAM (+0)` | `guarded=+0,008` |

*\*La fila `AFib_pac457` inicia en offset `2049 × 2 = 4098 B` (`2 mod 4`) dentro de `int16_t[3][2049]`, activando la ruta de respaldo no alineada. En un búfer de entrada alineado a 4 bytes, el costo es **`~68,4k` ciclos (`4,50×` más rápido)**, reduciendo el peso del `z-score` de **`74,8 %` → `39,8 %`** del E2E y elevando el throughput completo de **`243` → `581 inf/s` (`2,39×`)**.*

![Co-diseño z-score Q12 a INT8](results/zscore_codesign.png)

## Archivos
- [`neorv32_cpu_alu_cfu_zscore.vhd`](neorv32_cpu_alu_cfu_zscore.vhd) · [`firmware/main.c`](firmware/main.c) · [`build.tcl`](build.tcl) · [`run.ps1`](run.ps1) · [`analyze_zscore.py`](analyze_zscore.py)
- [`results/summary.csv`](results/summary.csv) · [`results/Z1_sw_opt_sim/simulation.log`](results/Z1_sw_opt_sim/simulation.log) · [`results/Z2_xcfu_sim/simulation.log`](results/Z2_xcfu_sim/simulation.log) · [`results/Z2_xcfu_impl/timing-routed.rpt`](results/Z2_xcfu_impl/timing-routed.rpt)
