# Lecturas - XLR8ML

> Documento histórico. Conserva el estado de su redacción original. Para retomar el trabajo, consulta la [guía de referencia](../../../00_Proyecto_y_Guias/00_Empezar_aqui.md) y el [índice del historial](../README.md).

## Objetivo

Construir entre ambos el criterio para pasar de:

`modelo TinyML -> profiling -> hotspot -> dataflow/memoria -> CFU o acelerador autonomo -> metricas`

La division indica quien prepara la primera ficha y la reunion, no quien puede ignorar el tema. Ambos deben comprender hardware, dataflow, ISA, runtime, codigo, metricas y perfilado.

## Profundidad

| Nivel | Alcance | Salida |
|---|---|---|
| **D3 profunda** | Arquitectura, mecanismo, memoria, integracion, evaluacion y limitaciones. | Ficha de una pagina + diagrama + metricas defendibles. |
| **D2 dirigida** | Resumen, arquitectura, mecanismo, evaluacion y conclusion. | Media pagina + mecanismo + 3 metricas + limitacion. |
| **D1 contexto** | Resumen, figura principal y conclusion. | 5 lineas: problema, idea, resultado, limite y utilidad. |
| **D0 opcional** | Solo si el profiling o la redaccion lo activa. | Cita y motivo de consulta. |

**Regla:** una cifra solo se usa en la tesis si se conoce su workload, plataforma, precision y condicion de medicion.

## Los cinco ejes de la tabla maestra

| Eje | Pregunta | Que debemos dominar |
|---|---|---|
| **1. Dataflow / Memory Wall** | ¿Donde se pierde tiempo y energia moviendo datos? | Reutilizacion, WS/OS/RS, PE, buffers, ancho de banda y accesos. |
| **2. Sparsity / Quantization** | ¿Que computo puede eliminarse o empaquetarse? | Formato sparse, indices, bit-width, overhead, accuracy y recursos. |
| **3. RISC-V / HW-SW** | ¿Que conviene integrar como CFU y que desacoplar? | Opcode/interfaz, stalls, runtime, DMA, sincronizacion y flexibilidad. |
| **4. Profiling / DSE / Runtime** | ¿Como justificar la decision? | Hotspots, intensidad operacional, limites, Pareto, ciclos y transferencia. |
| **5. Flexibilidad / Reconfiguracion** | ¿Como responder a capas diferentes? | Cambios de dataflow, depthwise, arrays pequenos, configuracion y utilizacion. |

## Ruta compacta de lectura y socializacion

**Como leer la ultima columna:** `A / B` significa que **A lee primero y prepara la ficha inicial**; **B hace la lectura de control, corrige la ficha y participa en la socializacion**. Cuando aparece `Ambos`, los dos preparan la lectura y la discuten juntos.

| Eje | Lectura | Nivel | Extraer en la ficha | Lee primero y prepara ficha / Revisa y socializa |
|---|---|---:|---|---|
| 1 | **Eyeriss: A Spatial Architecture for Energy-Efficient Dataflow for CNNs** (10.1145/3007787.3001177) | D3 | RS, jerarquia PE/RF/GLB/DRAM, reutilizacion y energia de comunicacion. | Jaiver / Fabian |
| 1 | **Eyeriss: An Energy-Efficient Reconfigurable Accelerator for Deep CNNs** (10.1109/JSSC.2016.2616357) | D3 | Parametros reconfigurables, mapeo, trafico y resultados de silicio. | Fabian / Jaiver |
| 1 | **Using Dataflow to Optimize Energy Efficiency of DNN Accelerators** (10.1109/MM.2017.54) | D2 | Modelo de costo y comparacion WS/OS/RS. | Jaiver / Ambos |
| 1 | **Enhanced Row-Stationary Dataflow** (10.1145/3649476.3658737) | D3 | Diferencias con RS, PE/buffers, ancho de banda y reproducibilidad RTL. | Fabian / Ambos |
| 1 | **GeMM con on-the-fly im2col** (10.1109/TVLSI.2023.3286122) | D3 | Expansion evitada, data feeder, transacciones y overhead. | Ambos: Fabian hardware, Jaiver integracion / Ambos |
| 1 | **TrIM: Triangular Input Movement Systolic Array** (10.1109/TCASAI.2025.3591073) | D2 | Movimiento eliminado, supuestos del modelo y relacion buffer/throughput. | Jaiver / Fabian |
| 2 | **RAMAN: Reconfigurable and Sparse tinyML Accelerator** (10.1109/JIOT.2024.3386832) | D3 | Sparsity, dataflows, NoC, reconfiguracion, area, potencia y latencia. | Fabian / Ambos |
| 2 | **Sparse Periodic Systolic Dataflow** (10.1145/3531437.3539715) | D2 | Representacion, indexacion, almacenamiento, utilizacion y energia. | Fabian / Jaiver |
| 2 | **HMSA: Heterogeneous Mixed-Precision Systolic Array** (10.1145/3759458) | D3 | Bit-width, empaquetado DSP, D-MAC/L-MAC, throughput y recursos FPGA. | Fabian / Ambos |
| 2 | **High Accuracy Low Latency Mixed Precision TinyML FPGA** (10.1109/ISCAS58744.2024.10558440) | D2 | Bit-serial, precision por capa, LUT/DSP/BRAM, latencia y accuracy. | Fabian / Jaiver |
| 2 | **Compressed Convolutional Weights on FPGA** (10.1002/cpe.8011) | D2 | Formato sparse, indexacion, regularidad, overhead y speedup. | Jaiver / Fabian |
| 3 | **Hardware/Software Co-Design of RISC-V Extensions for Sparse DNNs** (10.1109/ICFPT64416.2024.11113397) | D3 | Instruccion, operandos, ciclos, overhead del core y recursos FPGA. | Jaiver / Ambos |
| 3 | **RISC-V TinyML Accelerator for Depthwise Separable Convolutions** (arXiv:2511.21232) | D3 | Interfaz CFU, pipeline fusionado, ciclos, memoria y speedup. | Fabian / Ambos |
| 3 | **Efficient Flexible Mixed-Precision DNN with Customized RISC-V** (10.1145/3768630) | D3 | SIMD/ISA, empaquetado, precision, flexibilidad y coste hardware. | Jaiver / Fabian |
| 3 | **DARKSIDE: Heterogeneous RISC-V Compute Cluster** (10.1109/OJSSCS.2022.3210082) | D3 | Particion HW/SW, datamover, depthwise, TPE, energia y throughput. | Fabian / Ambos |
| 3 | **FPGA-Accelerated RISC-V ISA Extensions** (arXiv:2511.06955) | D1 | Ejemplo de integracion fisica y metricas; no copiar extensiones. | Jaiver / Ambos |
| 4 | **Roofline-Model-Based DSE for Dataflow** (10.1109/ACCESS.2020.3025550) | D3 | Intensidad operacional, limites memory/compute-bound y aplicacion a capas. | Jaiver / Ambos |
| 4 | **TinyForge** (10.1145/3620666.3651328) | D3 | Variables DSE, modelo area/energia y puntos Pareto. | Fabian / Ambos |
| 4 | **Custom Hardware Inference Accelerator for TFLM** (10.1109/ACCESS.2022.3189776) | D3 | Delegacion de operadores, runtime, transferencia y overhead de invocacion. | Jaiver / Ambos |
| 4 | **Gemmini Configuration Space Exploration** (10.3390/s23052380) | D2 | Array, memoria, dataflow, im2col y efecto en recursos/rendimiento. | Jaiver / Fabian |
| 4 | **NN2FPGA** (10.1109/TCAD.2024.3507570) | D2 | Variables optimizadas, buffering, cuantizacion y criterio de mapeo. | Jaiver / Ambos |
| 5 | **CMSA: Configurable Multi-directional Systolic Array** (10.1145/3460776) | D2 | Utilizacion en depthwise/capas pequenas y modos de direccion. | Fabian / Jaiver |
| 5 | **Dataflow & Tiling Strategies in Edge-AI FPGA Accelerators** (arXiv:2505.08992) | D1 | Mapa de dataflow/tiling y MAESTRO vs Timeloop. | Ambos / Ambos |

## Base comun y opcionales

**Base conceptual comun:** [Estado del arte](Estado_del_arte.md), tabla maestra y **Efficient Processing of DNNs: Tutorial and Survey** (arXiv:1703.09039, D1).

**Solo si el proyecto lo activa:** HWSA (sparsity extrema), Approximate CNN Hardware Accelerators (aproximacion aritmetica) y Dataflow-Reconfigurable CNN Accelerator Design (trabajo futuro).

## Socializacion minima

Cada reunion debe producir una decision, no una exposicion larga:

1. ¿Que mecanismo propone el paper?
2. ¿Que metrica demuestra que funciona y bajo que condiciones?
3. ¿Que parte podemos medir en codigo/RTL sobre nuestra plataforma?
4. ¿Favorece CFU, acelerador autonomo o ninguna de las dos?

La implementacion, el codigo, el profiling y las metricas se trabajan siempre entre ambos. El responsable solo prepara el punto de partida para acelerar la discusion.
