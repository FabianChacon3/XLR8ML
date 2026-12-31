# Resultados verificados y auditoría técnica — XLR8ML

> Consolidado de **todas las cifras comprobadas** del proyecto al **30 de diciembre de 2026** (`xc7a100tcsg324-1`, `100 MHz`, Vivado/Vitis 2024.2). Los tiempos y huellas de salida provienen de simulación (`XSim` / `GHDL`); área, `WNS/WHS` y potencia estimada (`SAIF`) —tanto del cierre de despliegue unificado final como de las variantes históricas— provienen de reportes de Vivado. La validación física en la Digilent Nexys A7-100T sigue pendiente. La consulta JTAG archivada del 29 de diciembre encontró cero destinos.

La [matriz de diseño](../experiments/design_matrix/README.md) está sincronizada con la referencia canónica `v2 + VDMEM C≥4 + Z2_xcfu` y el estudio A/B/C/D. Sus CSV y cuatro PNG se regeneran exclusivamente desde evidencia validada.

[Geometría Conv1D consolidada](../experiments/afib_array_geometry/README.md) verifica A/B/C/D con las tres redes. C usa 13.689 LUT (−7,1 %) y D alcanza 103.686/272.445/69.459 ciclos en CNN1/CNN4/HAR, con 15.775 LUT y WNS +0,149 ns. A se mantiene canónica y D permanece experimental.
T05 mide copias CPU IMEM → DMEM de 51.700 ciclos en CNN4 y 11.331 en HAR, motivando la ruta DMA DDR2 para pesos que excedan DMEM. Es un coste de preparación/transporte. Dense sigue siendo el mayor componente de HAR, unos 43.833 ciclos. Las latencias son XSim y los recursos del SoC enrutado con CNN1/Z2_xcfu, según las condiciones declaradas en la matriz.

---

## 1. Versión unificada final y las 7 evaluaciones no físicas (dic. 2026)

| Evaluación / módulo | Evidencia comprobada | Alcance y enlace |
| --- | --- | --- |
| **Auto-Tile multicanal + `PRELOAD_FAST v2` + `VDMEM C≥4`** | `CNN1`: `103.688/103.688/103.682` (`0` err). **`HAR-1D-CNN` 6/6**: **`72.168` cyc (`0,72 ms`, `MaxPool HW = 1.986`, `28,9×`)**. **`CNN4` 3/3**: **`292.458` cyc (`2,92 ms`, `VDMEM = 76.607`, `26,8×`, `7,75×` E2E, `0` *fallback* SW)**. P&R `impl_unified` (`v2 + VDMEM C≥4 + Z2_xcfu`): **`14.735 LUT` (`23,24 %`)**, `11.635 FF`, `26,5 BRAM`, `88 DSP`, **`WNS = +0,183 ns`**, **`WHS = +0,088 ns`**. | XSim bit-exacto + P&R Vivado 2024.2 @ `100 MHz`. [afib_multichannel_autotile](../experiments/afib_multichannel_autotile/README.md) |
| **Cierre de despliegue + potencia `SAIF` (`afib_unified_signoff`)** | Bitstream oficial `xlr8ml-unified-a-nexys.bit` (`A: v2 + VDMEM C≥4 + Z2_xcfu + xpm_cdc_async_rst`, `SimUart=0`, `SHA-256: 03113d7f...`): **`14.754 LUT`**, `11.634 FF`, `26,5 BRAM`, `88 DSP`, **`WNS = +0,150 ns`**, **`WHS = +0,082 ns`**, `0` errores ruta/DRC/`CFGBVS-1`, CDC **`All paths are Safely Timed.`**. `SAIF` (`CNN1` real, `103.686` cyc, `1.037,16 µs`, `52 %` nets, **`Confidence: High`**): **`166 mW`** (`80 mW` din. + `85 mW` est.), **`0,172 mJ/inf`** (`0,083 mJ` din.), **`9,86 GOP/s/W`**, **`5.810 inf/s/W`**. | Vivado/XSim 2024.2 posruteo @ `100 MHz` (sin placa física). [afib_unified_signoff](../experiments/afib_unified_signoff/README.md) |
| **Optimización `z-score Q12 → INT8`** | `Z1_sw_opt` (`+0 LUT/DSP`): `230.194` cyc (`1,34×`). `Z2_xcfu` (`+303 LUT`, `+4 DSP`, `WNS = +0,052 ns`): **`68.458 / 68.439` cyc** alineado (**`4,50×`**, **`172,1k` E2E = `1,72 ms`**, `2,39×` E2E). | XSim bit-exacto + P&R @ `100 MHz` (`0/0` errores). [afib_zscore_opt](../experiments/afib_zscore_opt/README.md) |
| **`DDR2` dual-clock integrado + doble búfer *ping-pong*** | `xlr8ml_ddr2_soc_top` (`100 MHz ↔ 81,25 MHz`): **`20.034 LUT` (`31,60 %`)**, `17.356 FF`, `28,5 BRAM`, `84 DSP`, **`WNS = +0,177 ns`**, **`WHS = +0,032 ns`**, **`0` CDC críticos entre relojes**. *Ping-pong* `3×4 KiB`: **`35.115 → 30.362` cyc (`−13,54 %`, `2.272` cyc solapados)**. | P&R + `report_cdc` + XSim dual-clock Micron (`DDR2_DBL_PASS=1`). [ddr2_integrated_soc](../experiments/ddr2_integrated_soc/README.md) |
| **Evaluación `RISCV_ISA_C` (`RV32IMC`)** | `.text+.rodata`: `29.752 → 27.636 B` (`−7,1 %`), pero **mismos `26,5 BRAM` (`8 RAMB36`)**, `+211 LUT`, `+3,16 %` ciclos `z-score` → **mantener `RISCV_ISA_C = false`**. | XSim + P&R en `afib_real_e2e`. [afib_rvc_eval](../experiments/afib_rvc_eval/README.md) |
| **Reset `xpm_cdc_async_rst` + *gate-level* posruteo / SDF** | Top dedicado `xlr8ml_nexys_top_rstsync.vhd` (`DEST_SYNC_FF=4`, `-flatten_hierarchy full`): **`11.463 LUT` (`18,08 %`)**, `8.990 FF`, `22,5 BRAM`, `84 DSP`, **`WNS = +0,174 ns`**, **`WHS = +0,090 ns`**, `WPWS = +3,750 ns`, CDC limpio (`All paths are Safely Timed.`). Netlist posruteo `--notimingchecks`: **`PASS`** (`237.665,1 ns`, `vh=fac4e471, ch=8f9824ab`). | Se demostró matemáticamente el bug `INTERCONNECT = 0 ps` en XSim 2024.2 para nombres escapados en SDF (`548.601 / 548.963 ps`). [sdf_timing_sim](../experiments/sdf_timing_sim/README.md) |
| **Cumplimiento formal `RISCOF` local** | **`62/63 PASS`** (`39/39 I`, `8/8 M`, `1/1 Zifencei`, `14/15 privilege`). Única discrepancia: `ebreak.S` (`NEORV32` pone `mtval=0`, legal §3.1.16, vs `Spike` `mtval=PC`). | Docker `xlr8ml-riscof:local` (`GHDL 5.0.1` vs `Spike 1.1.1-dev`, `riscv-arch-test 3.9.1`). [riscof_compliance](../experiments/riscof_compliance/README.md) |
| **Validación del ecosistema (`10/10`) + Exploración ISA (`N0–N7`)** | `18/18` `neorv32_cpu*.vhd` intactos por SHA-256; suite dirigida **`10/10 PASS`** con oráculo Python (`REG_VEC_ADD_CFG = 0x118`). Barrido `N0–N7` con GCC 13.3.0 común confirma `M`, `FAST_MUL/SHIFT`, `REGS=1` y `Xcfu` (`3,36×` en `Dense`). | XSim + P&R Vivado 2024.2. [ecosystem_validation](../experiments/ecosystem_validation/README.md) · [neorv32_isa_explore](../experiments/neorv32_isa_explore/README.md) |

---

## 2. Familia histórica `ECG-AFib` MMIO y variantes de transporte (`CNN1`)

Referencia en software `NEORV32 -O3`: **`20.639.810` ciclos**. Todas las variantes verifican paridad bit a bit (`logits = [46, 1, 1]`, `stage_xor = a8a444b4`, `0` errores) y tienen bitstream enrutado a `100 MHz`.

| Versión | Configuración | LUT (%) | DSP | `WNS` (ns) · `f_max` | Ciclos E2E `CNN1` (`Conv` + `NoConv`) | `inf/s` (`inf/s/kLUT`) | Potencia SAIF · Energía |
| --- | --- | --- | ---: | --- | --- | --- | --- |
| **`AFib-MinArea`** | `8×1`, `PIPE=0`, sin Vec | `3.291` (`5,2 %`) | 16 | `+0,911` · `110,0 MHz` | `4.428.951` (`1,34 M` + `3,09 M`) | `22,58` (`6,86`) | `121 mW` (`36` din) · `5,36 mJ` |
| **`AFib-Bal`** | `16×2`, `PIPE=0`, sin Vec | `4.400` (`6,9 %`) | 40 | `+0,580` · `106,2 MHz` | `3.674.693` (`0,59 M` + `3,09 M`) | `27,21` (`6,18`) | `125 mW` (`40` din) · `4,59 mJ` |
| **`AFib-MaxEff16`** | `16×2`, `PIPE=1`, **`+Vec`** | `5.031` (`7,9 %`) | 40 | `+0,549` · `105,8 MHz` | `1.648.355` (`0,59 M` + `1,06 M`) | `60,67` (**`12,06`**) | `128 mW` (`43` din) · **`2,11 mJ`** |
| **`AFib-MaxEff32`** | `32×2`, `PIPE=1`, **`+Vec`** | `6.350` (`10,0 %`) | 72 | `+0,719` · `107,8 MHz` | `1.558.746` (`0,50 M` + `1,06 M`) | `64,15` (`10,10`) | `133 mW` (`48` din) · **`2,07 mJ`** |

**Evolución de transporte sobre `CNN1`:**
- **`AFib MaxEff32` con *scratchpad* DMEM:** `1.253.126` ciclos (`−21,65 %` frente al control MMIO recompilado de `1.599.428` ciclos con el mismo GCC), `6.957 LUT`, `22,5 BRAM`, `72 DSP`, `WNS = +0,748 ns`. ([afib_scratchpad](../experiments/afib_scratchpad/README.md))
- **`AFib` con `+Vec` por `DMEM` (variante C):** `394.370` ciclos en ventana mínima (`513.539` instrumentados), `46` combinaciones verificadas. ([afib_vec_transport](../experiments/afib_vec_transport/README.md))

---

## 3. Resultados de referencia: `VWW`, `GEMM-4x4`, buses y réplicas base

| Ensayo | Resultado clave comprobado | Enlace |
| --- | --- | --- |
| **`VWW-1x1` (`K=8`, completa)** | `36.864` salidas `INT8` exactas. Con requantizador HW segmentado: **`5.910.391 → 1.569.168` ciclos** (`−73,5 %`, `147.456 → 36.864 B` retorno). En `16` bloques sobre SoC Nexys (`VWW576`): **`376.015 → 82.097` ciclos (`−78,2 %`)**, `4.954 LUT`, `7 BRAM`, `20 DSP`, `WNS = +0,848 ns`. | [vww_axi](../experiments/vww_axi/README.md) · [board/neorv32_bringup](../board/neorv32_bringup/README.md) |
| **`VWW-1x1` `dot4` CFU (16 bloques)** | `1.024` salidas exactas: C `245.931` cic, AXI `164.319` cic, CFU `174.408` cic. | [vww_axi](../experiments/vww_axi/README.md) |
| **`VWW-1x1` residencia de pesos (4 bancos)** | `−13,9 %` ciclos op (`169.867 → 146.227`), pero duplica área (`4.199 → 8.312 LUT`). Descartado para la placa base. | [vww_axi](../experiments/vww_axi/README.md) |
| **`VWW-3x3` (`OS` / `WS` / `RS`, franja compacta)** | `1.944` acumulados aislados + `384` AXI. Capa completa (`18.432` salidas exactas): C directo `8,64 M` → AXI compacto + requant HW **`731.064` ciclos (`11,82×`)**, pero **`24.713 LUT` (`39,0 %`)**. | [conv_dataflows](../experiments/conv_dataflows/README.md) |
| **`GEMM-4x4` (`K=4`, Kalagi adaptado)** | `144` salidas `INT32` exactas (`-O3`): C `823` cic, AXI `491` cic, arreglo `11` cic. Síntesis aislada: `157 LUT`, `16 DSP`. Barrido OS hasta `8×8` (`23` cic, `64 DSP`). | [kalagi_os4x4](../experiments/kalagi_os4x4/README.md) · [axi_gemm](../experiments/axi_gemm/README.md) |
| **`AXI-Echo` y DMA interno (`XLR8ML_DMA`)** | `42` corridas (`4–1.024 B`, `0` errores). DMA interno solo gana desde **`528 B`** (`6.587` vs `6.814` cic) y `1.024 B` (`12.215` vs `13.138` cic); en `≤ 288 B` gana CPU. | [axi_echo](../experiments/axi_echo/README.md) · [axi_dma_probe](../experiments/axi_dma_probe/README.md) · [baseline_replicas](../experiments/baseline_replicas/README.md) |
| **`AXI-Echo` común (sec. 6.3)** | `NEORV32-SoC`: `15/15` exactas (`99` cic @ `4 B`, `12.594` cic @ `1.024 B`). `PULPissimo-Ref`: bloqueado en `0 ps` en XSim. | [soc_echo_common](../experiments/soc_echo_common/README.md) · [pulpissimo_nexys_eval](../board/pulpissimo_nexys_eval/README.md) |
| **`DDR2` ráfagas y carga directa** | Ráfagas `AXI4` (`32` palabras) **`9,44×`** menos ciclos @ `256 B` y **`9,29×`** @ `1.024 B` frente a palabra simple. Carga directa a `DMEM`: `513` escrituras verificadas, `0` lecturas CPU del búfer intermedio. | [ddr2_burst_dma](../experiments/ddr2_burst_dma/README.md) · [ddr2_transport](../experiments/ddr2_transport/README.md) |
| **Réplicas base (Sainz, Sabatini, Conv1D)** | Sainz Wishbone: `16, 14, 14, 14` cic. Sainz CFU: `8` cic. Sabatini KV260: `5.400` mediciones reproducidas. Conv1D `L=64` en GHDL: `434.979` cic (`0` errores). | [baseline_replicas](../experiments/baseline_replicas/README.md) |

---

## 4. Auditoría de las 10 mejoras arquitectónicas

| # | Propuesta | Estado en XLR8ML | Veredicto |
| --- | --- | --- | --- |
| 1 | Scratchpad compartido / TCDM | `experiments/afib_scratchpad` (`−21,65 %` E2E, `100 MHz`) | **Hecho** |
| 2 | Maestro de bus / DMA autónomo | `experiments/ddr2_integrated_soc` (`20.034 LUT`, `WNS +0,177 ns`, `0` CDC críticos) | **Hecho** |
| 3 | Interleaving / multi-banco | `VWW-1x1` 4 bancos duplicó LUTs por `−13,9 %` ciclos | **Descartado** |
| 4 | Fusión de capas / retención | `Conv1D + Requant + ReLU` fusionados; extensión `Conv1D → Pool/Add` fuera del alcance de este cierre | **Parcial, alcance histórico** |
| 5 | Empaquetado `4×INT8` y ráfagas | `32 bits` empaquetado hecho; ráfagas `AXI4` solo en ruta `DMA DDR2` | **Hecho (32 bits)** |
| 6 | DMA selectivo y doble búfer | `ddr2_integrated_soc`: `35.115 → 30.362` cyc (`−13,54 %`, `2.272` cyc solapados) | **Hecho** |
| 7 | Reducir sondeo / setup | Pesos 1 vez por capa; IRQ/`done` opcional si hay DMA largo | **Suficiente en MMIO** |
| 8 | `Pool / ReLU / Add / Dense / Requant` | Todo acelerado (`VDMEM C≥4`) salvo evaluación dedicada de `Dense(1026→3)` | **Hecho (salvo `Dense`)** |
| 9 | Red logarítmica vs crossbar / BRAM | Para 1 CPU + 1 acelerador, BRAM dual-port cuesta mucho menos | **Descartado** |
| 10 | Contraste `Ibex` vía `PULPissimo-Ref` | `~34.700 LUT` de infraestructura fuera del core (`~36–37,5 kLUT` aún con Ibex) | **Descartado** |

---

## 5. Backlog real pendiente

1. **Validación física en Digilent Nexys A7-100T** — el bitstream oficial de producción [`xlr8ml-unified-a-nexys.bit`](../experiments/afib_unified_signoff/results/xlr8ml-unified-a-nexys.bit) (`0` DRC/`CFGBVS-1`, CDC `All paths are Safely Timed.`, `SHA-256: 03113d7f...`) ya está generado y listo para programar por USB-JTAG y capturar UART (`19200 8N1`). Quedan pendientes la medición física de latencia/energía con instrumentación adecuada y la verificación DDR2 en placa. Ver [03_Guia_Reproduccion_y_Placa.md](03_Guia_Reproduccion_y_Placa.md).

Las extensiones de investigación de la auditoría histórica quedan fuera del backlog activo de este cierre. No se promueve D al SoC principal ni se implementa 8×8.
