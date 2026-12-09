# Informe Técnico — Experimento `axi_dma_probe`

## 0. Paper de referencia

**Paper principal:** *FPGA validated RISC V system on chip with a custom systolic array accelerator for edge AI inference* — Srujan Sateesh Kalagi, K. R. Vinay Kumar, Shashank Dharamshetty, N. Ramavenkateswaran, V. Kiran. Discover Artificial Intelligence (2026). DOI: 10.1007/s44163-026-02003-7.

**Paper secundario:** *Hardware coprocessor integration with NEORV32: characterization for efficient implementation of RISC-V-based AI SoCs* — Sainz-Estebanez et al. IEEE DCIS 2024. DOI: 10.1109/DCIS62603.2024.10769177.

**¿Qué hace el paper de Kalagi?** Describe un SoC RISC-V completo con un arreglo sistólico 4×4 output-stationary y un **motor DMA scatter–gather** que mueve tiles de operandos y resultados entre BRAM compartida y el acelerador, liberando al CPU para trabajo de control durante la inferencia. El DMA usa una lista enlazada de descriptores de 16 bytes (dirección fuente, destino, recuento de bytes, flag de interrupción). El ancho de banda pico del DMA es 400 MB/s (100 MHz × 4 B). Una transferencia de un tile de pesos 4×4 (64 B) toma 160 ns analíticamente. El tiempo de cómputo del arreglo es 110 ns (11 ciclos), por lo que el DMA es el cuello de botella en operación sostenida. El diseño se validó en Artix-7 XC7A35T (Basys 3) y en simulación Vivado XSim.

**¿Qué hace el paper de Sainz-Estebanez?** Caracteriza cuatro modos de acoplamiento de coprocesadores a NEORV32 (XBUS, SLINK, CFS, CFU), pero **no incluye DMA**. El modo más cercano es XBUS (memory-mapped), que reporta 16 ciclos de latencia y 1/5 dato/ciclo de throughput en el SoC complejo.

**¿Qué hace este experimento?** `axi_dma_probe` verifica si el **DMA interno de NEORV32** puede escribir palabras desde DMEM hacia un destino AXI y recuperarlas de vuelta a DMEM. Reutiliza el puente XBUS–AXI4 y la memoria de banco de eco en `0xF0000000`. Mide exclusivamente el transporte de palabras en simulación XSim, comparando copia por CPU vs. DMA para bloques de 4, 32, 64, 256 y 1.024 bytes.

**¿Qué cambia respecto al paper de Kalagi?**

1. **Core y arquitectura:** Kalagi usa un RV32IM propio de 5 etapas con DMA scatter–gather dedicado y AXI4-Full para datos. Este experimento usa el núcleo NEORV32 (RV32IM) con su DMA interno integrado, sobre un puente XBUS–AXI4 simplificado a transacciones de una palabra (no ráfagas de 128 beats como en Kalagi).
2. **Memoria compartida:** Kalagi tiene BRAM particionada (input data, weights, output data, 4 KB cada una) con DMA moviendo tiles entre BRAM y el acelerador. Aquí no hay acelerador; el destino es una memoria de eco modelo (`xlr8ml_axi_echo.vhd`) que solo responde y devuelve los datos.
3. **Modelo de DMA:** Kalagi usa descriptores scatter–gather con interrupción y doble buffer para solapar cómputo y transferencia. Aquí el DMA de NEORV32 se programa con un descriptor de palabras con incremento y el CPU hace polling del registro `DONE`.
4. **Objetivo:** Kalagi busca liberar al CPU para control durante la inferencia. Este experimento busca determinar el **punto de cruce** entre copia por CPU y DMA autónomo para decidir si usar DMA como camino de transporte para aceleradores (GEMM, VWW).
5. **Resultado de latencia:** Kalagi reporta 160 ns para transferir un tile de 64 B por DMA. Este experimento mide ciclos totales de ida y vuelta (CPU vs. DMA) para diferentes tamaños de bloque.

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

## 7. Referencia bibliográfica

- Kalagi, S. S., Kumar, K. R. V., Dharamshetty, S., Ramavenkateswaran, N., & Kiran, V. (2026). *FPGA validated RISC V system on chip with a custom systolic array accelerator for edge AI inference*. Discover Artificial Intelligence, 6, 883. https://doi.org/10.1007/s44163-026-02003-7
- Sainz-Estebanez, U., Martinez-Corral, U., & Basterretxea, K. (2024). *Hardware coprocessor integration with NEORV32: characterization for efficient implementation of RISC-V-based AI SoCs*. IEEE DCIS 2024. https://doi.org/10.1109/DCIS62603.2024.10769177
