# Graph Report - XLR8ML_Impl  (2026-12-01)

## Corpus Check
- 89 files · ~66,259 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 568 file(s) not represented in the graph (top: .csv 118, .log 104, .sha256 99)
- WARNING: 568 of 745 files seen (76%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 418 nodes · 760 edges · 46 communities (23 shown, 23 thin omitted)
- Extraction: 98% EXTRACTED · 2% INFERRED · 0% AMBIGUOUS · INFERRED: 13 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `0ea5fb8a`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- csv
- extract_vww_layer.py
- vww_axi/firmware/main.c
- re
- conv_dataflows/firmware/main.c
- prepare.py
- Comparación de flujos de datos OS, WS y RS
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
- clock_models.sv
- tb_vww_tile
- build-board-firmware.sh
- axi_echo/run.sh
- GUIA_FLUJO.md
- kalagi_os4x4/run.sh
- pulp_bootrom.sv
- vww_tile/run.sh
- sainz_cfu/README.md
- check-host.sh
- run-sim.sh script
- axi_dma_probe/README.md
- Arranque de NEORV32 en la Nexys A7-100T
- README.md
- Arreglo sistólico 4×4 de Kalagi
- Eco AXI común para NEORV32 y PULPissimo
- Banco simulado de transporte AXI en NEORV32
- GEMM 4×4 en C y a través de AXI
- Tesela INT8 de Visual Wake Words
- sainz_wishbone/README.md
- axi_gemm/summarize.py

## God Nodes (most connected - your core abstractions)
1. `main()` - 16 edges
2. `main()` - 14 edges
3. `extract_layer()` - 13 edges
4. `generate()` - 10 edges
5. `Capa puntual de Visual Wake Words en NEORV32` - 10 edges
6. `Comparación de flujos de datos OS, WS y RS` - 9 edges
7. `main()` - 9 edges
8. `main()` - 9 edges
9. `isolated_model()` - 8 edges
10. `main()` - 8 edges

## Surprising Connections (you probably didn't know these)
- `3. Leer una corrida` --references--> `gemm_axi()`  [INFERRED]
  experiments/axi_gemm/GUIA_FLUJO.md → experiments/axi_gemm/firmware/main.c
- `3. Leer una corrida` --references--> `gemm_sw()`  [INFERRED]
  experiments/axi_gemm/GUIA_FLUJO.md → experiments/axi_gemm/firmware/main.c
- `read()` --indirect_call--> `model()`  [INFERRED]
  experiments/vww_axi/validate_litert.py → experiments/kalagi_os4x4/summarize-sizes.py
- `read()` --indirect_call--> `model()`  [INFERRED]
  experiments/vww_tile/extract_vww_tile.py → experiments/kalagi_os4x4/summarize-sizes.py
- `vector()` --indirect_call--> `model()`  [INFERRED]
  experiments/vww_tile/extract_vww_tile.py → experiments/kalagi_os4x4/summarize-sizes.py

## Import Cycles
- None detected.

## Communities (46 total, 23 thin omitted)

### Community 0 - "csv"
Cohesion: 0.09
Nodes (21): main(), read_rows(), echo_cycles_per_byte(), main(), model(), read_measurements(), utilization(), draw() (+13 more)

### Community 1 - "extract_vww_layer.py"
Cohesion: 0.10
Nodes (26): c_array(), fnv32(), generate(), input_pixel(), layer_reference(), main(), occupied_block_hashes(), output_quantization() (+18 more)

### Community 2 - "vww_axi/firmware/main.c"
Cohesion: 0.09
Nodes (33): dma_copy(), main(), read_cycles(), run_case(), fill_pattern(), main(), read_cycles(), copy_dma_words() (+25 more)

### Community 3 - "re"
Cohesion: 0.11
Nodes (22): main(), records(), axi(), isolated(), read_record(), read_utilization(), schedules(), records() (+14 more)

### Community 4 - "conv_dataflows/firmware/main.c"
Cohesion: 0.18
Nodes (23): configure_requantizer(), convolve(), convolve_full_tile(), copy_calibrated(), copy_words(), cycle(), dma_copy(), fail_case() (+15 more)

### Community 5 - "prepare.py"
Cohesion: 0.20
Nodes (10): prepare(), prepare_conv_target(), prepare_packed_conv(), update(), neorv(), pulp(), replace(), shared_target() (+2 more)

### Community 6 - "Comparación de flujos de datos OS, WS y RS"
Cohesion: 0.13
Nodes (15): Barrido de tamaño de escritura, Carga agrupada, Ciclos internos en XSim, Comparación de flujos de datos OS, WS y RS, DMA de entrada y lectura por CPU, NEORV32 por AXI, Primera capa 3×3 de VWW, paso 2, Primera capa 3×3, recorrido completo (+7 more)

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
Cohesion: 0.18
Nodes (11): Estado y próximas tareas, Preparar el entorno en otro PC, Propuesta de diseño a partir de las mediciones, Proyecto Vivado y tesela de referencia, Referencia Conv1D de ECG, Repetir las pruebas de ECG, Reproducciones de referencia, Resultados comprobados (+3 more)

### Community 17 - "clock_models.sv"
Cohesion: 0.40
Nodes (3): xilinx_clk_mngr, xilinx_slow_clk_mngr, Diagnóstico del eco PULPissimo en XSim 2024.2

### Community 26 - "sainz_cfu/README.md"
Cohesion: 0.29
Nodes (5): Cómo repetirlo, Qué lógica se ejecutó, Resultado y ventana de medición, Réplica de latencia CFU de Sainz, run-in-container.sh script

### Community 31 - "axi_dma_probe/README.md"
Cohesion: 0.29
Nodes (4): Método, Repetir, Resultados, Viabilidad del DMA interno de NEORV32 sobre AXI

### Community 32 - "Arranque de NEORV32 en la Nexys A7-100T"
Cohesion: 0.18
Nodes (11): Arranque de NEORV32 en la Nexys A7-100T, Bitstream de diagnóstico, Compilar el firmware y ejecutar Vivado, Convolución 3×3 8×4 con retorno INT8, Estimación posimplementación de potencia, Programar y cotejar la placa, Prototipo integrado a 100 MHz, Regenerar el bitstream con el Tcl y la IMEM archivada (+3 more)

### Community 36 - "Arreglo sistólico 4×4 de Kalagi"
Cohesion: 0.29
Nodes (7): Arreglo sistólico 4×4 de Kalagi, Barrido de tamaño del arreglo, Medición aislada en Vivado, Qué mide el banco, Repetir en Docker, Síntesis aislada para la Nexys, Tráfico estimado para la capa VWW

### Community 38 - "Eco AXI común para NEORV32 y PULPissimo"
Cohesion: 0.33
Nodes (5): Eco AXI común para NEORV32 y PULPissimo, Evidencia, Línea base comprobada en NEORV32, Método, Repetir

### Community 41 - "Banco simulado de transporte AXI en NEORV32"
Cohesion: 0.40
Nodes (5): Banco simulado de transporte AXI en NEORV32, Llevarlo a la Nexys, Método, Repetir, Resultado en GHDL

### Community 42 - "GEMM 4×4 en C y a través de AXI"
Cohesion: 0.40
Nodes (5): GEMM 4×4 en C y a través de AXI, Mapa del periférico, Qué se compara, Repetir la prueba, Resultados

### Community 43 - "Tesela INT8 de Visual Wake Words"
Cohesion: 0.50
Nodes (3): Repetir en IIC-OSIC-TOOLS, Resultado comprobado, Tesela INT8 de Visual Wake Words

### Community 44 - "sainz_wishbone/README.md"
Cohesion: 0.50
Nodes (3): Entorno y repetición, Latencia Wishbone en el banco de Sainz, Resultados

### Community 45 - "axi_gemm/summarize.py"
Cohesion: 0.25
Nodes (4): main(), write_csv(), main(), write_csv()

## Knowledge Gaps
- **5 isolated node(s):** `xilinx_clk_mngr`, `xilinx_slow_clk_mngr`, `fpga_bootrom`, `exercise`, `tb_conv_dataflows`
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 155 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **23 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Comparación de flujos de datos OS, WS y RS` connect `Comparación de flujos de datos OS, WS y RS` to `README.md`?**
  _High betweenness centrality (0.059) - this node is a cross-community bridge._
- **What connects `xilinx_clk_mngr`, `xilinx_slow_clk_mngr`, `fpga_bootrom` to the rest of the system?**
  _5 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `csv` be split into smaller, more focused modules?**
  _Cohesion score 0.09446693657219973 - nodes in this community are weakly interconnected._
- **Why does `Capa puntual de Visual Wake Words en NEORV32` connect `Capa puntual de Visual Wake Words en NEORV32` to `README.md`?**
  _High betweenness centrality (0.055) - this node is a cross-community bridge._
- **Should `extract_vww_layer.py` be split into smaller, more focused modules?**
  _Cohesion score 0.10204081632653061 - nodes in this community are weakly interconnected._
- **Why does `Arranque de NEORV32 en la Nexys A7-100T` connect `Arranque de NEORV32 en la Nexys A7-100T` to `README.md`?**
  _High betweenness centrality (0.043) - this node is a cross-community bridge._
- **Should `vww_axi/firmware/main.c` be split into smaller, more focused modules?**
  _Cohesion score 0.08562367864693446 - nodes in this community are weakly interconnected._