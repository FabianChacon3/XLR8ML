# Informe Técnico — Experimento `axi_gemm`

## 0. Paper de referencia

**Paper:** *FPGA validated RISC V system on chip with a custom systolic array accelerator for edge AI inference* — Srujan Sateesh Kalagi, K. R. Vinay Kumar, Shashank Dharamshetty, N. Ramavenkateswaran, V. Kiran. Discover Artificial Intelligence (2026). DOI: 10.1007/s44163-026-02003-7.

**¿Qué hace el paper?** Describe un SoC RISC-V completo (RV32IM de 5 etapas) con un arreglo sistólico **4×4 output-stationary** para inferencia de IA en el borde. Características clave del paper:

- **Arreglo:** 4×4 PE array, output-stationary (cada PE acumula una salida C[i,j] localmente).
- **Aritmética:** operandos INT8 con signo extendidos a 18 bits para el multiplicador DSP48E1; acumuladores de 64 bits.
- **Cómputo:** 3N−1 = 11 ciclos para una tesela 4×4 (110 ns a 100 MHz).
- **End-to-end:** 320 ns por tesela incluyendo handshake AXI (160 ns DMA + 110 ns compute + 50 ns control).
- **Interfaz:** el acelerador se expone mediante registros memory-mapped (AXI4-Lite para control, AXI4-Full para datos). No se modifica el ISA (no hay instrucciones personalizadas).
- **Registro map:** CTRL (0x00: start/reset/mode), STATUS (0x04: done/busy/overflow), DIM (0x08), SRC_A (0x0C), SRC_B (0x10), DST_C (0x14), QUANT_SHIFT (0x18).
- **DMA:** motor scatter–gather con doble buffer de pesos para solapar cómputo y transferencia.
- **Target:** Artix-7 XC7A35T en Digilent Basys 3. Usa 16 DSP48E1 (17.8%), 8214 LUT (39.5%), 8 BRAM (16.0%). 100 MHz.
- **Validación:** simulación Vivado XSim y ejecución en placa Basys 3.

**¿Qué hace este experimento?** `axi_gemm` conecta NEORV32 al arreglo sistólico 4×4 output-stationary (adaptado de Kalagi) a través del puente XBUS–AXI4. Compara el cálculo de una matriz 4×4 INT8 con acumulados INT32 hecho en C puro vs. hecho a través del periférico AXI, para distintos niveles de optimización del compilador (-O2 y -O3).

**¿Qué cambia respecto al paper de Kalagi?**

| Aspecto | Kalagi et al. 2026 | Este experimento (axi_gemm) |
|---------|-------------------|------------------------------|
| **Núcleo** | RV32IM propio, 5 etapas, en Verilog | NEORV32 (RV32IM), VHDL, de stnolting/neorv32 |
| **Interfaz** | AXI4-Lite control + AXI4-Full datos, registro map propio | Puente XBUS–AXI4, registros en `0xF0000000` (START, STATUS, CORE_CYCLES, matrices A/B/C) |
| **DMA** | DMA scatter–gather con doble buffer de pesos | **No hay DMA**; el CPU empaqueta y escribe operandos por AXI palabra por palabra |
| **Memoria** | BRAM particionada (input/weights/output, 4 KB cada una) | DMEM de NEORV32 (8 KiB) |
| **Acumuladores** | 64 bits en el arreglo | 32 bits (contrato INT8/INT32 del proyecto) |
| **Operando interno** | INT8 extendido a 18 bits para DSP48E1 | INT8 nativo (adaptación al contrato del proyecto) |
| **Target FPGA** | Artix-7 XC7A35T (Basys 3) | Simulación XSim (no hay bitstream en este experimento) |
| **Ciclos de cómputo** | 11 ciclos (medido en simulación y placa) | 11 ciclos (medido en XSim) — **coincide** |
| **End-to-end** | 320 ns por tesela (incluye DMA + AXI) | 491 ciclos (-O3) / 675 ciclos (-O2) totales por AXI (incluye CPU + AXI) |
| **Aceleración vs C** | Φ = Θ(N²/3) ≈ 5.8× sobre CPU no bloqueado (teórico) | 3.20× (-O2) y 1.68× (-O3) sobre C puro en el mismo NEORV32 |
| **Validación física** | Basys 3, 16 resultados mostrados en 7-segment | Solo simulación XSim, 144 resultados INT32 verificados |

## 1. Qué es el experimento

`axi_gemm` conecta NEORV32 al **arreglo sistólico 4×4 output-stationary** (adaptado de Kalagi) a través del puente XBUS–AXI4. El banco mixto de Vivado XSim ejecuta firmware RV32IM y RTL VHDL/SystemVerilog a 100 MHz simulados. Compara el cálculo de una matriz 4×4 INT8 con acumulados INT32 hecho en C puro vs. hecho a través del periférico AXI.

## 2. Objetivo principal

Cuantificar la aceleración que ofrece el arreglo sistólico como periférico AXI frente a una implementación pura en software (C) para una tesela GEMM 4×4, midiendo ciclos totales, ciclos internos del arreglo y el factor de aceleración (C/AXI) para distintos niveles de optimización del compilador (`-O2` y `-O3`).

## 3. Implementación

- **Firmware (RISC-V):** RV32IM, 16 KiB IMEM, 8 KiB DMEM, cachés desactivadas, `Xcfu` desactivada. Compila con GCC `-O2` y `-O3`.
  - **C puro:** bucles de multiplicación-acumulación sobre matrices 4×4 en RAM, guarda 16 acumulados INT32.
  - **AXI:** empaqueta matrices A y B, las escribe en registros del periférico, inicia el arreglo (registro START), consulta `DONE`, recupera C. Mide `mcycle` alrededor de toda la operación.
- **Periférico RTL (VHDL):** `xlr8ml_axi_gemm.vhd` — target AXI con base `0xF0000000`, registros START (0x00), STATUS (0x04), CORE_CYCLES (0x08), matrices A (0x10–0x1c), B (0x20–0x2c) y C (0x40–0x7c). Instancia `systolic4x4_os` con `K_DEPTH=4` o `8`. Soporte opcional de `RESIDENT_B` (cuatro bancos de pesos).
- **Arreglo sistólico:** `systolic4x4_os.sv` (SystemVerilog) — output-stationary, operandos INT8, acumuladores INT32, 16 elementos de procesamiento (4×4).
- **Testbench:** `prepare_testbench.py` genera el banco de NEORV32 integrando el núcleo, puente XBUS–AXI4 y el periférico GEMM.
- **Simulación:** Vivado XSim 2024.2, 9 pares de matrices deterministas por compilación.
- **Lanzador:** `run.ps1` (PowerShell) — compila firmware en Docker, ejecuta XSim, valida con `summarize.py`.

## 4. Arquitectura general

```
NEORV32 core
      │ XBUS
      ▼
xbus2axi4_bridge → xlr8ml_axi_gemm (target AXI)
      │ AXI4 (registers + data)
      ▼
systolic4x4_os (4×4 array, K=4 or K=8)
      │ INT32 results
      ▼
DMEM del núcleo
```

## 5. Hallazgos

- Se verificaron **144 resultados INT32 por compilación** con cero discrepancias.
- En cada corrida XSim contó 81 escrituras y 162 lecturas AXI válidas.
- El tiempo total fue menor por AXI en las dos comparaciones.

| GCC | C puro | AXI total | Arreglo interno | Razón C / AXI |
|-----|--------|-----------|-----------------|---------------|
| `-O2` | 2.159  | 675       | 11              | 3,20×         |
| `-O3` | 823    | 491       | 11              | 1,68×         |

- El resultado más conservador es **1,68× con GCC `-O3`**.
- El arreglo tomó 11 ciclos internos, igual que la fase de cómputo de Kalagi (3N−1 = 11 para N=4).
- La mejora depende de la línea base de software (el código C no optimizado es mucho más lento).

## 6. Cuello de botella

El **empaquetado y carga de operandos** (matrices A y B hacia los registros del periférico) y el **recupero de resultados** (16 palabras INT32) a través de AXI representan la mayor parte del overhead. El arreglo internamente solo tarda 11 ciclos, pero la ventana AXI total incluye empaquetado, transferencias, inicio, sondeo de `DONE` y lectura de acumulados. Para K=4 con 16 operandos de entrada por matriz, el tráfico AXI es modesto, pero el handshake por registro es el limitante.

## 7. Referencia bibliográfica

- Kalagi, S. S., Kumar, K. R. V., Dharamshetty, S., Ramavenkateswaran, N., & Kiran, V. (2026). *FPGA validated RISC V system on chip with a custom systolic array accelerator for edge AI inference*. Discover Artificial Intelligence, 6, 883. https://doi.org/10.1007/s44163-026-02003-7
