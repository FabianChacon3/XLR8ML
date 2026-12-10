# Graph Report - XLR8ML_Impl  (2026-12-10)

## Corpus Check
- 174 files · ~194,492 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 913 file(s) not represented in the graph (top: .rpt 185, .log 168, .csv 148)
- WARNING: 913 of 1256 files seen (73%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 1138 nodes · 1965 edges · 111 communities (75 shown, 36 thin omitted)
- Extraction: 99% EXTRACTED · 1% INFERRED · 0% AMBIGUOUS · INFERRED: 15 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `fffc5f2b`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- plot_design_matrix.py
- extract_vww_layer.py
- vww_axi/firmware/main.c
- summarize_transport.py
- conv_dataflows/firmware/main.c
- prepare.py
- afib_vec_transport/firmware/main.c
- Capa puntual de Visual Wake Words en NEORV32
- conv_dataflow_tile
- generate_vectors.py
- axi_gemm/firmware/main.c
- XLR8ML · Pruebas de implementación
- xlr8ml_power_tb
- tb_tile_sweep
- build.sh
- pulp_echo_link
- pulp_tb
- 03_Comparacion_NEORV32_PULPissimo.md
- tb_vww_tile
- build-board-firmware.sh
- axi_echo/run.sh
- pathlib
- kalagi_os4x4/run.sh
- pulp_bootrom.sv
- vww_tile/run.sh
- sainz_cfu/README.md
- check-host.sh
- run-sim.sh script
- pulp_clock_legacy_xilinx.sv
- Arranque de NEORV32 en la Nexys A7-100T
- 00_Empezar_aqui.md
- Arreglo sistólico 4×4 de Kalagi
- Identificación de Brechas (Research Gaps) para la Redacción del Estado del Arte
- Banco simulado de transporte AXI en NEORV32
- tb_conv1d_sliding
- Tesela INT8 de Visual Wake Words
- sainz_wishbone/README.md
- axi_echo/summarize.py
- reference.py
- re
- docs/README.md
- ddr2_burst_tb
- firmware_e2e/main.c
- afib_scratchpad/firmware/main.c
- 2. Ruta de conceptos y seguimiento
- Clasificacion_estado_del_arte.md
- afib_profile/firmware/main.c
- Fichas de dataflow y Roofline para XLR8ML
- RTL Lint Report — AFib-Bal (`16×2`)
- summarize-sizes.py
- 05_Historial_documental/README.md
- afib_1d/firmware/main.c
- Documentación del proyecto XLR8ML
- Archivo complementario
- Optimizaciones y modelos
- Fichas de optimizaciones TinyML y modelos
- Confirmación de latencia mínima de CNN1, punto de cruce de `+Vec` y siguiente cuello de botella
- argparse
- PARTE 2 · GUÍA TÉCNICA PROFUNDA DEL ESTADO DEL ARTE (RESUMEN LARGO)
- Transporte de `+Vec` en AFib CNN1: CPU frente a MMIO y DMEM compartido
- Integración y runtimes
- Índice y clasificación de documentos
- ASIC y FPGA de referencia
- Acelerador 1D con ventana deslizante y acumulación residente (Bloque C)
- Fichas de ASIC y FPGAs de referencia para XLR8ML
- Fichas técnicas de XLR8ML
- Arquitecturas de aceleración TinyML para XLR8ML
- Detailed Resolution by Message Category
- 2. Plano de réplica
- vww_axi/summarize.py
- Plan de publicación de XLR8ML en 2027
- DMA AXI4 por ráfagas entre BRAM y DDR2
- GEMM 4×4 en C y a través de AXI
- Anclas de replicación
- Anclas de replicación en FPGA y RISC-V
- Papers a revisar:
- Matriz comparativa de diseños, versiones y eficiencia en XLR8ML
- extract_layer
- Timing Methodology, DRC, & f_max Audit Report — `AFib-Bal` (`16x2`)
- Roofline y exploración de mapeo
- NEORV32 y PULPissimo para XLR8ML
- l2_24k_tb
- Referencias pendientes de PDF
- PULPissimo v7.0.0 con 24 KiB de L2 en la Nexys
- PARTE 1 · BITÁCORA DE NUESTRA SESIÓN SOCRÁTICA
- Transporte DDR2 ↔ BRAM con NEORV32 y MIG
- Resolution Checklist
- XLR8ML por dentro
- Scratchpad compartido de AFib
- afib_1d/build.sh
- afib_profile/build.sh
- Reproducción de Sabatini et al. en Kria KV260

## God Nodes (most connected - your core abstractions)
1. `main()` - 26 edges
2. `main()` - 16 edges
3. `main()` - 16 edges
4. `cycle()` - 16 edges
5. `main()` - 15 edges
6. `Optimizaciones y modelos` - 15 edges
7. `Fichas de optimizaciones TinyML y modelos` - 15 edges
8. `main()` - 14 edges
9. `run_pool()` - 13 edges
10. `extract_layer()` - 13 edges

## Surprising Connections (you probably didn't know these)
- `3. Leer una corrida` --references--> `gemm_axi()`  [INFERRED]
  experiments/axi_gemm/GUIA_FLUJO.md → experiments/axi_gemm/firmware/main.c
- `3. Leer una corrida` --references--> `gemm_sw()`  [INFERRED]
  experiments/axi_gemm/GUIA_FLUJO.md → experiments/axi_gemm/firmware/main.c
- `Requantización INT8 dentro del periférico` --references--> `copy_calibrated()`  [INFERRED]
  experiments/conv_dataflows/README.md → experiments/conv_dataflows/firmware/main.c
- `generate()` --calls--> `isolated_model()`  [INFERRED]
  experiments/conv_dataflows/extract_vww_conv3x3.py → experiments/vww_axi/validate_litert.py
- `generate()` --calls--> `extract_layer()`  [INFERRED]
  experiments/conv_dataflows/extract_vww_conv3x3.py → experiments/vww_tile/extract_vww_tile.py

## Import Cycles
- None detected.

## Communities (111 total, 36 thin omitted)

### Community 0 - "plot_design_matrix.py"
Cohesion: 0.12
Nodes (16): load_rows(), main(), main(), read_rows(), draw(), load_runs(), main(), write_csv() (+8 more)

### Community 1 - "extract_vww_layer.py"
Cohesion: 0.18
Nodes (15): c_array(), fnv32(), generate(), input_pixel(), layer_reference(), main(), occupied_block_hashes(), output_quantization() (+7 more)

### Community 2 - "vww_axi/firmware/main.c"
Cohesion: 0.07
Nodes (41): dma_copy(), main(), read_cycles(), run_case(), fill_pattern(), main(), read_cycles(), copy_dma_words() (+33 more)

### Community 3 - "summarize_transport.py"
Cohesion: 0.19
Nodes (10): records(), summarize(), tile_metrics(), validate_activity(), write_sweep(), check_outputs(), main(), read_group() (+2 more)

### Community 4 - "conv_dataflows/firmware/main.c"
Cohesion: 0.09
Nodes (37): configure_requantizer(), convolve(), convolve_full_tile(), copy_calibrated(), copy_words(), cycle(), dma_copy(), fail_case() (+29 more)

### Community 5 - "prepare.py"
Cohesion: 0.15
Nodes (14): prepare(), prepare_conv_target(), prepare_packed_conv(), update(), neorv(), pulp(), replace(), shared_target() (+6 more)

### Community 6 - "afib_vec_transport/firmware/main.c"
Cohesion: 0.16
Nodes (43): avgpool_2ch(), bytes_diff(), conv1d_hw(), conv1d_hw_min(), conv1d_sw(), copy_words(), copy_words_min(), cycle() (+35 more)

### Community 7 - "Capa puntual de Visual Wake Words en NEORV32"
Cohesion: 0.14
Nodes (14): Barrido de residencia de pesos y punto de cruce, Capa 1×1 completa, Capa puntual de Visual Wake Words en NEORV32, CFU con producto punto de cuatro pares, Costo de los bancos en Vivado, Desglose de 16 bloques, DMA de activaciones con pesos residentes, Qué ciclos se miden (+6 more)

### Community 8 - "conv_dataflow_tile"
Cohesion: 0.22
Nodes (4): conv_dataflow_tile, dataflow_strip_case, exercise, tb_conv_dataflows

### Community 9 - "generate_vectors.py"
Cohesion: 0.39
Nodes (5): c_rows(), main(), reference(), write_header(), write_reference()

### Community 10 - "axi_gemm/firmware/main.c"
Cohesion: 0.22
Nodes (13): gemm_axi(), gemm_sw(), main(), next_int8(), pack4(), prepare_case(), read_cycles(), 1. Arrancar la misma prueba (+5 more)

### Community 11 - "XLR8ML · Pruebas de implementación"
Cohesion: 0.15
Nodes (13): Documentación, Estado y próximas tareas, Mapa del repositorio, Preparar el entorno en otro PC, Propuesta de diseño a partir de las mediciones, Proyecto Vivado y tesela de referencia, Referencia Conv1D de ECG, Repetir las pruebas de ECG (+5 more)

### Community 17 - "03_Comparacion_NEORV32_PULPissimo.md"
Cohesion: 0.11
Nodes (16): Aplicar las adaptaciones del ensayo, Preparar el checkout y los scripts FPGA, Regenerar los XCI y comprobar la cabida, Reproducir PULPissimo v7.0.0 en la Nexys A7-100T, Método, Repetir, Resultados, Viabilidad del DMA interno de NEORV32 sobre AXI (+8 more)

### Community 26 - "sainz_cfu/README.md"
Cohesion: 0.50
Nodes (4): Cómo repetirlo, Qué lógica se ejecutó, Resultado y ventana de medición, Réplica de latencia CFU de Sainz

### Community 31 - "pulp_clock_legacy_xilinx.sv"
Cohesion: 0.40
Nodes (4): pulp_clock_and2, pulp_clock_buffer, pulp_clock_inverter, pulp_clock_xor2

### Community 32 - "Arranque de NEORV32 en la Nexys A7-100T"
Cohesion: 0.17
Nodes (12): Acelerador Afib Conv1D 16×2 en el SoC (Bloque D), Arranque de NEORV32 en la Nexys A7-100T, Bitstream de diagnóstico, Compilar el firmware y ejecutar Vivado, Convolución 3×3 8×4 con retorno INT8, Estimación posimplementación de potencia, Programar y cotejar la placa, Prototipo integrado a 100 MHz (+4 more)

### Community 34 - "00_Empezar_aqui.md"
Cohesion: 0.14
Nodes (5): build_firmware.sh script, store, Costo de residencia de pesos B en la Nexys A7-100T, Repetir la comparación, run-in-container.sh script

### Community 36 - "Arreglo sistólico 4×4 de Kalagi"
Cohesion: 0.29
Nodes (7): Arreglo sistólico 4×4 de Kalagi, Barrido de tamaño del arreglo, Medición aislada en Vivado, Qué mide el banco, Repetir en Docker, Síntesis aislada para la Nexys, Tráfico estimado para la capa VWW

### Community 38 - "Identificación de Brechas (Research Gaps) para la Redacción del Estado del Arte"
Cohesion: 0.40
Nodes (5): Gap 1 — Falta de una comparación sistemática entre acople estrecho y acople desacoplado bajo el mismo workload, Gap 2 — La decisión de qué acelerar no está suficientemente conectada con un profiling previo de la aplicación, Gap 3 — Falta de evaluación conjunta de diferentes características de carga TinyML bajo una misma arquitectura experimental, Gap 4 — Falta de un marco homogéneo de evaluación que conecte rendimiento, movimiento de datos, recursos FPGA y costo de integración, Identificación de Brechas (Research Gaps) para la Redacción del Estado del Arte

### Community 41 - "Banco simulado de transporte AXI en NEORV32"
Cohesion: 0.40
Nodes (5): Banco simulado de transporte AXI en NEORV32, Llevarlo a la Nexys, Método, Repetir, Resultado en GHDL

### Community 42 - "tb_conv1d_sliding"
Cohesion: 0.40
Nodes (3): tb_conv1d_sliding, push_word, run_layer_test

### Community 43 - "Tesela INT8 de Visual Wake Words"
Cohesion: 0.50
Nodes (3): Repetir en IIC-OSIC-TOOLS, Resultado comprobado, Tesela INT8 de Visual Wake Words

### Community 44 - "sainz_wishbone/README.md"
Cohesion: 0.67
Nodes (3): Entorno y repetición, Latencia Wishbone en el banco de Sainz, Resultados

### Community 45 - "axi_echo/summarize.py"
Cohesion: 0.25
Nodes (4): main(), write_csv(), main(), write_csv()

### Community 46 - "reference.py"
Cohesion: 0.11
Nodes (22): avgpool_2ch(), conv1d_sw(), maxpool_2ch(), preact_relu(), residual_add(), run_oracle(), validate_log(), Evidencia y reproducción (+14 more)

### Community 47 - "re"
Cohesion: 0.16
Nodes (16): main(), main(), validate_cnn4(), validate_minimal(), validate_sweep(), axi(), isolated(), read_record() (+8 more)

### Community 48 - "docs/README.md"
Cohesion: 0.21
Nodes (8): Anclas de replicación FPGA/RISC-V, Fundamentos de dataflow y Roofline, Integración RISC-V y runtimes, Optimizaciones TinyML y modelos, Referencias ASIC y FPGA de gama alta, Copias de PDFs verificadas por SHA-256, Lecturas y material complementario, Biblioteca local de PDFs

### Community 49 - "ddr2_burst_tb"
Cohesion: 0.09
Nodes (9): ddr2_burst_master, ddr2_burst_mmio, ddr2_burst_tb, load, round_trip, store, transfer, ddr2_burst_top (+1 more)

### Community 50 - "firmware_e2e/main.c"
Cohesion: 0.21
Nodes (20): avgpool_2ch(), conv1d_hw(), conv1d_sw(), copy_words(), cycle(), dense_3(), fill_i8(), fill_qparams() (+12 more)

### Community 51 - "afib_scratchpad/firmware/main.c"
Cohesion: 0.21
Nodes (21): avgpool_2ch(), conv1d_hw(), conv1d_sw(), copy_words(), cycle(), dense_3(), fill_i8(), fill_qparams() (+13 more)

### Community 52 - "2. Ruta de conceptos y seguimiento"
Cohesion: 0.09
Nodes (22): 1. Qué replicar, historia del proyecto y qué queda por hacer, 2. Ruta de conceptos y seguimiento, 3. Experimento mínimo y criterios para continuar, A. SoC, acoplamiento y movimiento de datos, B. Tecnologías y presupuesto físico, C. Aritmética y operadores, Cómo está organizada la biblioteca, D. Dataflow, teselas y Roofline (+14 more)

### Community 53 - "Clasificacion_estado_del_arte.md"
Cohesion: 0.12
Nodes (15): Criterio de clasificación, EJE 1 — Fundamentos de Dataflow, Reuso de Datos y Memory Wall, EJE 2 — Optimización de Carga: Sparsity, Quantization y Mixed-Precision, EJE 3 — Co-diseño HW/SW e Integración en RISC-V, EJE 4 — Metodología, Perfilamiento, Runtimes y Exploración del Espacio de Diseño, EJE 5 — Casos Especiales de Flexibilidad y Reconfiguración, La narrativa final que recomiendo para el Estado del Arte, Prioridad de lectura (+7 more)

### Community 54 - "afib_profile/firmware/main.c"
Cohesion: 0.27
Nodes (20): avgpool1d(), bench_avg(), bench_conv(), bench_dense(), bench_max(), bench_vec(), conv1d_mac(), cycle() (+12 more)

### Community 55 - "Fichas de dataflow y Roofline para XLR8ML"
Cohesion: 0.10
Nodes (19): Chan Park, Sungkyung Park y Chester Sungchung Park, IEEE Access 2020, Chen, Emer y Sze, IEEE Micro 2017, Chen, Emer y Sze, ISCA 2016, Chen, Krishna, Emer y Sze, IEEE JSSC 2017, Emer, Sze y Chen, tutorial ISCA 2019, Eyeriss y el análisis de row-stationary, Fichas de dataflow y Roofline para XLR8ML, Fornt, Fontova-Musté, Caro, Abella, Moll, Altet y Studer, IEEE TVLSI 2023 (+11 more)

### Community 56 - "RTL Lint Report — AFib-Bal (`16×2`)"
Cohesion: 0.11
Nodes (16): 10–11. Unused Signals — `ASSIGN-6` (`xlr8ml_nexys_top.vhd`), 1. Arithmetic Overflow / Width Truncation — `ASSIGN-1`, 2–4. Unused Signal Bits — `ASSIGN-6` (`conv1d_sliding_tile.sv`), 5–9. Missing Async Reset — `RESET-2` (`xlr8ml_axi_conv1d_target.vhd`), Combinatorial Loop Flagged on Record — `INFER-4` (Vendored NEORV32), Critical Warnings (All 3 Reported Individually), Enable Contains Synchronous Reset — `RESET-3` (Vendored NEORV32), Mixed Signed/Unsigned Arithmetic — `ASSIGN-2` (XLR8ML) (+8 more)

### Community 57 - "summarize-sizes.py"
Cohesion: 0.22
Nodes (7): echo_cycles_per_byte(), main(), model(), read_measurements(), utilization(), analyze(), main()

### Community 58 - "05_Historial_documental/README.md"
Cohesion: 0.27
Nodes (4): Bitácora de Estudio y Guía Técnica del Estado del Arte — Proyecto XLR8ML, Fichas originales por grupo, Lecturas complementarias de XLR8ML, Notas y análisis anteriores

### Community 59 - "afib_1d/firmware/main.c"
Cohesion: 0.28
Nodes (17): cfg_layer(), conv1d_c(), copy_words(), cycle(), fill_i8(), fill_qparams(), fnv1a(), lcg_i8() (+9 more)

### Community 60 - "Documentación del proyecto XLR8ML"
Cohesion: 0.40
Nodes (5): Abrir la biblioteca local, Documentación del proyecto XLR8ML, Mapa documental, Por dónde empezar, Reproducibilidad y mantenimiento

### Community 61 - "Archivo complementario"
Cohesion: 0.12
Nodes (16): 01 · Anclas de Replicacion FPGA RISCV, 02 · Fundamentos Dataflow y Roofline, 03 · RISCV Integracion y Runtimes, 04 · Optimizaciones TinyML y Modelos, 05 · Referencia ASIC y FPGA Gama Alta, Archivo complementario, Biblioteca técnica, Catálogo de lecturas de XLR8ML (+8 more)

### Community 62 - "Optimizaciones y modelos"
Cohesion: 0.13
Nodes (15): Cao et al., HMSA (2025), Dai et al., HWSA (2025), Fajardo et al., CNN para fibrilación auricular (2025), Heo et al., Sparse Periodic Systolic Dataflow (2022), Howard et al., MobileNets (2017), Kim et al., TinyCES (2023), Lin et al., Tiny Machine Learning Progress and Futures (2023), Mentzos et al., R2T-Tiny (2025) (+7 more)

### Community 63 - "Fichas de optimizaciones TinyML y modelos"
Cohesion: 0.13
Nodes (15): Cao et al., HMSA (2025), Dai et al., HWSA (2025), Fajardo et al., CNN para fibrilación auricular (2025), Fichas de optimizaciones TinyML y modelos, Heo et al., Sparse Periodic Systolic Dataflow (2022), Howard et al., MobileNets (2017), Kim et al., TinyCES (2023), Lin et al., Tiny Machine Learning Progress and Futures (2023) (+7 more)

### Community 64 - "Confirmación de latencia mínima de CNN1, punto de cruce de `+Vec` y siguiente cuello de botella"
Cohesion: 0.13
Nodes (15): 0. Control de versiones y conservación del repositorio, 1.1 Qué incluye y qué excluye la ventana medida, 1.2 Resultados mínimos de CNN1 (4 casos en XSim 2024.2 @ 100 MHz), 1.3 Comparación frente a las cifras archivadas e impacto de quitar la instrumentación, 1. Confirmación de latencia de CNN1 con medición mínima, 2.1 Diseño del barrido y diferencia frente a las pruebas de bordes, 2.2 Menor tamaño ganador por ruta y efecto de la forma, 2.3 Puntos representativos (del tamaño mínimo a formas reales de CNN1 y CNN4) (+7 more)

### Community 65 - "argparse"
Cohesion: 0.21
Nodes (6): main(), records(), main(), replace_once(), main(), replace_once()

### Community 66 - "PARTE 2 · GUÍA TÉCNICA PROFUNDA DEL ESTADO DEL ARTE (RESUMEN LARGO)"
Cohesion: 0.14
Nodes (14): 1.1 Por qué mover datos cuesta más que calcular, 1.2 Taxonomía profunda de *Dataflows* (Flujos de Datos), 1.3 Modelo *Roofline*, CCR, *Tiling* e `im2col` en línea, 2.1 Conv2D densa vs. Convoluciones Separables (*Depthwise* + *Pointwise*), 2.2 Cuantización INT8/INT32 y equivalencia *bit-exact*, 2.3 *Sparsity* y Precisión Mixta: el costo oculto del control, 3.1 Acople Estrecho vs. Acople Desacoplado, 3.2 El dilema de tus ecosistemas candidatos: NEORV32 vs. PULPissimo (+6 more)

### Community 67 - "Transporte de `+Vec` en AFib CNN1: CPU frente a MMIO y DMEM compartido"
Cohesion: 0.14
Nodes (14): 1. Control histórico B (ventana separada), 2.1 Comparativa global A vs B vs C (ventana limpia), 2.2 Diagnóstico del transporte MMIO en B (criterio > 10 % para crear C), 2.3 Desglose por tipo de operador en CNN1, 2. Resultados CNN1 E2E en ventana limpia (XSim 2024.2 @ 100 MHz), 3. Contraste de operador CNN4 (`residual_add(65,16)`), 4. Arquitectura de la Variante C (`dmem`) y pruebas de bordes, 5. Síntesis, P&R, lint, DRC y metodología en Vivado 2024.2 (100 MHz) (+6 more)

### Community 68 - "Integración y runtimes"
Cohesion: 0.15
Nodes (13): Colombo et al. 2026 · PULP Cluster, Snitch Cluster y Spatz, Garofalo et al. 2022 · DARKSIDE, Garofalo et al. · PULP-NN, Integración y runtimes, Kalapothas et al. 2023 · Encuesta del ecosistema, Li et al. 2026 · ZTA-Q, Louis et al. 2019 · TensorFlow Lite sobre RISC-V, Lu et al. 2025 · Precisión mixta con PCMA (+5 more)

### Community 69 - "Índice y clasificación de documentos"
Cohesion: 0.06
Nodes (32): Garofalo et al. 2022 · DARKSIDE, Garofalo et al. · PULP-NN, Integración RISC-V y runtimes de inferencia, Kalapothas et al. 2023 · Encuesta del ecosistema, Li et al. 2026 · ZTA-Q, Louis et al. 2019 · TensorFlow Lite sobre RISC-V, Lu et al. 2025 · Precisión mixta con PCMA, Manor y Greenberg 2022 (+24 more)

### Community 70 - "ASIC y FPGA de referencia"
Cohesion: 0.17
Nodes (12): Acceso a memoria y sparsity en una FPGA distinta, ASIC y FPGA de referencia, Bosio, Minnella, Urso, Casu, Lavagno, Lazarescu y Pasini, IEEE TCAD 2025, Compilación a dataflow y diseño HLS, Coutinho y Oliveira, SBMO/IEEE MTT-S IMOC 2025, Giordano, Doshi, Lu y Murmann, ACM ASPLOS 2024, Kamaleldin, Aouinti y Göhringer, IEEE Transactions on Computers 2026, Krishna et al., IEEE Internet of Things Journal 2024 (+4 more)

### Community 71 - "Acelerador 1D con ventana deslizante y acumulación residente (Bloque C)"
Cohesion: 0.40
Nodes (5): 1. Punto de cruce 1D (`K=16`, `C_in=2`, `C_out=2`, `stride=1`), 2. Capas reales y modelos `CNN1` / `CNN4` (Fajardo et al., 2025), 3. Síntesis OOC en Vivado 2024.2 (`100 MHz`, `xc7a100tcsg324-1`), Acelerador 1D con ventana deslizante y acumulación residente (Bloque C), Reproducción

### Community 72 - "Fichas de ASIC y FPGAs de referencia para XLR8ML"
Cohesion: 0.17
Nodes (12): Acceso a memoria y sparsity en una FPGA distinta, Bosio, Minnella, Urso, Casu, Lavagno, Lazarescu y Pasini, IEEE TCAD 2025, Compilación a dataflow y diseño HLS, Coutinho y Oliveira, SBMO/IEEE MTT-S IMOC 2025, Fichas de ASIC y FPGAs de referencia para XLR8ML, Giordano, Doshi, Lu y Murmann, ACM ASPLOS 2024, Kamaleldin, Aouinti y Göhringer, IEEE Transactions on Computers 2026, Krishna et al., IEEE Internet of Things Journal 2024 (+4 more)

### Community 73 - "Fichas técnicas de XLR8ML"
Cohesion: 0.40
Nodes (5): Fichas técnicas de XLR8ML, Prioridad alta, Prioridad baja, Prioridad media, Referencias pendientes de Consensus y otras guías

### Community 74 - "Arquitecturas de aceleración TinyML para XLR8ML"
Cohesion: 0.20
Nodes (10): 1. Mapa de plataformas y nodos, 2. Taxonomía de flujos de datos y memoria, 3. Acoplamiento y alcance de la medición, 4. Tabla maestra comparativa, Arquitecturas de aceleración TinyML para XLR8ML, ASIC y evaluaciones en bibliotecas de celdas, Carga y aritmética, FPGA de bajo y mediano costo (+2 more)

### Community 75 - "Detailed Resolution by Message Category"
Cohesion: 0.22
Nodes (8): 1. `[Synth 8-7193]` Integer Conversion Truncation (`1` warning — Project RTL, Actionable), 2. `[Synth 8-3936]` Unconnected Internal Register Trimmed (`9` warnings), 3. `[Synth 8-3917]` Constant-Driven Design Ports (`25` warnings — AXI Integration), 4. `[Synth 8-3332]`, `[Synth 8-6014]`, `[Synth 8-7129]` Vendor NEORV32 Pruning (`187` warnings — Benign), 5. `[Synth 8-7080]` Parallel Synthesis Threshold (`1` warning — Tool Status), Detailed Resolution by Message Category, Executive Summary & Checklist Accounting, RTL Elaboration Analysis Report — `AFib-Bal` (`xlr8ml_nexys_top`)

### Community 76 - "2. Plano de réplica"
Cohesion: 0.22
Nodes (9): 1. Decisión arquitectónica, 2.1 Artefacto de referencia y adaptación, 2.2 Contrato numérico, 2.3 Implementación, medición y reproducción, 2.4 Comparación con Yıldırım y Öztürk, 2. Plano de réplica, 3. Ruta de exploración y criterios de publicación, Decisión arquitectónica, réplica y exploración de XLR8ML (+1 more)

### Community 77 - "vww_axi/summarize.py"
Cohesion: 0.50
Nodes (6): hybrid_metrics(), main(), phase_metrics(), read_record(), resident_metrics(), write_record()

### Community 78 - "Plan de publicación de XLR8ML en 2027"
Cohesion: 0.25
Nodes (8): Calendario de preparación, Convocatorias y requisitos, Cómo usar el PDF recién incorporado, Evidencia que debe sobrevivir a la revisión, Otras conferencias que encajan con XLR8ML, Plan de publicación de XLR8ML en 2027, Qué sede elegir, Revistas con envío regular

### Community 79 - "DMA AXI4 por ráfagas entre BRAM y DDR2"
Cohesion: 0.25
Nodes (8): Arquitectura, Carga directa al scratchpad, CNN1 con entrada en DDR2, DMA AXI4 por ráfagas entre BRAM y DDR2, Mapa del host, Reproducción, Resultados en XSim, Área en Vivado 2024.2

### Community 80 - "GEMM 4×4 en C y a través de AXI"
Cohesion: 0.40
Nodes (5): GEMM 4×4 en C y a través de AXI, Mapa del periférico, Qué se compara, Repetir la prueba, Resultados

### Community 81 - "Anclas de replicación"
Cohesion: 0.29
Nodes (7): Anclas de replicación, Design and FPGA Implementation of CNN Accelerator with RISC-V for System-on-Chip 2025, Galetakis et al. EDGE 2023, Kalagi et al. 2026, Sainz-Estebanez et al. 2024, SynapticCore-X de Parameshwara 2025, Yıldırım y Öztürk 2025

### Community 82 - "Anclas de replicación en FPGA y RISC-V"
Cohesion: 0.29
Nodes (7): Anclas de replicación en FPGA y RISC-V, Design and FPGA Implementation of CNN Accelerator with RISC-V for System-on-Chip 2025, Galetakis et al. EDGE 2023, Kalagi et al. 2026, Sainz-Estebanez et al. 2024, SynapticCore-X de Parameshwara 2025, Yıldırım y Öztürk 2025

### Community 83 - "Papers a revisar:"
Cohesion: 0.29
Nodes (7): Fabian:, Jaiver:, Lectura Opcional, Lectura Opcional, Maybe, Papers a revisar:, Recomendaciones

### Community 84 - "Matriz comparativa de diseños, versiones y eficiencia en XLR8ML"
Cohesion: 0.40
Nodes (5): 1. Familia `VWW 1×1` (`K=8`, `16 bloques = 1.024 salidas` en Nexys A7-100T), 2. Familia Convolución `2D 3×3 → 1D` y versiones de `AFib Conv1D`, 3. Auditoría de calidad (`vivado-rtl-lint` / DRC / Methodology) y lecciones de arquitectura, Figuras comparativas generadas, Matriz comparativa de diseños, versiones y eficiencia en XLR8ML

### Community 85 - "extract_layer"
Cohesion: 0.81
Nodes (7): extract_layer(), dereference(), field(), quantization(), read(), scalar(), vector()

### Community 86 - "Timing Methodology, DRC, & f_max Audit Report — `AFib-Bal` (`16x2`)"
Cohesion: 0.33
Nodes (5): 1. Timing Closure & Maximum Frequency (`f_max`) Summary, 2. Methodology Checks (`report_methodology`), 3. DRC Audit (`report_drc` — `0` Errors), 4. Quantitative Cost-Benefit Projection for `AFib-MaxEff` vs `AFib-Bal`, Timing Methodology, DRC, & f_max Audit Report — `AFib-Bal` (`16x2`)

### Community 87 - "Roofline y exploración de mapeo"
Cohesion: 0.10
Nodes (20): Chan Park, Sungkyung Park y Chester Sungchung Park, IEEE Access 2020, Chen, Emer y Sze, IEEE Micro 2017, Chen, Emer y Sze, ISCA 2016, Chen, Krishna, Emer y Sze, IEEE JSSC 2017, Dataflow y Roofline, Emer, Sze y Chen, tutorial ISCA 2019, Eyeriss y el análisis de row-stationary, Fornt, Fontova-Musté, Caro, Abella, Moll, Altet y Studer, IEEE TVLSI 2023 (+12 more)

### Community 88 - "NEORV32 y PULPissimo para XLR8ML"
Cohesion: 0.33
Nodes (6): Comparación según el Plan TG, Ensayo para cerrar la comparación, Mediciones propias disponibles, NEORV32 y PULPissimo para XLR8ML, Preparación del destino PULPissimo, Variante de 24 KiB de L2

### Community 89 - "l2_24k_tb"
Cohesion: 0.40
Nodes (3): l2_24k_tb, l2_probe, exchange

### Community 90 - "Referencias pendientes de PDF"
Cohesion: 0.50
Nodes (4): Prioridad alta, Prioridad baja, Prioridad media, Referencias pendientes de PDF

### Community 92 - "PULPissimo v7.0.0 con 24 KiB de L2 en la Nexys"
Cohesion: 0.40
Nodes (5): Comprobación de los bancos en XSim, PULPissimo v7.0.0 con 24 KiB de L2 en la Nexys, Repetir la variante, Resultados de Vivado, Ventanas de memoria

### Community 93 - "PARTE 1 · BITÁCORA DE NUESTRA SESIÓN SOCRÁTICA"
Cohesion: 0.40
Nodes (5): 1.1 Diagnóstico inicial (Fase 0), 1.2 Conceptos validados en el Módulo 1 (Registro de avances), 1.3 Preguntas pendientes para cerrar el Módulo 1 (Retomar aquí), Hoja de ruta de los módulos restantes, PARTE 1 · BITÁCORA DE NUESTRA SESIÓN SOCRÁTICA

### Community 94 - "Transporte DDR2 ↔ BRAM con NEORV32 y MIG"
Cohesion: 0.40
Nodes (5): Comparación con los bancos anteriores, Método, Repetir, Resultados en XSim, Transporte DDR2 ↔ BRAM con NEORV32 y MIG

### Community 95 - "Resolution Checklist"
Cohesion: 0.50
Nodes (3): HAS RESOLUTION FILE, NO RESOLUTION FILE (use vivado_doc_search or own analysis), Resolution Checklist

### Community 97 - "XLR8ML por dentro"
Cohesion: 0.50
Nodes (4): Auditoría de las soluciones actuales, Diagrama de nivel superior, Qué conviene explorar, XLR8ML por dentro

### Community 99 - "Scratchpad compartido de AFib"
Cohesion: 0.67
Nodes (3): Evidencia, Reproducción, Scratchpad compartido de AFib

## Knowledge Gaps
- **13 isolated node(s):** `xilinx_clk_mngr`, `xilinx_slow_clk_mngr`, `fpga_bootrom`, `pulp_clock_and2`, `pulp_clock_buffer` (+8 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 529 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **36 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Fichas técnicas de XLR8ML` connect `Fichas técnicas de XLR8ML` to `Integración y runtimes`, `ASIC y FPGA de referencia`, `docs/README.md`, `Anclas de replicación`, `Roofline y exploración de mapeo`, `Optimizaciones y modelos`?**
  _High betweenness centrality (0.152) - this node is a cross-community bridge._
- **What connects `xilinx_clk_mngr`, `xilinx_slow_clk_mngr`, `fpga_bootrom` to the rest of the system?**
  _13 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `plot_design_matrix.py` be split into smaller, more focused modules?**
  _Cohesion score 0.12043010752688173 - nodes in this community are weakly interconnected._
- **Why does `Optimizaciones y modelos` connect `Optimizaciones y modelos` to `Fichas técnicas de XLR8ML`?**
  _High betweenness centrality (0.048) - this node is a cross-community bridge._
- **Should `vww_axi/firmware/main.c` be split into smaller, more focused modules?**
  _Cohesion score 0.07197763801537387 - nodes in this community are weakly interconnected._
- **Should `conv_dataflows/firmware/main.c` be split into smaller, more focused modules?**
  _Cohesion score 0.09358974358974359 - nodes in this community are weakly interconnected._
- **Should `Capa puntual de Visual Wake Words en NEORV32` be split into smaller, more focused modules?**
  _Cohesion score 0.14285714285714285 - nodes in this community are weakly interconnected._