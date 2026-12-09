# Informe Técnico — Experimento `kalagi_os4x4`

## 0. Paper de referencia

**Paper:** *FPGA validated RISC V system on chip with a custom systolic array accelerator for edge AI inference* — Srujan Sateesh Kalagi, K. R. Vinay Kumar, Shashank Dharamshetty, N. Ramavenkateswaran, V. Kiran. Discover Artificial Intelligence (2026). DOI: 10.1007/s44163-026-02003-7.

**¿Qué hace el paper?** Describe un SoC RISC-V completo con arreglo sistólico 4×4 output-stationary. Características del arreglo en el paper:

- **Arreglo:** 4×4 PE array output-stationary, cada PE con un DSP48E1.
- **Aritmética:** INT8 con signo extendido a 18 bits para el multiplicador DSP48E1; acumuladores de 64 bits.
- **Cómputo:** 3N−1 = 11 ciclos para N=4 (tesela 4×4, 110 ns a 100 MHz).
- **End-to-end:** 320 ns por tesela incluyendo AXI handshaking (160 ns DMA + 110 ns compute + 50 ns control).
- **Interfaz de registros:** CTRL (0x00), STATUS (0x04), DIM (0x08), SRC_A (0x0C), SRC_B (0x10), DST_C (0x14), QUANT_SHIFT (0x18).
- **DMA:** motor scatter–gather con doble buffer de pesos para solapar cómputo y transferencia.
- **Target:** Artix-7 XC7A35T en Digilent Basys 3. 16 DSP48E1, 8214 LUT, 8 BRAM. 100 MHz.
- **Validación:** simulación Vivado XSim y ejecución en placa Basys 3 (7-segment display para los 16 resultados).
- **Proposición formal 1:** Ventaja de latencia del output-stationary sobre CPU secuencial no bloqueado: Φ = N³/(3N−1) = Θ(N²/3).
- **Proposición formal 2:** Reducción de lecturas de memoria de pesos por factor N respecto a CPU secuencial no bloqueado.

**¿Qué hace este experimento?** `kalagi_os4x4` es una **adaptación independiente** del camino de cómputo output-stationary descrito por Kalagi et al. Un bloque de activaciones `A[4×K]` y pesos `B[K×4]` entra con signo INT8. Cada elemento de procesamiento acumula un resultado INT32. El banco RTL captura la tesela completa y verifica todos los acumulados.

**¿Qué cambia respecto al paper de Kalagi?**

| Aspecto | Kalagi et al. 2026 | Este experimento (kalagi_os4x4) |
|---------|-------------------|----------------------------------|
| **Núcleo** | RV32IM propio, 5 etapas, con DMA y SoC completo | **No hay núcleo**; banco RTL aislado (SystemVerilog testbench) |
| **Interfaz** | Registros memory-mapped (AXI4-Lite/AXI4-Full) | Puertos paralelos con señales de validez y fin (start/done) |
| **DMA** | DMA scatter–gather con doble buffer | **No hay DMA**; operandos se inyectan directamente por puertos del banco |
| **Acumuladores** | 64 bits | 32 bits (contrato INT8/INT32 del proyecto XLR8ML) |
| **Operando interno** | INT8 extendido a 18 bits para DSP48E1 | INT8 nativo (adaptación al contrato del proyecto) |
| **Memoria de pesos** | Doble buffer (Buffer A/B) con pre-fetch DMA | **No hay doble buffer**; los pesos entran directamente por el puerto norte |
| **Target FPGA** | Artix-7 XC7A35T (Basys 3), bitstream físico | Síntesis out-of-context en xc7a100tcsg324-1 (Nexys A7-100T) |
| **Geometrías probadas** | 4×4 (el tamaño del paper) | 4×4, 4×8, 8×4, 8×8 (barrido de tamaño) |
| **Ciclos K=4** | 11 ciclos (3N−1 = 11) | 11 ciclos — **coincide con el paper** |
| **Ciclos K=8** | No reportado explícitamente para 4×4 con K=8 | 15 ciclos |
| **Validación física** | Basys 3, 16 resultados en display 7-segment | Solo simulación XSim (1.920 acumulados verificados) y síntesis out-of-context |
| **GOPS a 100 MHz (4×4, K=4)** | 1.164 GOPS (compute-only) | 1.164 GOPS — **coincide** |

## 1. Qué es el experimento

`kalagi_os4x4` es una adaptación independiente del camino de cómputo **output-stationary** descrito por Kalagi et al. Un bloque de activaciones `A[4×K]` y pesos `B[K×4]` entra con signo INT8. Cada elemento de procesamiento acumula un resultado INT32. El artículo describe un acumulador de 64 bits. El banco RTL captura la tesela completa y verifica todos los acumulados.

## 2. Objetivo principal

Validar el arreglo sistólico 4×4 de Kalagi como bloque de cómputo independiente: medir ciclos por tesela, GOPS, y comparar distintas formas de arreglo (4×4, 4×8, 8×4, 8×8) para una capa convolucional, determinando cuál ofrece mejor relación entre ciclos de cómputo y recursos (DSP) para el operador puntual de VWW.

## 3. Implementación

- **RTL (SystemVerilog):** `systolic4x4_os.sv` — arreglo output-stationary parametrizable por `K`, `ROWS`, `COLS`. La fila `i` de A entra al borde oeste con retardo de `i` ciclos y viaja al este; la columna `j` de B entra al borde norte con retardo de `j` ciclos y viaja al sur. Los operandos llevan marcas de validez y fin. La llegada del último par al elemento inferior derecho dispara la publicación del resultado y el pulso `done`.
- **Banco de pruebas:** `tb_systolic.sv` — genera teselas, compara todos los acumulados (extremos INT8, signo mixto, reinicio con ceros, entradas pseudoaleatorias). Mide desde el flanco posterior a `start` hasta el flanco que publica `done`.
- **Banco de barrido de tamaños:** `tb_tile_sweep.sv` — prueba 12 teselas por configuración.
- **Síntesis:** `synth-k4.tcl` y `synthesize-sizes.tcl` — Vivado 2024.2, out-of-context para `xc7a100tcsg324-1`.
- **Simulación:** XSim y también Icarus Verilog (`run.sh`).
- **Lanzador:** `run-sweep.ps1` (Vivado 2024.2), `run.sh` (Icarus/Docker).

## 4. Arquitectura general

```
matrix_a [ROWS × K × INT8]  ──► [systolic array ROWS × COLS]
matrix_b [K × COLS × INT8]  ──► [output-stationary PEs]
                                │ cada PE acumula INT32
                                ▼
matrix_c [ROWS × COLS × INT32]
```

Cada PE recibe operandos que fluyen este (activaciones) y sur (pesos) con válidos y marcas de fin. El PE inferior derecho detecta el último par y publica `done`.

## 5. Hallazgos

- **11 ciclos para K=4**, **15 ciclos para K=8** (tesela completa, sin esperas).
- Los 11 ciclos para K=4 coinciden con la fase de cómputo en XSim del artículo de Kalagi (3N−1 = 11).
- 16 elementos de procesamiento activos, cada uno usa un DSP en síntesis.
- Cero bloques BRAM en el arreglo aislado.

### Ciclos por tesela y recursos (K=8, Artix-7)

| Arreglo | Ciclos por tesela | Salidas por tesela | GOPS a 100 MHz | LUT | FF | DSP |
|---------|-------------------|--------------------|----------------|-----|----|-----|
| 4×4     | 15                | 16                 | 1,71           | 233 | 1.054 | 16 |
| 4×8     | 19                | 32                 | 2,69           | 360 | 1.902 | 32 |
| 8×4     | 19                | 32                 | 2,69           | 588 | 1.920 | 32 |
| 8×8     | 23                | 64                 | 4,45           | 511 | 3.408 | 64 |

- Para 64 salidas: cuatro teselas 4×4 consumen **60 ciclos**; una tesela 8×8, **23 ciclos**.
- El 8×8 muestra **2,61×** para cómputo aislado de la misma capa y **19,6 %** menos tráfico previsto que 4×4.
- Síntesis aislada K=4 con DSP: **157 LUT, 797 FF, 16 DSP** (90,6 % menos LUT que automático).

### Tráfico estimado para la capa VWW

| Arreglo | Teselas | Ciclos de arreglo | Pesos (B) | Tráfico AXI total (B) | MAC útiles/B |
|---------|---------|-------------------|-----------|----------------------|--------------|
| 4×4     | 2.304   | 34.560            | 73.728    | 258.048              | 1,14         |
| 4×8     | 1.152   | 21.888            | 73.728    | 248.832              | 1,19         |
| 8×4     | 1.152   | 21.888            | 36.864    | 211.968              | 1,39         |
| 8×8     | 576     | 13.248            | 36.864    | 207.360              | 1,42         |

## Ejecución verificada en Vivado 2025.2

La simulación XSim y la síntesis se ejecutaron correctamente con Vivado 2025.2 en `C:\AMDDesignTools\2025.2\Vivado\bin\vivado.bat`. Resultado: **`TILE_SWEEP_PASS`** — 1920 resultados INT32 exactos en 60 casos XSim (paso/cero-discrepancias para todas las configuraciones). Síntesis out-of-context completada con 0 errores para 4×4, 4×8, 8×4 y 8×8 con K=8.

## 6. Cuello de botella

El **ciclos de llenado y vaciado del arreglo sistólico** (drenaje del pipeline) crece con el tamaño del arreglo. Para arreglos más largos en una o ambas direcciones se requieren más ciclos de llenado. Además, el 8×8 pide el doble de DSP que 8×4 (64 vs 32), lo que puede ser un limitante en dispositivos con pocos DSP. El 8×4 es un candidato para integrar primero si se busca probar reutilización con 32 DSP.

## 7. Referencia bibliográfica

- Kalagi, S. S., Kumar, K. R. V., Dharamshetty, S., Ramavenkateswaran, N., & Kiran, V. (2026). *FPGA validated RISC V system on chip with a custom systolic array accelerator for edge AI inference*. Discover Artificial Intelligence, 6, 883. https://doi.org/10.1007/s44163-026-02003-7
