# `afib_rvc_eval` — Evaluación de `RISCV_ISA_C` (`RV32IMC`) en el SoC productivo `afib_real_e2e`

En el microbenchmark [`neorv32_isa_explore`](../neorv32_isa_explore/README.md), `RISCV_ISA_C` ahorró `−12,1 %` de `.text` y **`−4 RAMB36`** (`8 → 4`). Este experimento comprueba si ese ahorro se traslada al SoC real [`afib_real_e2e`](../afib_real_e2e/README.md), donde el binario incluye los **pesos reales de `CNN1` + 3 tramas ECG `Q12`** (`~20 KiB` de `.rodata` no comprimible).

## Comparación medida (XSim + P&R `xc7a100tcsg324-1` @ `100 MHz`)

| Configuración | ISA | `.text+.rodata` (`SimUart=0`) | **LUT** | FF | **BRAM Tiles** | DSP | `WNS / WHS` (ns) | `z-score` prom. (cyc) | Inf. HW prom. (cyc) | Errores |
|---|---|---:|---:|---:|---:|---:|---|---:|---:|---|
| `afib_real_e2e` *(prod.)* | `RV32IM` | `29.752 B` | **`11.478`** | `8.988` | `26,5` | `84` | `+0,109 / +0,088` | **`307.742`** | **`103.686`** | `0 / 0` |
| `afib_rvc_eval` | **`RV32IMC`** | **`27.636 B`** *(−7,1 %)* | `11.689` *(+211)* | `9.015` *(+27)* | **`26,5` *(+0)*** | `84` | `+0,071 / +0,083` | `317.480` *(+3,16 %)* | `103.806` *(+0,12 %)* | **`0 / 0`** |

## Conclusión de ingeniería
- **Por qué no ahorró `RAMB36`:** Vivado recorta automáticamente la ROM de `BOOT_MODE_SELECT=2` al tamaño efectivamente poblado. Como `29.752 B` (`RV32IM`) y `27.636 B` (`RV32IMC`) caen ambos en el mismo peldaño de **`32 KiB` (`8 RAMB36`)**, y los pesos `.rodata` no se comprimen, el ahorro de código (`−2.116 B`) **no reduce BRAM**.
- **Veredicto:** **mantener `RISCV_ISA_C = false` en producción `afib_real_e2e`** (ahorra **`211 LUT`** y **`~3,2 %`** en `z-score` sin coste de BRAM). Activar `RISCV_ISA_C = true` únicamente si el código `.text` de un firmware multi-modelo cruza un umbral de `32 KiB`/`64 KiB` de ROM.

## Archivos
- [`build.tcl`](build.tcl) · [`run.ps1`](run.ps1) · [`results/summary.csv`](results/summary.csv)
- [`results/sim/simulation.log`](results/sim/simulation.log) · [`results/impl/timing-routed.rpt`](results/impl/timing-routed.rpt) · [`results/impl/utilization-routed.rpt`](results/impl/utilization-routed.rpt) · [`results/impl/ram-routed.rpt`](results/impl/ram-routed.rpt)
