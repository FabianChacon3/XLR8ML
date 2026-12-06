# XLR8ML por dentro

La CPU ejecuta la red y decide cuándo llamar al acelerador. Conv1D calcula las convoluciones y `+Vec` resuelve operaciones de activaciones. La DMEM guarda los datos de trabajo. El scratchpad permite que Conv1D use directamente esa memoria. DDR2 añade capacidad externa para los datos que queramos traer por bloques.

## Diagrama de nivel superior

```mermaid
flowchart LR
    subgraph SOC["Nexys A7-100T · FPGA"]
        Clock["Reloj y reset"] --> CPU["CPU NEORV32"]
        IMEM["IMEM · programa"] --> CPU
        CPU <-->|Cargas y escrituras| DMEM["DMEM · 64 KiB de BRAM"]
        CPU <-->|XBUS| AXI["Puente AXI4 y selector"]
        AXI <-->|Registros MMIO| ACC["Conv1D + Vec · DSP y BRAM local"]
        DMEM <-.->|Segundo puerto del scratchpad| ACC
        CPU --> UART["UART · resultados"]
        AXI -.->|Sólo en el banco DDR2| DMA["DMA propio · búfer BRAM de 8 KiB"]
        DMA -.->|Modo directo, puerto B| DMEM
        DMA <-->|Ráfagas AXI4| MIG["Controlador MIG y PHY"]
    end
    MIG <-->|Bus físico x16| DDR["DDR2 externa · 128 MiB"]
```

- **AFib original.** NEORV32 envía los datos y las órdenes a Conv1D por registros MMIO. El mismo top puede seleccionar GEMM o Conv2D en otros builds. [Top RTL original](../../board/neorv32_bringup/xlr8ml_nexys_top.vhd) · [Lanzador de placa](../../board/neorv32_bringup/README.md)
- **AFib con scratchpad.** Conv1D lee y escribe activaciones por el segundo puerto de DMEM. El firmware conserva el despacho por MMIO, la carga de pesos y el acceso a `+Vec`. Este diseño tiene bitstream enrutado a 100 MHz. [Variante y contratos de memoria](../../experiments/afib_scratchpad/README.md)
- **Banco DDR2 de CNN1.** En el modo de referencia, MIG entrega los datos al búfer del DMA y la CPU los copia a DMEM. En el modo directo, el DMA escribe en el puerto B de DMEM y Conv1D usa esa entrada al terminar la transferencia. El ensayo usa unos 81,25 MHz. [RTL del subsistema](../../experiments/ddr2_burst_dma/ddr2_burst_top.sv) · [Carga directa](../../experiments/ddr2_burst_dma/README.md#carga-directa-al-scratchpad)

## Qué conviene explorar

1. **Medir qué ocupa el tiempo fuera de Conv1D.** El scratchpad dejó 181.245 ciclos dentro de Conv1D y 1.071.881 fuera, aproximadamente el 86 % del total de su banco histórico. Esa fracción incluye copia, trabajo vectorial, despacho, Dense y huellas de verificación. El siguiente ensayo debe medir ciclos y bytes por fase. Con ese desglose se puede elegir entre llevar las activaciones de `+Vec` por DMEM o acelerar la fase que realmente domine. [Ciclos del scratchpad](../../experiments/afib_scratchpad/README.md#evidencia) · [Firmware CNN1](../../experiments/afib_scratchpad/firmware/main.c)
2. **Usar DDR2 para estudiar el límite de capacidad.** Extender la carga directa a pesos o tensores que excedan la memoria interna, y medir ciclos y bytes por fase. Si la transferencia domina, probar dos búferes para solapar carga y cálculo. Comparar con el mismo caso, reloj y oráculo. [Medición en CNN1](../../experiments/ddr2_burst_dma/README.md#cnn1-con-entrada-en-ddr2)
3. **Validar lo que ya está listo para placa.** Cuando la Nexys esté disponible, empezar por el bitstream de AFib con scratchpad y su control MMIO. Registrar las huellas del bitstream y del firmware, los logits por UART y los ciclos. Para el SoC con DDR2, el hito físico añade su propia implementación, cierre de reloj y comprobación de calibración. [Procedimiento JTAG y UART](../../board/neorv32_bringup/README.md#programar-y-cotejar-la-placa)

Duplicar carriles queda detrás de ese perfil. De `MaxEff16` a `MaxEff32` se pasó de 40 a 72 DSP para reducir la latencia histórica de 16,48 a 15,59 ms. `MaxEff16` conserva la mejor relación de inferencias por segundo por LUT entre las cuatro variantes MMIO de AFib. [Matriz de diseños](../../results/design_matrix/README.md)

## Auditoría de las soluciones actuales

Las soluciones se construyen con RTL y lanzadores Tcl. El cotejo usa los informes de Vivado y las capturas archivadas de simulación. Para AFib se volvió a ejecutar el oráculo Python con los registros, y para VWW se comprobó la huella de las salidas con la referencia del banco.

| Solución | Evidencia comprobada | Alcance |
|---|---|---|
| AFib `MinArea`, `Bal`, `MaxEff16` y `MaxEff32` | Los cuatro registros de CNN1 pasan el oráculo. Tienen bitstreams e informes de enrutado a 100 MHz. | Los tiempos son de XSim con datos de prueba. El área procede de Vivado. [Matriz y compendio](../../results/design_matrix/README.md) |
| AFib `MaxEff32` con scratchpad | El lanzador reubicado vuelve a dar 1.253.126 ciclos y logits `[46, 1, 1]`. La implementación repite 6.957 LUT, 22,5 BRAM36 equivalentes, 72 DSP y WNS de +0,748 ns. | El control MMIO comparable dio 1.599.428 ciclos con el mismo GCC. La matriz anterior registra 1.558.746 ciclos en otro build. [Control y repetición](../../experiments/afib_scratchpad/README.md#evidencia) |
| VWW con salida INT8 segmentada | Pasan las 1.024 salidas del SoC simulado y las 36.864 del operador completo. El bitstream VWW576 tiene informe posruteo. | Los 82.097 ciclos corresponden a 16 bloques en el SoC. La simulación de 576 bloques corresponde al banco de operador. [Mediciones y bitstream](../../board/neorv32_bringup/README.md#salida-int8-segmentada-en-el-soc) |
| DDR2 por CPU y DMA interno | Se regeneraron el CSV y las medianas desde 24 idas y vueltas válidas. | El ensayo mide transacciones individuales de 4, 64 y 256 B. El posproceso registró un error de visualización de ondas del ejemplo de MIG después del `PASS`. [Resultados de transporte](../../experiments/ddr2_transport/README.md#resultados-en-xsim) |
| DDR2 con ráfagas | El banco verificó cinco idas y vueltas, y los tres registros de CNN1 pasan el oráculo. El subsistema MIG y DMA ocupó 5.399 LUT y dos BRAM36 en síntesis. | La prueba CNN1 carga una entrada de 2.052 B. El área del SoC completo con ambos bloques queda pendiente de posruteo. [Resultados, recursos y comandos](../../experiments/ddr2_burst_dma/README.md) |
| DDR2 directo al scratchpad | XSim verificó las 513 escrituras a DMEM, cero lecturas de la CPU al búfer intermedio y los logits de CNN1. | El DMA y el scratchpad comparten `ui_clk` durante la carga. Quedan pendientes el posruteo del sistema integrado y la prueba en placa. [Resultados del modo directo](../../experiments/ddr2_burst_dma/README.md#carga-directa-al-scratchpad) |
| PULPissimo de referencia | La variante de 24 KiB cabe y se enrutó. El informe archivado marca WHS de −0,276 ns y el banco de transporte queda en 0 ps. | Sirve para contrastar recursos y estado de integración. [Comparación de SoC](03_Comparacion_NEORV32_PULPissimo.md) |

El bitstream es evidencia de implementación. Los ciclos y las huellas de salida provienen de simulación. Las cifras SAIF de la matriz estiman potencia a partir de una ventana de actividad simulada. En AFib, la paridad con el oráculo verifica la aritmética de los datos de prueba. Una evaluación de detección de fibrilación requiere pesos entrenados y una prueba con datos clínicos apropiados. [Ventana de potencia y alcance de la validación](../../board/neorv32_bringup/README.md#estimación-posimplementación-de-potencia) · [Referencia ECG](../../README.md#referencia-conv1d-de-ecg)

La comprobación con Vivado encontró cero destinos JTAG el 5 de diciembre de 2026. La validación en placa sigue pendiente. [Consulta JTAG](../../board/neorv32_bringup/results/jtag-2026-12-05-auditoria.log)
