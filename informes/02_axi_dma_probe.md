# Informe Técnico — Experimento `axi_dma_probe`

## 0. Propósito del experimento en el entorno de trabajo

`axi_dma_probe` no está basado en un paper académico. Es un **banco de pruebas de desarrollo** utilizado para:

- Verificar que el **DMA interno de NEORV32** funciona correctamente en simulación (Vivado XSim).
- Verificar que el DMA puede transferir datos desde DMEM hacia un destino AXI y recuperarlos de vuelta a DMEM sin intervención del CPU por cada palabra.
- Determinar el **punto de cruce** entre copia por CPU y DMA autónomo: para qué tamaños de bloque compensa usar el DMA en lugar de la copia por CPU a través del puente XBUS–AXI4.

Este resultado informa la decisión de si usar DMA autónomo como camino de transporte para los aceleradores del proyecto (GEMM, VWW) en lugar de copia por CPU. Reutiliza el puente XBUS–AXI4 y la memoria de banco de eco en `0xF0000000` ya validada por `axi_echo`.

## 1. Qué es el experimento

`axi_dma_probe` verifica si el **DMA interno de NEORV32** puede escribir palabras desde DMEM hacia un destino AXI y recuperarlas de vuelta a DMEM. Reutiliza el puente XBUS–AXI4 y la memoria de banco de eco en `0xF0000000`. Mide exclusivamente el transporte de palabras en simulación XSim.

## 2. Objetivo principal

Determinar si el DMA de NEORV32 ofrece ventaja de rendimiento sobre la copia por CPU para el eco de bloques de datos a través de AXI, y en qué tamaño de transferencia se produce el punto de cruce. Esto informa la decisión de si usar DMA autónomo como camino de transporte para los aceleradores (GEMM, VWW) en lugar de copia por CPU a través del puente XBUS–AXI4.

## 3. Implementación

- **Firmware (RISC-V):** compila con GCC `-O3` en la imagen IIC-OSIC-TOOLS (Docker). Núcleo a 100 MHz con 16 KiB IMEM, 8 KiB DMEM, cachés y `Xcfu` desactivadas, `IO_DMA_EN=true`. Para cada método (CPU y DMA) y cada tamaño (4, 32, 64, 256, 1024 bytes), ejecuta una ida y una vuelta:
  - **CPU:** bucle de cargas y escrituras palabra por palabra.
  - **DMA:** limpiar estado de finalización previo, programar un descriptor para palabras con incremento, iniciar la transferencia y sondear hasta `DONE`.
- **Banco RTL:** reutiliza `xlr8ml_axi_echo.vhd` de `axi_echo` como memoria de eco AXI.
- **Testbench:** `prepare_testbench.py` genera el banco de NEORV32 con el periférico DMA habilitado.
- **Simulación:** Vivado XSim 2024.2 a 100 MHz simulados (Windows). Diez idas y vueltas con cero discrepancias. El monitor AXI contó 690 escrituras y 690 lecturas.
- **Lanzador:** `run.ps1` (PowerShell) — compila firmware en Docker, extrae NEORV32, prepara testbench, ejecuta XSim y valida con `summarize.py`.

## 4. Arquitectura general

```
NEORV32 core (RV32IM + DMA controller)
      │ XBUS
      ▼
xbus2axi4_bridge
      │ AXI4
      ▼
Memoria de eco @ 0xF0000000
```

El DMA lee desde DMEM y escribe en el destino AXI (eco), y luego lee de vuelta del eco a DMEM, todo sin intervención del CPU por cada palabra.

## 5. Hallazgos

- XSim verificó **diez idas y vueltas con cero discrepancias**. El monitor AXI contó **690 escrituras y 690 lecturas**.
- La copia por CPU usó menos ciclos totales a 4, 32, 64 y 256 B. El DMA usó menos ciclos a 1.024 B.
- Punto de cruce: entre 256 B y 1.024 B.

| Bytes por sentido | CPU total | DMA total | Ganador |
|-------------------|-----------|-----------|---------|
| 4                 | 133       | 576       | CPU     |
| 32                | 490       | 912       | CPU     |
| 64                | 898       | 1.260     | CPU     |
| 256               | 3.346     | 3.452     | CPU     |
| 1.024             | 13.138    | 12.220    | DMA     |

## 6. Cuello de botella

El **sondeo (polling) del registro DONE** del DMA y el overhead de configuración del descriptor hacen que el DMA sea desventajoso para transferencias pequeñas. Para bloques pequeños, el coste de programar el DMA supera el ahorro de no usar el CPU. Solo para transferencias grandes (≥ 1 KB) el transporte autónomo compensa.

## 7. Uso como banco de validación de entorno

Este experimento valida que el DMA interno de NEORV32 funciona correctamente en el entorno de simulación antes de usarse como camino de transporte en experimentos de aceleradores. El punto de cruce medido (entre 256 B y 1.024 B) es una referencia para decidir cuándo delegar transferencias al DMA en lugar de usar la CPU.
