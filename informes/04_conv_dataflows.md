# Informe Técnico — Experimento `conv_dataflows`

## 0. Papers de referencia

**Paper 1:** *Eyeriss: A Spatial Architecture for Energy-Efficient Dataflow for Convolutional Neural Networks* — Yu-Hsin Chen, Joel Emer, Vivienne Sze. ISCA 2016. DOI: 10.1109/ISCA.2016.40.

**Paper 2:** *Roofline-Model-Based Design Space Exploration for Dataflow Techniques of CNN Accelerators* — Chan Park, Sungkyung Park, Chester Sungchung Park. IEEE Access 2020. DOI: 10.1109/ACCESS.2020.3025550.

**Paper 3:** *An Energy-Efficient GeMM-Based Convolution Accelerator With On-the-Fly im2col* — Fornt, Fontova-Musté, Caro, Abella, Moll, Altet, Studer. IEEE TVLSI 2023. DOI: 10.1109/TVLSI.2023.3286122.

**Paper 4:** *Using Dataflow to Optimize Energy Efficiency of Deep Neural Network Accelerators* — Sze, Chen, Yang, Emer. IEEE Micro 2017 (tutorial/survey).

**Paper 5:** *Dataflow & Tiling Strategies in Edge-AI FPGA Accelerators: A Comprehensive Literature Review* — Zhaoqin Li. arXiv:2505.08992v3, 2025.

---

**¿Qué hacen los papers?**

**Eyeriss (Chen et al. 2016):** Propone el dataflow **row-stationary (RS)** para una arquitectura espacial (spatial architecture) con array de PEs, global buffer y DRAM off-chip. El RS minimiza el movimiento de datos energético explotando la reutilización local de pesos y activaciones (pixels del feature map) y minimizando el movimiento de sumas parciales. Compara RS con weight-stationary (WS), output-stationary (OS) y no local reuse (NLR). Resultados: RS es 1.4×–2.5× más eficiente energéticamente que otros dataflows en capas convolucionales de AlexNet, y al menos 1.3× en capas completamente conectadas (batch > 16). El paper incluye un chip fabricado que verifica el análisis energético.

**Park et al. (2020):** Presenta una exploración de espacio de diseño basada en el modelo roofline para cuatro dataflows: WS, OS, RS y NLR. Deriva expresiones de forma cerrada para throughput (GOPS), computation-to-communication ratio (CCR), uso de memoria on-chip y ancho de banda off-chip como funciones de los parámetros de la capa y del hardware. Simula capas de AlexNet y VGG-11 en un Virtex-7 VX485T. Conclusiones clave:
- Para capas con ofmap (output feature map) pequeño: **OS** es óptimo.
- Para capas con kernels de peso pequeños: **WS** es óptimo.
- Para capas con peso y ofmap pequeños: **RS** es óptimo.

**Fornt et al. (2023):** Propone un generador de ventanas im2col "on-the-fly" (feeder) que mantiene filas contiguas, selecciona posiciones del kernel y hace gather en registros, evitando materializar im2col explícito en memoria. Soporta stride y dilatación. Implementado en GF22FDX, 555 MHz, 284 GFLOP/s pico FP16.

**Sze et al. (2017):** Tutorial/survey que taxonomia los arreglos espaciales, la reutilización de pesos/activaciones/partial sums, y la jerarquía RF–GLB–DRAM.

**Li (2025):** Survey/preprint que taxonomia WS, OS, RS y NLR, jerarquías de memoria, bloqueo multinivel, y casos de FPGA. Introduce MAESTRO y Timeloop.

---

**¿Qué hace este experimento?** `conv_dataflows` compara los tres flujos de datos clásicos para aceleradores de convolución — **Output-Stationary (OS)**, **Weight-Stationary (WS)** y **Row-Stationary (RS)** — sobre la misma franja de convolución densa INT8. El bloque devuelve acumulados INT32. Se parametriza por flujo (`FLOW`), píxeles por franja (`LANES`), canales de entrada y salida, y tamaño cuadrado del filtro (`FILTER`).

**¿Qué cambia respecto a los papers?**

| Aspecto | Papers (Eyeriss, Park et al., Fornt et al.) | Este experimento (conv_dataflows) |
|---------|---------------------------------------------|-----------------------------------|
| **Dataflows comparados** | WS, OS, RS, NLR | OS, WS, RS (sin NLR) |
| **Dataflow principal de Eyeriss** | RS (row-stationary) como propuesta principal | Los tres se implementan en el mismo RTL parametrizado |
| **Hardware target** | ASIC 65nm (Eyeriss chip), Virtex-7 VX485T (Park), GF22FDX (Fornt) | Artix-7 XC7A100T (Nexys A7-100T), síntesis out-of-context |
| **Precisión** | No especificada como INT8/INT32 fija (Eyeriss usa 16 bits en el chip 2017) | INT8 activaciones/pesos, INT32 acumulados |
| **Núcleo RISC-V** | No hay (acelerador standalone o con CPU externa) | Integración con NEORV32 vía AXI (`run-axi.ps1`) |
| **im2col** | Eyeriss: no usa im2col explícito (dataflow nativo). Fornt: genera im2col on-the-wly en hardware | El periférico recibe franjas compactas por AXI; opcionalmente `-WindowFeeder` genera ventanas en CPU |
| **Métrica principal** | Eficiencia energética (data movement energy) | Ciclos por franja, GOPS útiles, tráfico de memoria (lecturas de activaciones/pesos) |
| **RS reutilización** | RS reutiliza filas de activaciones y pesos entre PEs mediante comunicación diagonal/horizontal | En este banco, el tráfico AXI externo es igual para los 3 flujos; el ahorro de RS es solo local (después de la transferencia AXI) |
| **Validación** | Chip fabricado (Eyeriss), simulación roofline (Park), simulación poslayout (Fornt) | XSim verifica 1.944 acumulados en 90 casos sobre 15 configuraciones vs. convolución directa de referencia |

## 1. Qué es el experimento

`conv_dataflows` compara los tres flujos de datos clásicos para aceleradores de convolución — **Output-Stationary (OS)**, **Weight-Stationary (WS)** y **Row-Stationary (RS)** — sobre la misma franja de convolución densa INT8. El bloque devuelve acumulados INT32. Se parametriza por flujo (`FLOW`), píxeles por franja (`LANES`), canales de entrada y salida, y tamaño cuadrado del filtro (`FILTER`).

## 2. Objetivo principal

Comparar el rendimiento (ciclos por franja, GOPS útiles) y el tráfico de memoria (lecturas de activaciones, pesos y sumas parciales) de los tres flujos de datos para identificar cuál es más eficiente en cada geometría de convolución, y validar el ahorro de lecturas de activaciones que promete RS (row-stationary) al reutilizar filas entre operaciones.

## 3. Implementación

- **RTL (SystemVerilog):** `conv_dataflow_tile.sv` — módulo parametrizado con tres generadores (`FLOW=0` OS, `FLOW=1` WS, `FLOW=2` RS). Geometría principal: 8 píxeles × 4 canales de salida con 32 multiplicadores en paralelo. También se probaron franjas 4×4 y un caso 4×3 con 5 canales de entrada.
  - **OS:** cada PE conserva una suma para un píxel y canal de salida; activaciones y pesos se comparten por filas y columnas.
  - **WS:** cada PE conserva un peso y lo reutiliza al pasar por los píxeles; árbol de suma por canales de entrada.
  - **RS:** retiene una fila de activaciones y una fila de pesos por canal en cada grupo; desplaza la ventana horizontal sobre esas filas.
- **Testbench:** `tb_conv_dataflows.sv` — envía franjas, compara con convolución directa de referencia (píxel × canal × filtro).
- **Síntesis:** `synthesize.tcl` — Vivado 2024.2, out-of-context para Artix-7 (xc7a100tcsg324-1), bloque 8×4 con filtro 3×3.
- **Simulación:** `simulate.tcl` — Vivado XSim 2024.2, 90 casos sobre 15 configuraciones, 1.944 acumulados verificados.
- **Interacción con NEORV32:** `run-axi.ps1` construye firmware en Docker y ejecuta los tres modos en Vivado XSim para Windows.
- **Lanzador:** `run.ps1` (PowerShell) — ejecuta XSim y síntesis para el bloque aislado.

## 4. Arquitectura general

```
Entrada: activaciones [STRIP × INPUT_CHANNELS × INT8]
Entrada: pesos [FILTER × FILTER × INPUT_CHANNELS × OUTPUT_CHANNELS × INT8]
      │
      ▼
conv_dataflow_tile (parametrizado por FLOW)
      │ 32 MACs en paralelo, acumuladores INT32
      ▼
Salida: resultados [LANES × OUTPUT_CHANNELS × INT32]
```

Tres flujos internos comparten la misma interfaz de franja y geometría de MAC, diferenciándose en qué dato se retiene localmente en cada PE.

## 5. Hallazgos

- XSim 2024.2 verificó **1.944 acumulados** en 90 casos sobre 15 configuraciones, todos comparados con convolución directa.
- OS obtuvo **4,76×** frente a C para acumulados INT32 (mejor modo).
- RS reduce las lecturas de activaciones del búfer de **576 a 240 B por franja** (58,3 % menos) para el caso 3×3.

### Ciclos internos por franja (8×4, 8 canales de entrada)

| Filtro | Flujo | Ciclos por franja | Ciclos de precarga | GOPS útiles |
|--------|-------|-------------------|--------------------|-------------|
| 1×1    | OS    | 9                 | 0                  | 5,69        |
| 1×1    | WS    | 10                | 1                  | 5,12        |
| 1×1    | RS    | 17                | 8                  | 3,01        |
| 3×3    | OS    | 73                | 0                  | 6,31        |
| 3×3    | WS    | 82                | 9                  | 5,62        |
| 3×3    | RS    | 103               | 30                 | 4,47        |

### Interacción AXI (8×4, 3×3, 8 canales de entrada, 4 franjas)

| Flujo | AXI total | Empaquetar/cargar | Arranque/sondaje | Leer/guardar | Datapath | C/AXI |
|-------|-----------|-------------------|------------------|--------------|----------|-------|
| OS    | 32.664    | 29.080            | 412              | 3.172        | 292      | 4,76× |
| WS    | 32.748    | 29.080            | 496              | 3.172        | 328      | 4,74× |
| RS    | 32.832    | 29.080            | 580              | 3.172        | 412      | 4,73× |

- C tomó **155.332 ciclos** para las cuatro franjas.
- Empaquetar y cargar representó **89,0 %** de la ventana AXI.
- RS ahorra lecturas locales pero el ahorro ocurre después de la transferencia AXI; en este banco los tres flujos reciben los mismos 240 B de activaciones y 288 B de pesos.

### Síntesis aislada (Artix-7, bloque 8×4, filtro 3×3)

| Flujo | LUT | FF | DSP | Teselas BRAM |
|-------|-----|----|-----|--------------|
| OS    | 3.865 | 5.269 | 32 | 0 |
| WS    | 2.122 | 6.290 | 32 | 0 |
| RS    | 2.697 | 6.299 | 32 | 0 |

## Ejecución verificada en Vivado 2025.2

La simulación XSim se ejecutó correctamente con Vivado 2025.2 en `C:\AMDDesignTools\2025.2\Vivado\bin\vivado.bat`. Resultado: **`FLOW_SWEEP_PASS`** — todos los casos de los tres flujos (OS, WS, RS) pasaron la verificación contra la convolución directa de referencia.

## 6. Cuello de botella

El **empaquetado y carga de activaciones y pesos hacia el bloque** domina el coste (89 % de la ventana AXI en el modo OS). El tráfico externo por franja (240 B activaciones + 288 B pesos = 528 B) es el mismo para los tres flujos, por lo que la ventaja de RS en lecturas locales no se traduce en menor tráfico AXI en este banco. Además, RS tiene ciclos de precarga adicionales (8 para 1×1, 30 para 3×3) por cargar filas antes del cómputo. Para que RS brinde ventaja real, se necesita un búfer que conserve filas entre franjas y evite recargas en AXI.

## 7. Referencia bibliográfica

- Chen, Y.-H., Emer, J., & Sze, V. (2016). *Eyeriss: A Spatial Architecture for Energy-Efficient Dataflow for Convolutional Neural Networks*. IEEE/ACM International Symposium on Computer Architecture (ISCA). https://doi.org/10.1109/ISCA.2016.40
- Park, C., Park, S., & Park, C. S. (2020). *Roofline-Model-Based Design Space Exploration for Dataflow Techniques of CNN Accelerators*. IEEE Access, 8, 172509–172526. https://doi.org/10.1109/ACCESS.2020.3025550
- Fornt, J., et al. (2023). *An Energy-Efficient GeMM-Based Convolution Accelerator With On-the-Fly im2col*. IEEE Transactions on Very Large Scale Integration (VLSI) Systems. https://doi.org/10.1109/TVLSI.2023.3286122
- Sze, V., Chen, Y.-H., Yang, T., & Emer, J. S. (2017). *Using Dataflow to Optimize Energy Efficiency of Deep Neural Network Accelerators*. IEEE Micro.
- Li, Z. (2025). *Dataflow & Tiling Strategies in Edge-AI FPGA Accelerators: A Comprehensive Literature Review*. arXiv:2505.08992.
