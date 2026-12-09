# Informe Técnico — Experimento `soc_echo_common`

## 0. Paper de referencia

**Paper:** *Hardware coprocessor integration with NEORV32: characterization for efficient implementation of RISC-V-based AI SoCs* — Unai Sainz-Estebanez, Unai Martinez-Corral, Koldo Basterretxea. IEEE DCIS 2024. DOI: 10.1109/DCIS62603.2024.10769177.

**¿Qué hace el paper?** Caracteriza cuatro formas de acoplar coprocesadores a NEORV32: XBUS (Wishbone/AXI4-Lite, memory-mapped), SLINK (AXI4-Stream), CFS (Custom Functions Subsystem, 64 registros MMIO) y CFU (Custom Function Unit, instrucciones personalizadas). Mide latencia y throughput de cada modo usando el CSR `mcycle` en simulación (VUnit/GHDL) y en SoC completo (Complex). Resultados clave en el SoC complejo:

| Modo | Latencia (ciclos, SoC complejo) | Throughput (dato/ciclo) |
|------|--------------------------------|-------------------------|
| XBUS | 16 (buffered/pipelined)        | 1/5                     |
| SLINK | 45 (Complex) / 6 (VC)         | 1/20 (Complex)          |
| CFU  | 8–13                           | 1/2                     |
| CFS  | 11–37                          | 1/15                    |

El paper concluye que CFU ofrece la menor latencia para coprocesadores de baja latencia interna, mientras que XBUS ofrece el mejor throughput para coprocesadores bufferizados. La medición usa `mcycle` (CSR 0xB00), restando 1 ciclo por el overhead de lectura del CSR. El testbench envía y recibe 4 veces consecutivamente y mide cada operación de envío/recepción.

**¿Qué hace este experimento?** `soc_echo_common` aporta la línea base de copia por CPU para el §6.3 del Plan TG. Usa el mismo destino AXI de eco, el mismo código de copia y tamaños de 4 a 1.024 bytes por sentido. NEORV32 completó la prueba en XSim. El banco completo de PULPissimo quedó en 0 ps tras elaborar, por lo que la comparación de latencia entre SoC sigue abierta.

**¿Qué cambia respecto al paper de Sainz-Estebanez?**

| Aspecto | Sainz-Estebanez et al. 2024 | Este experimento (soc_echo_common) |
|---------|----------------------------|-------------------------------------|
| **Modo de acoplamiento** | XBUS, SLINK, CFS, CFU (cuatro modos) | **Solo XBUS** (copia por CPU palabra a palabra) |
| **Granularidad** | Transacciones de una palabra (send/receive) | Bloques de 4, 32, 64, 256 y 1.024 bytes |
| **Medición** | mcycle (CSR 0xB00), 4 envíos/recepciones consecutivas | mcycle, 3 repeticiones × 3 patrones por tamaño, ida y vuelta completa (DMEM→eco→DMEM) |
| **Memoria de destino** | Aceleradores de prueba genéricos | Memoria de eco AXI (`xlr8ml_axi_echo_target`) con 256 palabras |
| **Comparación multi-SoC** | No aplica (solo NEORV32) | NEORV32 vs PULPissimo (PULPissimo no se pudo simular: 0 ps) |
| **Simulación** | GHDL/VUnit con FLOS tools | Vivado XSim 2024.2 |
| **Objetivo** | Elegir el mejor modo de acoplamiento para coprocesadores IA | Establecer línea base de copia por CPU para comparar con caminos autónomos (DMA, periféricos) |
| **Overhead de mcycle** | Se resta 1 ciclo por lectura del CSR | Se registra la mediana de la ventana vacía (3 ciclos) |

## 1. Qué es el experimento

`soc_echo_common` aporta la **línea base de copia por CPU** para el §6.3 del Plan TG. Usa el mismo destino AXI de eco, el mismo código de copia y tamaños de 4 a 1.024 bytes por sentido. NEORV32 completó la prueba en XSim. El banco completo de PULPissimo quedó en 0 ps tras elaborar, por lo que la comparación de latencia entre SoC sigue abierta.

## 2. Objetivo principal

Establecer una línea base común de transporte AXI (eco de datos DMEM → eco → DMEM) para comparar NEORV32 y PULPissimo, y medir el costo de copia por CPU en ciclos brutos para distintos tamaños de bloque. Esto sirve como referencia para evaluar caminos de transporte autónomos (DMA) y periféricos aceleradores.

## 3. Implementación

- **Firmware (RISC-V):** compila con GCC 16.1.0, `-O3`, `rv32i_zicsr`, ABI `ilp32` en la imagen IIC-OSIC-TOOLS (Docker). Las nueve instrucciones de máquina de `copy_words` coinciden para ambos SoC. El arranque y direcciones de enlace se adaptan a cada SoC.
- **NEORV32:** revisión `6232d44c`, IMEM de 16 KiB, DMEM de 8 KiB, 100 MHz, cachés deshabilitadas, puente XBUS–AXI4.
- **PULPissimo:** v7.0.0, variante FPGA con 24 KiB de L2, CV32E40P a 10 MHz, memoria privada para búferes, ROM simulada para el código. El destino de eco se conecta a la salida AXI del SoC antes del cruce al clúster.
- **Banco RTL:** `pulp_echo_link.sv` (SystemVerilog) — envuelve el target de eco AXI (`xlr8ml_axi_echo_target`) para la interfaz AXI de PULPissimo. `pulp_tb.sv` es el testbench.
- **Simulación:** Vivado XSim 2024.2.
- **Lanzador:** `run.ps1` (PowerShell) — construye firmware en Docker, ejecuta XSim para NEORV32, genera scripts XSim para PULPissimo, valida con `summarize.py`.

## 4. Arquitectura general

```
CPU (NEORV32 o PULPissimo)
      │
      ▼
Interconexión (XBUS–AXI4 o AXI de PULP)
      │
      ▼
Destino de eco AXI (256 palabras, cuenta escrituras/lecturas)
      │
      ▼
DMEM (vuelta de lectura)
```

La CPU llena dos búferes alineados, mide DMEM → eco y eco → DMEM por separado con `mcycle`, compara cada palabra y envía su registro a una ventana auxiliar.

## 5. Hallazgos

- NEORV32 completó **15 idas y vueltas exactas**, con **1.035 escrituras y 1.035 lecturas de 32 bits** en el destino.
- La mediana de la ventana vacía fue de **3 ciclos**.
- El banco completo de PULPissimo **quedó en 0 ps** tras elaborar (no se pudo simular).

| Bytes por sentido | Escritura (ciclos) | Lectura (ciclos) | Ida y vuelta (ciclos) | Ida y vuelta (µs) |
|-------------------|-------------------|------------------|-----------------------|-------------------|
| 4                 | 50                | 49               | 99                    | 0,99              |
| 32                | 225               | 217              | 442                   | 4,42              |
| 64                | 425               | 409              | 834                   | 8,34              |
| 256               | 1.625             | 1.561            | 3.186                 | 31,86             |
| 1.024             | 6.425             | 6.169            | 12.594                | 125,94            |

## 6. Cuello de botella

El **costo del bucle de copia por CPU** (cargas y escrituras palabra a palabra a través del puente AXI) domina el transporte. Para bloques pequeños (4 B), el overhead fijo del handshake AXI y la llamada a función es significativo (99 ciclos ida y vuelta). Para bloques grandes, el coste escala linealmente con el número de palabras. La comparación con PULPissimo no se pudo completar porque el banco de PULPissimo no avanzó en simulación (0 ps).

## 7. Referencia bibliográfica

- Sainz-Estebanez, U., Martinez-Corral, U., & Basterretxea, K. (2024). *Hardware coprocessor integration with NEORV32: characterization for efficient implementation of RISC-V-based AI SoCs*. IEEE 39th Conference on Design of Circuits and Integrated Systems (DCIS). https://doi.org/10.1109/DCIS62603.2024.10769177
