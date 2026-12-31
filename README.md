# XLR8ML — Aceleración TinyML desacoplada sobre RISC-V en FPGA

Este repositorio contiene el hardware (RTL), firmware, simulaciones (`XSim` / `GHDL`), reportes posruteo de Vivado 2024.2 y resultados experimentales de **XLR8ML**, un estudio sobre **en qué tamaños y patrones de reutilización conviene delegar operadores TinyML a un acelerador desacoplado** sobre la **Digilent Nexys A7-100T** (`xc7a100tcsg324-1`, `100 MHz`) usando **`NEORV32-SoC`**.

> **¿Empiezas desde cero?** Empieza por el [Glosario desde cero — explicado con plastilina](docs/00_Glosario_Desde_Cero.md).

---

## Documentación técnica (solo 4 archivos vivos)

| Orden | Documento | Para qué abrirlo |
| --- | --- | --- |
| 1 | [docs/00_Glosario_Desde_Cero.md](docs/00_Glosario_Desde_Cero.md) | Jerga de FPGA/Vivado/RISC-V, extensiones de archivo, GCC, Vitis vs Docker, `SHA256` y diccionario de cada experimento. |
| 2 | [docs/01_Arquitectura_y_Decisiones.md](docs/01_Arquitectura_y_Decisiones.md) | Diagrama del sistema, decisión `NEORV32` vs `PULPissimo`/`Ibex`, selección ISA y evolución del diseño. |
| 3 | [docs/02_Resultados_y_Auditoria.md](docs/02_Resultados_y_Auditoria.md) | Todas las cifras finales verificadas (`CNN1`, `HAR`, `CNN4`, `VWW`, `DDR2`, `RISCOF`, `SDF`) y el backlog real. |
| 4 | [docs/03_Guia_Reproduccion_y_Placa.md](docs/03_Guia_Reproduccion_y_Placa.md) | Setup, tabla **Vitis nativo (sin Docker) vs Docker**, comandos clave y *checklist* para la Nexys A7-100T física. |

*(Los PDFs de papers, el manual didáctico paso a paso, el catálogo/fichas bibliográficas y el borrador de publicación viven fuera de Git en la carpeta hermana `../TG_Lectures/`.)*

---

## Resumen de resultados clave (al 30 de diciembre de 2026)

- **Sistema unificado (`v2 + VDMEM C≥4 + Z2_xcfu`):** `14.735 LUT` (`23,24 %`), `11.635 FF`, `26,5 BRAM`, `88 DSP`, `WNS = +0,183 ns`, `WHS = +0,088 ns`.
- **Cierre de despliegue y potencia `SAIF` ([`afib_unified_signoff`](experiments/afib_unified_signoff/README.md)):** bitstream oficial `xlr8ml-unified-a-nexys.bit` (`14.754 LUT`, `WNS = +0,150 ns`, `WHS = +0,082 ns`, `0` DRC/`CFGBVS-1`, CDC `All paths are Safely Timed.`), `166 mW` (`80 mW` din. + `85 mW` est.), `0,172 mJ/inf`, `9,86 GOP/s/W`, `Confidence: High` (`CNN1` real, `SHA-256: 03113d7f...`).
- **`ECG-AFib CNN1`:** `103.688/103.688/103.682` ciclos (`0` errores) · con `Z2_xcfu` (`z-score` HW): `172,1k` E2E (`1,72 ms`).
- **`ECG-AFib CNN4` (3/3):** `292.458` ciclos (`2,92 ms`, `VDMEM = 76.607`, `26,8×`, `7,75×` E2E, `0` *fallback* SW).
- **`HAR-1D-CNN` (6/6):** `72.168` ciclos (`0,72 ms`, `MaxPool HW = 1.986`, `28,9×`).
- **`DDR2` dual-clock integrado (`100 ↔ 81,25 MHz`):** `20.034 LUT`, `WNS = +0,177 ns`, `0` CDC críticos, *ping-pong* `35.115 → 30.362` cyc (`−13,54 %`).
- **Validación del procesador:** `RISCOF` local **`62/63 PASS`**, suite dirigida **`10/10 PASS`**, netlist *gate-level* posruteo con `xpm_cdc_async_rst` **`PASS`**.
- **Pendiente de validación:** tarjeta física Digilent Nexys A7-100T (`JTAG` + `UART 19200 8N1`), incluyendo latencia y energía cuando se disponga de instrumentación.

[El experimento de geometría A/B/C/D](experiments/afib_array_geometry/README.md) queda consolidado. C reduce LUT un 7,1 % y D reduce CNN4 un 6,84 % con 1.040 LUT adicionales, manteniendo 88 DSP y cierre a 100 MHz. A sigue siendo la referencia canónica estable.
La [matriz de diseño actualizada](experiments/design_matrix/README.md) incorpora las tres redes, métricas normalizadas y cuatro gráficas con fuentes explícitas.

---

## Mapa del repositorio

| Carpeta | Responsabilidad |
| --- | --- |
| [`docs/`](docs/README.md) | Los 4 documentos técnicos vivos (glosario, arquitectura, resultados, guía de reproducción). |
| [`board/neorv32_bringup/`](board/neorv32_bringup/README.md) | Integración en Nexys A7-100T, `.xdc`, bitstreams, scripts JTAG y resultados `NEORV32`. |
| [`board/pulpissimo_nexys_eval/`](board/pulpissimo_nexys_eval/README.md) | Reportes reales de Vivado de `PULPissimo v7.0.0` (`576 KiB` y `l2_24k`), evaluado y descartado. |
| [`experiments/`](experiments/) | Todos los experimentos autocontenidos (cada uno con su `README.md` y su `results/`; el firmware inicial `Conv1D` vive en `experiments/baseline_replicas/firmware/`). |
| [`tools/`](tools/) | Scripts de entorno (`setup-env.ps1`, `run-sim.ps1`, `run-sim.sh`) y [`tools/docker/Dockerfile`](tools/docker/Dockerfile). |
| [`vendor/`](vendor/) | Fuentes externas fijadas (`neorv32-6232d44c.tar.gz`). |
| [`graphify-out/`](graphify-out/) | Grafo de conocimiento generado del proyecto. |

---

## Índice de experimentos (`experiments/`)

| Categoría | Experimento | Qué evalúa |
| --- | --- | --- |
| **Sistema final y co-diseño AFib** | [`afib_multichannel_autotile`](experiments/afib_multichannel_autotile/README.md) | Auto-Tile multicanal (`C=1..16`) + `PRELOAD_FAST v2` + `VDMEM C≥4` (`CNN1`, `HAR`, `CNN4`) |
| | [`afib_zscore_opt`](experiments/afib_zscore_opt/README.md) | Optimización HW/SW del preprocesamiento `z-score Q12 → INT8` (`Z2_xcfu`) |
| | [`afib_array_geometry`](experiments/afib_array_geometry/README.md) | Estudio cerrado A/B/C/D, agrupamiento, geometría fija/adaptativa y perfil CPU/transporte |
| | [`afib_unified_signoff`](experiments/afib_unified_signoff/README.md) | Bitstream oficial de despliegue (`xpm_cdc_async_rst`, `0` DRC/`CFGBVS-1`) y potencia/energía `SAIF` posruteo |
| | [`afib_real_e2e`](experiments/afib_real_e2e/README.md) | Inferencia real completa (`ECG crudo Q12 → z-score → CNN1`) |
| | [`afib_rvc_eval`](experiments/afib_rvc_eval/README.md) | Evaluación `RISCV_ISA_C` (`RV32IMC`, descartada) |
| | [`har_1d_cnn`](experiments/har_1d_cnn/README.md) | Tercera arquitectura 1D (`HAR-1D-CNN`, UCI-HAR) |
| | [`afib_cnn4_crossover`](experiments/afib_cnn4_crossover/README.md) | Escalado a `CNN4` y puntos de cruce |
| | [`afib_training`](experiments/afib_training/README.md) | Entrenamiento y cuantización `FP32 → INT8` (`ECG-AFib`, Python/Jupyter) |
| **Evolución `ECG-AFib` y transporte** | [`afib_1d`](experiments/afib_1d/README.md) | Primer acelerador `Conv1D` deslizante (Bloque C) |
| | [`afib_profile`](experiments/afib_profile/README.md) | Perfilamiento SW inicial de `ECG-AFib` en `NEORV32` |
| | [`afib_cfu_profile`](experiments/afib_cfu_profile/README.md) | Perfilamiento TFLite INT8 en `CFU Playground` (`VexRiscv`) |
| | [`afib_scratchpad`](experiments/afib_scratchpad/README.md) | Scratchpad compartido de doble puerto (`DMEM`) para `Conv1D` |
| | [`afib_vec_transport`](experiments/afib_vec_transport/README.md) | `+Vec` CPU vs MMIO vs DMEM compartido + barrido de punto de cruce (46 puntos) |
| | [`afib_autotile_cfu`](experiments/afib_autotile_cfu/README.md) | Auto-Tiling por capa + `Xcfu dot4` en `CNN1` |
| | [`afib_roofline_cfu`](experiments/afib_roofline_cfu/README.md) | Diagnóstico RTL, *Roofline* empírico y `Xcfu (dot4)` |
| | [`afib_high_util`](experiments/afib_high_util/README.md) | Alta utilización de *Roofline* en `Conv1D` aislado |
| | [`afib_timing_closure`](experiments/afib_timing_closure/README.md) | Cierre temporal a `100 MHz` e histogramas de *slacks* |
| **Validación del core y timing** | [`ecosystem_validation`](experiments/ecosystem_validation/README.md) | Auditoría SHA-256 + suite dirigida **`10/10 PASS`** |
| | [`neorv32_isa_explore`](experiments/neorv32_isa_explore/README.md) | Exploración ISA `N0–N7` de `NEORV32` |
| | [`riscof_compliance`](experiments/riscof_compliance/README.md) | Cumplimiento formal `RISCOF` (`NEORV32` vs `Spike`: **`62/63 PASS`**) |
| | [`sdf_timing_sim`](experiments/sdf_timing_sim/README.md) | Reset `xpm_cdc_async_rst`, *gate-level* posruteo (`PASS`) y diagnóstico SDF |
| **DDR2 y memoria externa** | [`ddr2_transport`](experiments/ddr2_transport/README.md) | Transporte base `DDR2 ↔ BRAM` con `MIG` |
| | [`ddr2_burst_dma`](experiments/ddr2_burst_dma/README.md) | DMA `AXI4` por ráfagas (`32` palabras) y carga directa a `DMEM` |
| | [`ddr2_integrated_soc`](experiments/ddr2_integrated_soc/README.md) | Integración dual-clock (`100 ↔ 81,25 MHz`) + doble búfer *ping-pong* |
| **Buses, `GEMM-4x4` y `VWW`** | [`axi_echo`](experiments/axi_echo/README.md) | Barrido de latencia pura de bus `AXI` (`4–1.024 B`) |
| | [`axi_dma_probe`](experiments/axi_dma_probe/README.md) | Viabilidad del DMA interno de `NEORV32` sobre `AXI` |
| | [`soc_echo_common`](experiments/soc_echo_common/README.md) | Protocolo `AXI-Echo` común `NEORV32` vs `PULPissimo` (sec. 6.3) |
| | [`kalagi_os4x4`](experiments/kalagi_os4x4/README.md) | Arreglo sistólico `4×4` OS (Kalagi et al., 2026) y barrido hasta `8×8` |
| | [`axi_gemm`](experiments/axi_gemm/README.md) | `GEMM-4x4` integrado en C vs `AXI` (incluye guía paso a paso) |
| | [`conv_dataflows`](experiments/conv_dataflows/README.md) | Comparación `OS`/`WS`/`RS` y capa `VWW-3x3` |
| | [`vww_tile`](experiments/vww_tile/README.md) | Tesela INT8 de *Visual Wake Words* (`MobileNetV1`) |
| | [`vww_axi`](experiments/vww_axi/README.md) | Capa puntual `VWW-1x1` (`dot4` CFU, residencia y requantización INT8) |
| **Consolidados y réplicas** | [`baseline_replicas`](experiments/baseline_replicas/README.md) | Réplicas iniciales (`conv1d-l64/l2048`, `sainz_*`, `sabatini_kv260`, `XLR8ML_DMA`) |
| | [`design_matrix`](experiments/design_matrix/README.md) | Matriz consolidada `v2 + VDMEM C≥4 + Z2_xcfu`, geometrías A/B/C/D y métricas normalizadas |

---

## Arranque rápido

```powershell
# Compilar y validar en Windows (Vivado/Vitis 2024.2) + Docker (para Conv1D/GHDL)
.\tools\setup-env.ps1
.\tools\setup-env.ps1 -Check XSim
```

Consulta [docs/03_Guia_Reproduccion_y_Placa.md](docs/03_Guia_Reproduccion_y_Placa.md) para el detalle completo de qué corre sin Docker y cómo validar en la Nexys A7-100T.
