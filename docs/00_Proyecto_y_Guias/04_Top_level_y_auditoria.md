# XLR8ML por dentro

La CPU ejecuta la red y decide cuándo llamar al acelerador. Conv1D calcula las convoluciones y `+Vec` resuelve operaciones de activaciones. La DMEM guarda los datos de trabajo. El scratchpad permite que Conv1D use directamente esa memoria; la variante C extiende ese acceso a `+Vec`. DDR2 añade capacidad externa para los datos que queramos traer por bloques.

Actualización documental del **21 de diciembre de 2026**: se cerraron las **7 evaluaciones no físicas** pendientes ([Auto-Tile multicanal](../../experiments/afib_multichannel_autotile/README.md), [`z-score` co-diseño](../../experiments/afib_zscore_opt/README.md), [DDR2 dual-clock integrado](../../experiments/ddr2_integrated_soc/README.md), [`RV32IMC`](../../experiments/afib_rvc_eval/README.md), [SDF posruteo](../../experiments/sdf_timing_sim/README.md) y [RISCOF `62/63`](../../experiments/riscof_compliance/README.md)). La validación física en la Nexys A7-100T sigue pendiente.

## Diagrama de nivel superior

```mermaid
flowchart LR
    subgraph SOC["Nexys A7-100T · FPGA"]
        Clock["Reloj y reset"] --> CPU["CPU NEORV32"]
        IMEM["IMEM · programa"] --> CPU
        CPU <-->|Cargas y escrituras| DMEM["DMEM · 64 KiB de BRAM"]
        CPU <-->|XBUS| AXI["Puente AXI4 y selector"]
        AXI <-->|Registros MMIO| ACC["Conv1D + Vec · DSP y BRAM local"]
        DMEM <-.->|Puerto B: Conv1D o Vec en variante C| ACC
        CPU --> UART["UART · resultados"]
        AXI -.->|Sólo en el banco DDR2| DMA["DMA propio · búfer BRAM de 8 KiB"]
        DMA -.->|Modo directo, puerto B| DMEM
        DMA <-->|Ráfagas AXI4| MIG["Controlador MIG y PHY"]
    end
    MIG <-->|Bus físico x16| DDR["DDR2 externa · 128 MiB"]
```

- **AFib original.** NEORV32 envía los datos y las órdenes a Conv1D por registros MMIO. El mismo top puede seleccionar GEMM o Conv2D en otros builds. [Top RTL original](../../board/neorv32_bringup/xlr8ml_nexys_top.vhd) · [Lanzador de placa](../../board/neorv32_bringup/README.md)
- **AFib con scratchpad.** Conv1D lee y escribe activaciones por el segundo puerto de DMEM. El firmware conserva el despacho por MMIO, la carga de pesos y el acceso a `+Vec`. Este diseño tiene bitstream enrutado a 100 MHz. [Variante y contratos de memoria](../../experiments/afib_scratchpad/README.md)
- **AFib con `+Vec` por DMEM (variante C).** Conv1D y `+Vec` comparten el puerto de memoria, con selección según la operación. El ensayo compara esta ruta con CPU y MMIO y conserva la paridad con el oráculo. [Arquitectura y resultados](../../experiments/afib_vec_transport/README.md)
- **Banco DDR2 de CNN1.** En el modo de referencia, MIG entrega los datos al búfer del DMA y la CPU los copia a DMEM. En el modo directo, el DMA escribe en el puerto B de DMEM y Conv1D usa esa entrada al terminar la transferencia. El ensayo usa unos 81,25 MHz. [RTL del subsistema](../../experiments/ddr2_burst_dma/ddr2_burst_top.sv) · [Carga directa](../../experiments/ddr2_burst_dma/README.md#carga-directa-al-scratchpad)

## Qué conviene explorar

1. **Usar el perfil ya medido para elegir la siguiente mejora.** El banco histórico del scratchpad registró 181.245 ciclos dentro de Conv1D y 1.071.881 fuera. El estudio posterior ya llevó `+Vec` a DMEM y midió la variante C en 394.370 ciclos con una ventana mínima. Esa cifra y las corridas instrumentadas usan ventanas distintas. Consulta el [desglose y siguiente cuello de botella](../../experiments/afib_vec_transport/README_MINIMAL_SWEEP.md#3-siguiente-cuello-de-botella-en-la-variante-c-394370-ciclos) antes de modificar Dense, despacho o transporte.
2. **Usar DDR2 para estudiar el límite de capacidad.** Extender la carga directa a pesos o tensores que excedan la memoria interna, y medir ciclos y bytes por fase. Si la transferencia domina, probar dos búferes para solapar carga y cálculo. Comparar con el mismo caso, reloj y oráculo. [Medición en CNN1](../../experiments/ddr2_burst_dma/README.md#cnn1-con-entrada-en-ddr2)
3. **Validar lo que ya está listo para placa.** Cuando la Nexys esté disponible, empezar por el bitstream de AFib con scratchpad y su control MMIO. Registrar las huellas del bitstream y del firmware, los logits por UART y los ciclos. Para el SoC con DDR2, el hito físico añade su propia implementación, cierre de reloj y comprobación de calibración. [Procedimiento JTAG y UART](../../board/neorv32_bringup/README.md#programar-y-cotejar-la-placa)

Duplicar carriles queda detrás de ese perfil. De `MaxEff16` a `MaxEff32` se pasó de 40 a 72 DSP para reducir la latencia histórica de 16,48 a 15,59 ms. `MaxEff16` conserva la mejor relación de inferencias por segundo por LUT entre las cuatro variantes MMIO de AFib. [Matriz de diseños](../../results/design_matrix/README.md)

## Auditoría de las soluciones actuales

Las soluciones se construyen con RTL y lanzadores Tcl. El cotejo usa los informes de Vivado y las capturas archivadas de simulación. Para AFib se volvió a ejecutar el oráculo Python con los registros, y para VWW se comprobó la huella de las salidas con la referencia del banco.

| Solución | Evidencia comprobada | Alcance |
|---|---|---|
| AFib `MinArea`, `Bal`, `MaxEff16` y `MaxEff32` | Los cuatro registros de CNN1 pasan el oráculo. Tienen bitstreams e informes de enrutado a 100 MHz. | Los tiempos son de XSim con datos de prueba. El área procede de Vivado. [Matriz y compendio](../../results/design_matrix/README.md) |
| AFib `MaxEff32` con scratchpad | El lanzador reubicado vuelve a dar 1.253.126 ciclos y logits `[46, 1, 1]`. La implementación repite 6.957 LUT, 22,5 BRAM36 equivalentes, 72 DSP y WNS de +0,748 ns. | El control MMIO comparable dio 1.599.428 ciclos con el mismo GCC. La matriz anterior registra 1.558.746 ciclos en otro build. [Control y repetición](../../experiments/afib_scratchpad/README.md#evidencia) |
| AFib con `+Vec` por DMEM (variante C) | La ventana mínima de CNN1 registra 394.370 ciclos y logits `[46, 1, 1]`; el barrido aislado verifica 46 combinaciones. | Son resultados archivados de XSim a 100 MHz. El informe explica la diferencia frente a los 513.539 ciclos instrumentados. [Medición mínima y barrido](../../experiments/afib_vec_transport/README_MINIMAL_SWEEP.md) |
| VWW con salida INT8 segmentada | Pasan las 1.024 salidas del SoC simulado y las 36.864 del operador completo. El bitstream VWW576 tiene informe posruteo. | Los 82.097 ciclos corresponden a 16 bloques en el SoC. La simulación de 576 bloques corresponde al banco de operador. [Mediciones y bitstream](../../board/neorv32_bringup/README.md#salida-int8-segmentada-en-el-soc) |
| DDR2 por CPU y DMA interno | Se regeneraron el CSV y las medianas desde 24 idas y vueltas válidas. | El ensayo mide transacciones individuales de 4, 64 y 256 B. El posproceso registró un error de visualización de ondas del ejemplo de MIG después del `PASS`. [Resultados de transporte](../../experiments/ddr2_transport/README.md#resultados-en-xsim) |
| DDR2 con ráfagas | El banco verificó cinco idas y vueltas, y los tres registros de CNN1 pasan el oráculo. El subsistema MIG y DMA ocupó 5.399 LUT y dos BRAM36 en síntesis. | La prueba CNN1 carga una entrada de 2.052 B. El área del SoC completo con ambos bloques queda pendiente de posruteo. [Resultados, recursos y comandos](../../experiments/ddr2_burst_dma/README.md) |
| DDR2 directo al scratchpad | XSim verificó las 513 escrituras a DMEM, cero lecturas de la CPU al búfer intermedio y los logits de CNN1. | El DMA y el scratchpad comparten `ui_clk` durante la carga. Quedan pendientes el posruteo del sistema integrado y la prueba en placa. [Resultados del modo directo](../../experiments/ddr2_burst_dma/README.md#carga-directa-al-scratchpad) |
| PULPissimo de referencia | La variante de 24 KiB cabe y se enrutó. El informe archivado marca WHS de −0,276 ns y el banco de transporte queda en 0 ps. El desglose jerárquico muestra `~34.700 LUT` fuera del núcleo (descarta también Ibex por área). | Sirve para contrastar recursos y estado de integración. [Comparación de SoC](03_Comparacion_NEORV32_PULPissimo.md) |
| Validación del ecosistema (`10/10`) | Auditoría SHA-256 (`18/18` `neorv32_cpu*.vhd` intactos) y suite dirigida `10/10 PASS` sobre `afib_real_e2e` (`REG_VEC_ADD_CFG = 0x118`) con oráculo externo Python (`generate_oracle.py`). Corrigió autocomparación RV32M y dos bugs previos en `run_conv_once()`. | Simulación conductual XSim a 100 MHz; no sustituye una corrida local de `RISCOF` ni el cotejo físico. [Reporte y evidencia](../../experiments/ecosystem_validation/README.md) |
| Exploración ISA/microarq. NEORV32 | Barrido `N0–N7` (`RV32I`, `M` lento/rápido, `FAST_MUL_REGS=1/2`, `C`, `Zba/Zbb/Zicond`, `Xcfu`, `Zfinx` + `N2_softfloat`) en XSim y P&R Vivado 2024.2 con GCC 13.3.0 común. | Respalda `M`, `FAST_MUL/SHIFT`, `REGS=1` y `Xcfu` (`3,36×` en `Dense`); descarta `Zba/Zbb/Zicond` y `Zfinx`. [Reporte y gráfica](../../experiments/neorv32_isa_explore/README.md) |
| Auto-Tile multicanal + `PRELOAD_FAST v2` + `VDMEM C≥4` | `CNN1` idéntica (`103.688/103.688/103.682`), **`HAR-1D-CNN` 6/6** (`72.168` cyc, `0,72 ms`, `MaxPool` `28,9×`) y **`CNN4` real 3/3** (**`292.458` cyc, `2,92 ms`**, `VDMEM` `76.607` = `26,8×`, `0` *fallback* SW). `impl_unified`: **`14.735 LUT`**, `11.635 FF`, `26,5 BRAM`, `88 DSP`, **`WNS=+0,183 ns`**, `WHS=+0,088 ns`. | XSim bit-exacto + P&R Vivado 2024.2 @ `100 MHz`; backport MMIO verificado (`10/10 PASS`). [Reporte y gráfica](../../experiments/afib_multichannel_autotile/README.md) |
| Optimización `z-score Q12 → INT8` | `Z1_sw_opt` (`+0 LUT/DSP`): `230.194` cyc (`1,34×`). `Z2_xcfu` (`+303 LUT`, `+4 DSP`, `WNS=+0,052 ns`): `68.458 / 68.439` cyc alineado (`4,50×`, **`172,1k` E2E = `1,72 ms`**, `2,39×` E2E). | XSim bit-exacto + P&R Vivado 2024.2 @ `100 MHz` (`0/0` errores). [Reporte y gráfica](../../experiments/afib_zscore_opt/README.md) |
| `DDR2` integrado dual-clock + doble búfer | `xlr8ml_ddr2_soc_top` (`100 MHz ↔ 81,25 MHz`): **`20.034 LUT` (`31,60 %`)**, `17.356 FF`, `28,5 BRAM`, `84 DSP`, `WNS=+0,177 ns`, `WHS=+0,032 ns`, **`0` CDC críticos entre relojes**. Streaming *ping-pong* `3×4 KiB`: `35.115 → 30.362` cyc (`−13,54 %`, `2.272` cyc solapados). | P&R estático + `report_cdc` + XSim dual-clock con modelo Micron (`DDR2_DBL_PASS=1`). [Reporte y gráfica](../../experiments/ddr2_integrated_soc/README.md) |
| Evaluación `RISCV_ISA_C` (`RV32IMC`) | `.text+.rodata`: `29.752 → 27.636 B` (`−7,1 %`), pero **mismos `26,5 BRAM` (`8 RAMB36`)**, `+211 LUT`, `+3,16 %` ciclos `z-score`. | XSim + P&R en `afib_real_e2e`; veredicto: mantener `RISCV_ISA_C = false`. [Reporte](../../experiments/afib_rvc_eval/README.md) |
| Reset `xpm_cdc_async_rst` + gate-level posruteo / diagnóstico SDF | Top dedicado `xlr8ml_nexys_top_rstsync.vhd` (`DEST_SYNC_FF=4`), `-flatten_hierarchy full`: **`11.463 LUT`**, `22,5 BRAM`, `84 DSP`, **`WNS=+0,174 ns`**, **`WHS=+0,090 ns`**, `report_cdc`: **`All paths are Safely Timed.`** Netlist posruteo `--notimingchecks`: **`PASS`** (`237,665 µs`, `vh=fac4e471, ch=8f9824ab`). | Se demostró el bug `INTERCONNECT = 0 ps` de XSim 2024.2 sobre nombres escapados (`548.601 / 548.963 ps`, `362 ps` C→Q sin wire delay). [Reporte](../../experiments/sdf_timing_sim/README.md) |
| Cumplimiento formal `RISCOF` local | **`62/63 PASS`** (`39/39 I`, `8/8 M`, `1/1 Zifencei`, `14/15 privilege`). Única discrepancia: `ebreak.S` (`NEORV32` pone `mtval=0`, legal §3.1.16, vs `Spike` `mtval=PC`; `arch_test.h:1456` aborta). | Docker `xlr8ml-riscof:local` (`GHDL 5.0.1` vs `Spike 1.1.1-dev`, `riscv-arch-test 3.9.1`). [Reporte HTML y análisis](../../experiments/riscof_compliance/README.md) |

El bitstream es evidencia de implementación. Los ciclos y las huellas de salida provienen de simulación. Las cifras SAIF de la matriz estiman potencia a partir de una ventana de actividad simulada. En AFib, la paridad con el oráculo verifica la aritmética de los datos de prueba. Una evaluación de detección de fibrilación requiere pesos entrenados y una prueba con datos clínicos apropiados. [Ventana de potencia y alcance de la validación](../../board/neorv32_bringup/README.md#estimación-posimplementación-de-potencia) · [Referencia ECG](../../README.md#referencia-conv1d-de-ecg)

La comprobación con Vivado encontró cero destinos JTAG el 5 de diciembre de 2026. La validación en placa sigue pendiente. [Consulta JTAG](../../board/neorv32_bringup/results/jtag-2026-12-05-auditoria.log)
