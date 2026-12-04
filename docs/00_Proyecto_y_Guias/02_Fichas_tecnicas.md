# Fichas técnicas de XLR8ML

Las fichas reúnen evidencia de los 54 PDFs técnicos y los localizadores para comprobar cada resultado. La [guía de inicio](00_Empezar_aqui.md) explica el mapa de carpetas y propone el orden de estudio. El [catálogo](01_Catalogo_de_lecturas.md) ubica los PDFs y coteja las referencias del Plan TG.

- [Anclas de replicación](#anclas-de-replicación)
- [Dataflow y Roofline](#dataflow-y-roofline)
- [Integración y runtimes](#integración-y-runtimes)
- [Optimizaciones y modelos](#optimizaciones-y-modelos)
- [ASIC y FPGA de referencia](#asic-y-fpga-de-referencia)
- [Referencias pendientes de Consensus y otras guías](#referencias-pendientes-de-consensus-y-otras-guías)

## Anclas de replicación

Los localizadores «p.» indican la página física del PDF enlazado. Una frecuencia objetivo o de funcionamiento identifica la condición del experimento. Para $F_{\max}$ se requiere un valor explícito o un procedimiento experimental que establezca el límite. Los veredictos se refieren a la Nexys A7-100T, a la integración periférica sin cambios de ISA o *pipeline* y al contrato INT8/INT32 bit a bit de XLR8ML.

### Kalagi et al. 2026

**Identidad y rigor.** Srujan Sateesh Kalagi, K. R. Vinay Kumar, Shashank Dharamshetty, N. Ramavenkateswaran y V. Kiran. *FPGA validated RISC V system on chip with a custom systolic array accelerator for edge AI inference*. Artículo de investigación de *Discover Artificial Intelligence*, versión editorial en revista con revisión por pares. DOI 10.1007/s44163-026-02003-7. [PDF, p. 1](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf#page=1)

**Plataforma.** Digilent Basys 3, Xilinx Artix-7 XC7A35T. El SoC posimplementación emplea 8.214 LUT, 6.738 FF, 8 bloques BRAM de 18 kbit y 16 DSP48E1. Cierre a la frecuencia objetivo de 100 MHz con WNS de setup de +0,312 ns. $F_{\max}$ medido **No reportado en el PDF**. [secs. 7.2–7.3, tablas 3–4, p. 14](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf#page=14)

**Microarquitectura y memoria.** Arreglo sistólico bidimensional (4\times4) *output-stationary*. Cada PE conserva la suma parcial, pasa activaciones hacia el este y pesos hacia el sur. Registros de entrada con retardos escalonados alinean los operandos; cada PE usa un DSP48E1 para el producto. Los datos y el programa residen en BRAM. Dos bancos de pesos alternan alimentación al arreglo y precarga DMA. El DMA mueve teselas y resultados. Generación de `im2col` **No reportado en el PDF**. [secs. 3.2–3.4, tabla 1, pp. 6–7 y secs. 5.1–5.3, fig. 4, pp. 8–10](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf#page=8)

**Aritmética.** Pesos y activaciones INT8 con signo en BRAM, extendidos a 18 bits hacia el multiplicador. Registro de acumulación de 64 bits. El registro `QUANT_SHIFT` controla el desplazamiento a la derecha previo a truncar el resultado a una palabra de 32 bits para el DMA. Redondeo equivalente a TFLM, ajuste explícito de punto cero y saturación final a INT8 **No reportado en el PDF**. [sec. 5.3, p. 10](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf#page=10)

**Integración HW/SW.** Núcleo RV32IM de cinco etapas desarrollado en Verilog. El procesador configura el DMA *scatter–gather* y el acelerador a través de registros; el tráfico masivo va por la interconexión AXI. La integración periférica utiliza AXI4-Lite para control y AXI4 para los datos. El diseño utiliza las herramientas RISC-V existentes sin añadir *opcodes*. Integración TFLM, FreeRTOS y medidas basadas en `mcycle` **No reportado en el PDF**. [secs. 3–4, pp. 5–8 y sec. 10, p. 22](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf#page=5)

**Evaluación.** Para una tesela (4\times4) a 100 MHz, el cómputo aislado usa 11 ciclos (110 ns) y la latencia de tesela con protocolo es 320 ns en simulación. El modelo asigna 160 ns a DMA y 50 ns a control; el intervalo sostenido de teselas con solapamiento se deriva del modelo. En placa se validan los valores de salida, y sec. 7.6 delimita ese alcance frente al lenguaje más amplio del abstract. La potencia total de 148 mW es una estimación Vivado posimplementación, a 100 MHz y 25 °C, con 87 mW dinámicos y 61 mW estáticos. Uso de SAIF y energía por inferencia completa **No reportado en el PDF**. La comparación teórica se hace con un GEMM secuencial sin bloqueo. La comparación con software bloqueado y una CNN completa se deja como trabajo futuro. [sec. 5.4, p. 10, sec. 6.2, pp. 11–12, secs. 7.4–7.6, tabla 5, pp. 14–16, sec. 9.1, p. 20 y sec. 10, p. 22](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf#page=15)

**Reproducibilidad y veredicto.** Los autores describen RTL parametrizable y disponibilidad de datos por solicitud. URL de RTL público **No reportado en el PDF**. Replicar el patrón de control MMIO, transporte DMA, sumas parciales residentes y separación de tiempos. Para la adaptación, fijar tiempos medidos con NEORV32 o PULPissimo, reemplazar el camino de 64 bits por un contrato INT32 verificado y evaluar el solapamiento real y la equivalencia después de recuantizar. [secs. 9–10 y declaración de disponibilidad, pp. 20–22](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf#page=22)

### Sainz-Estebanez et al. 2024

**Identidad y rigor.** Unai Sainz-Estebanez, Unai Martinez-Corral y Koldo Basterretxea. *Hardware coprocessor integration with NEORV32: characterization for efficient implementation of RISC-V-based AI SoCs*. Actas IEEE de DCIS 2024, versión de conferencia. DOI 10.1109/DCIS62603.2024.10769177. Detalle del proceso de revisión **No reportado en el PDF**. [PDF, p. 1](../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf#page=1)

**Plataforma.** Se probaron bitstreams en Digilent Arty A7 35T y 100T. Flujo propietario Vivado y flujo abierto con GHDL, Yosys y herramientas de implementación física. Frecuencia absoluta, $F_{\max}$, LUT, FF, BRAM y DSP desglosados **No reportado en el PDF**. [sec. III, fig. 3, p. 3](../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf#page=3)

**Microarquitectura y aritmética.** Microcargas de integración con periféricos de prueba, con opciones con o sin almacenamiento y con o sin *pipeline*. Los diseños con búfer desacoplan temporalmente la entrega y la lectura. PE CNN, clasificación WS/OS/RS, teselado, `im2col`, INT8/INT32 y recuantización **No reportado en el PDF** para estas cargas. [secs. II–III, figs. 1–4, pp. 2–3](../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf#page=2)

**Integración HW/SW.** NEORV32 con XBUS (Wishbone), SLINK (AXI-Stream), CFS y CFU. El programa C usa las funciones de acceso propias de cada opción y el compilador RISC-V. XBUS se invoca con *load/store* de palabra; CFU se invoca con una instrucción personalizada y es una referencia de grano fino. DMA **No reportado en el PDF**. [sec. II, p. 2 y sec. IV, pp. 4–5](../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf#page=4)

**Evaluación.** La tabla II de simulación del SoC da 16 ciclos XBUS con software, 45 SLINK, 18–37 CFS y 8–13 CFU, según el diseño. Con núcleos con búfer, XBUS obtiene 1/5 dato/ciclo, CFS 1/15 y SLINK 1/20 en el SoC completo. Los bancos aislados de protocolo tienen fronteras de medida distintas. `mcycle` se lee en la simulación con VUnit y el listado 1 resta un ciclo atribuido a la lectura del CSR en ese banco. La tabla permite comparar transacciones del microbenchmark; los ciclos de cómputo de una CNN, la velocidad contra inferencia SW y la potencia/energía **No reportado en el PDF**. [sec. IV, listado 1, pp. 4–5 y tabla II, p. 5](../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf#page=5)

**Reproducibilidad y veredicto.** Los autores indican disponibilidad de código y scripts en GitHub. URL exacta del repositorio experimental **No reportado en el PDF**. Adoptar una medida por capas, con un microbenchmark de transacciones previo y una corrida del SoC completo con C. Calibrar la lectura de `mcycle` propia y medir el XBUS real del proyecto con DMA, tamaños de tesela y sincronización definidos. [sec. IV, p. 4](../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf#page=4)

### Yıldırım y Öztürk 2025

**Identidad y rigor.** Muhammed Yıldırım y Özcan Öztürk. *RISC-V Based TinyML Accelerator for Depthwise Separable Convolutions in Edge AI*. arXiv:2511.21232v1, preprint. Constancia de revisión por pares **No reportado en el PDF**. [PDF, p. 1](../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf#page=1)

**Plataforma.** Nexys A7-100T con Artix-7 XC7A100T. La tabla II da 20.922 LUT, 17.752 FF, 97 BRAM36 y 178 DSP para v3. La frecuencia de funcionamiento reportada es 100 MHz. La tabla VII de comparación atribuye 16,7 mil LUT, 15,4 mil FF y 81,5 BRAM a la fila de este trabajo; conservar separados los alcances de ambas tablas. La estimación ASIC independiente lista 0,284 mm² en 28 nm y 1,20 mm² en 40 nm en el resumen. $F_{\max}$ medido en FPGA **No reportado en el PDF**. [Resumen p. 1, sec. V-A, tablas I–III pp. 9–10, y tabla VII, p. 12](../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf#page=9)

**Microarquitectura y memoria.** Fusión por píxel de expansión pointwise, depthwise y proyección pointwise. Los pesos y entradas de las etapas se suministran desde bancos externos a los registros de la tubería; los mapas intermedios completos desaparecen. Expansión comparte la entrada de la ventana; depthwise reduce la ventana (3\times3); proyección mantiene las sumas parciales en acumuladores locales (OS). La v3 subdivide expansión y depthwise en MAC y cuantización para solapar cinco etapas con varios píxeles en vuelo. Padding lógico con el punto cero evita copiar un tensor acolchado. Un generador GEMM `im2col` **No reportado en el PDF**. [secs. III–IV, figs. 4–13, pp. 4–9](../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf#page=5)

**Aritmética.** Camino para la variante móvil evaluada INT8, con resultados intermedios de suma de 32 bits y sesgo, recuantización y activación entre etapas. La unidad de padding usa el punto cero de la activación. Criterio exacto de empate del redondeo y validación exhaustiva bit a bit del modelo **No reportado en el PDF**. [sec. IV, figs. 7–13, pp. 6–9 y tabla VII, p. 12](../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf#page=6)

**Integración HW/SW.** VexRiscv y LiteX sobre CFU Playground, con comando de función personalizada y memoria local en BRAM. Flujo de MobileNetV2 TFLite y validación capa por capa. Interfaz periférica estándar con DMA y cambio requerido del compilador **No reportado en el PDF**. [sec. IV y sec. V-A, pp. 5 y 8–9](../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf#page=9)

**Evaluación.** El máximo de 59,3× frente a software y 25,3× frente a la CFU de Prakash corresponde al tercer bloque de MobileNetV2, con 109,7 millones de ciclos en SW y 1,8 millones en v3 según la tabla III. La tabla II da 1,121 W con Vivado para v3. La comparación de memoria informa cerca de 87 % menos bytes movidos en las cargas seleccionadas. Desglose DMA/control, potencia de placa, SAIF y latencia de la red completa para v3 **No reportado en el PDF**. [sec. V-A, fig. 14 y tablas II–IV, pp. 9–10, y sec. V-C, tablas VI–VII, pp. 11–12](../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf#page=10)

**Reproducibilidad y veredicto.** El preprint da estructura y banco de comparación. URL de RTL específico **No reportado en el PDF**. Comparar únicamente el mismo bloque, dimensiones, tipo de cuantización y fronteras de tiempo. El resultado guía una variante fusionada detrás de un bus en XLR8ML. El grado de paralelismo y el contrato de invocación CFU corresponden al diseño publicado. [sec. V, pp. 9–12](../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf#page=9)

### SynapticCore-X de Parameshwara 2025

**Identidad y rigor.** Arya Parameshwara. *SynapticCore-X: A Modular Neural Processing Architecture for Low-Cost FPGA Acceleration*. arXiv:2511.12616v1, preprint. Constancia de revisión por pares **No reportado en el PDF**. [PDF, p. 1](../01_Anclas_de_Replicacion_FPGA_RISCV/SynapticCore-X_arXiv_2511.12616v1.pdf#page=1)

**Plataforma.** PYNQ-Z2, Zynq-7020 XC7Z020. Tabla III: 8.247 LUT, 6.892 FF, 52 bloques BRAM en la unidad de la tabla y 164 DSP. A 100 MHz, WNS de +0,594 ns. Geometría explícita de los bloques BRAM y $F_{\max}$ medido **No reportado en el PDF**. [sec. IV-F, tabla III, p. 4, y fig. 6, p. 5](../01_Anclas_de_Replicacion_FPGA_RISCV/SynapticCore-X_arXiv_2511.12616v1.pdf#page=4)

**Microarquitectura y aritmética.** Tesela con 16 MAC paralelos y registros parciales de salida. Scratchpad dual-port de 8 KB, DMA propuesto hacia DDR3 y descriptor *scatter–gather*. Control microcodificado para GEMM, convolución, pooling y ReLU. Implementación de punto fijo de 16 bits. Ancho explícito del acumulador, sanciones de saturación del datapath, recuantización a INT8 y mapeo `im2col` **No reportado en el PDF**. [sec. III, figs. 1–2 y tablas I–II, pp. 2–3](../01_Anclas_de_Replicacion_FPGA_RISCV/SynapticCore-X_arXiv_2511.12616v1.pdf#page=3)

**Integración HW/SW.** PicoRV32 RV32IMC con PCPI para comandos personalizados y registros MMIO para control y verificación. El *overlay* se valida con scripts Python en PYNQ. En las limitaciones, los autores indican que los intercambios grandes recurren a MMIO por ausencia de IP Xilinx DMA. El compilador utilizado para un modelo completo **No reportado en el PDF**. [secs. III-A, V y VI-D, pp. 2–3 y 5–7](../01_Anclas_de_Replicacion_FPGA_RISCV/SynapticCore-X_arXiv_2511.12616v1.pdf#page=7)

**Evaluación.** La prueba física cubre programación y registros, con inferencia de redes pendiente. Cómputo, transferencia y control desglosados para una CNN, comparación SW en el mismo núcleo y energía por inferencia **No reportado en el PDF**. La tabla III lista 1,842 W como estimación y la fig. 5 muestra 0,158 W estimados. El artículo carece de una reconciliación cuantitativa y de medición de potencia de placa. [Tabla III, p. 4, fig. 5, p. 5, secs. VI-D–VII, p. 7](../01_Anclas_de_Replicacion_FPGA_RISCV/SynapticCore-X_arXiv_2511.12616v1.pdf#page=7)

**Reproducibilidad y veredicto.** La sección de disponibilidad cita RTL, scripts y *bitstreams* MIT. Aprovechar el flujo de construcción con Tcl y la prueba incremental de registros. El contrato PCPI, los operandos de 16 bits y el alcance de las pruebas impiden usar sus resultados como referencia INT8 de inferencia. [Disponibilidad p. 8 y repositorio indicado por los autores](https://github.com/AryaP-1243/SynapticCore-X)

### Galetakis et al. EDGE 2023

**Identidad y rigor.** Manolis Galetakis, Stavros Kalapothas, Georgios Flamis, Paris Kitsos y Fotis Plessas. *Design and implementation of a compact RISC-V based Machine Learning accelerator on Low End FPGA*. Actas *Emerging Tech Conference: Edge Intelligence*, edición local 2023. Detalle de revisión por pares **No reportado en el PDF**. [PDF, p. 1](../01_Anclas_de_Replicacion_FPGA_RISCV/Galetakis_et_al_Compact_RISCV_Low_End_FPGA_EDGE2023.pdf#page=1)

**Plataforma.** Digilent Arty A7, Artix-7 35T. El SoC utiliza aproximadamente 5,5 mil LUT y 4,3 mil registros a 100 MHz. `Fmax` medido, bloques BRAM y DSP desglosados en el texto **No reportado en el PDF**. [sec. 4, figs. 2–4, pp. 5–6](../01_Anclas_de_Replicacion_FPGA_RISCV/Galetakis_et_al_Compact_RISCV_Low_End_FPGA_EDGE2023.pdf#page=6)

**Microarquitectura y aritmética.** Camino de producto punto SIMD con unidades separadas de MAC, sesgo y cuantizador, sincronizadas por un controlador CFU. La especialización de *loops* se decide a partir del perfilado de convolución y depthwise. Los comandos suministran *offset*, sesgo, cotas y operandos por bytes. El resultado se reescala y limita antes de la lectura. Array WS/OS/RS, teselado, `im2col` y ancho exacto del acumulador **No reportado en el PDF**. [sec. 3, algoritmo 1 y fig. 1, pp. 3–5](../01_Anclas_de_Replicacion_FPGA_RISCV/Galetakis_et_al_Compact_RISCV_Low_End_FPGA_EDGE2023.pdf#page=4)

**Integración HW/SW.** VexRiscv con CFU Playground, comandos personalizados desde las funciones de convolución. El CPU realiza la entrega de datos y lee el resultado. DMA, interfaz periférica estándar y cambio del compilador **No reportado en el PDF**. [secs. 3.1–4, pp. 3–5](../01_Anclas_de_Replicacion_FPGA_RISCV/Galetakis_et_al_Compact_RISCV_Low_End_FPGA_EDGE2023.pdf#page=5)

**Evaluación.** FOMO de detección de objetos, imágenes grises (96\times96) y perfiles en la misma plataforma con código original, optimización SW y SW+HW. Se reportan mejora global cercana a 3,7× y 2,5 s a 0,65 s aproximadamente por cuadro; el rail parcial del núcleo FPGA da un pico de unos 180 mW sobre 100 imágenes. Es una medición de la placa con un alcance de alimentación definido. Separación completa bus/cómputo, energía por imagen y SAIF **No reportado en el PDF**. [sec. 3 p. 3 y sec. 4, figs. 2–4, pp. 5–6](../01_Anclas_de_Replicacion_FPGA_RISCV/Galetakis_et_al_Compact_RISCV_Low_End_FPGA_EDGE2023.pdf#page=6)

**Reproducibilidad y veredicto.** Los autores citan la guía del framework CFU Playground. URL de RTL específico **No reportado en el PDF**. Es un precedente para medir por separado impacto de las optimizaciones C y hardware. Su cuantificación conjunta incluye la especialización de SW y la invocación CFU. [sec. 3, pp. 3–5](../01_Anclas_de_Replicacion_FPGA_RISCV/Galetakis_et_al_Compact_RISCV_Low_End_FPGA_EDGE2023.pdf#page=3)

### Design and FPGA Implementation of CNN Accelerator with RISC-V for System-on-Chip 2025

**Identidad y rigor.** Actas IEEE de ICDSINC 2025. DOI 10.1109/ICDSINC66221.2025.11448260. Autores y detalle del proceso de revisión **No reportado en el PDF**. [PDF, portada y pie editorial p. 4](../01_Anclas_de_Replicacion_FPGA_RISCV/Design_and_FPGA_Implementation_of_CNN_Accelerator_with_RISC-V_for_System-on-Chip.pdf#page=4)

**Plataforma.** Nexys A7-100T XC7A100T-CSG324. Dominios de 40 MHz en el procesador y 13 MHz en CNN. Tabla V, p. 5, publica WNS de 6,534 ns para el procesador. $F_{\max}$, LUT, FF, BRAM y DSP **No reportado en el PDF**. [sec. IV-D, figs. 10–11 y tabla V, pp. 4–5](../01_Anclas_de_Replicacion_FPGA_RISCV/Design_and_FPGA_Implementation_of_CNN_Accelerator_with_RISC-V_for_System-on-Chip.pdf#page=4)

**Microarquitectura y aritmética.** *Pipeline* especializado con ventanas en un búfer, bloques convolucionales, max-pooling y capas densas. Los PEs de convolución hacen producto punto de filtros con ventanas deslizantes. Etiquetas WS/OS/RS, teselado, `im2col`, ancho de pesos/activaciones/acumulador y contrato de recuantización/saturación **No reportado en el PDF**. [sec. IV-A–B, figs. 4–7, pp. 3–4](../01_Anclas_de_Replicacion_FPGA_RISCV/Design_and_FPGA_Implementation_of_CNN_Accelerator_with_RISC-V_for_System-on-Chip.pdf#page=3)

**Integración HW/SW.** Núcleo RISC-V de 32 bits en Verilog, acelerador CNN y salida de clase en el display. Bus estándar, DMA, flujo TFLM/FreeRTOS y cambios a compilador y pipeline atribuibles al acelerador **No reportado en el PDF**. [secs. III y IV-C–D, pp. 2–4](../01_Anclas_de_Replicacion_FPGA_RISCV/Design_and_FPGA_Implementation_of_CNN_Accelerator_with_RISC-V_for_System-on-Chip.pdf#page=4)

**Evaluación.** El abstract menciona reconocimiento de dígitos y la validación posterior describe CIFAR-10 en gris. Se indican 22.098 ciclos para el núcleo y 1.087 para el acelerador; la explicación de la tabla IV define los 1.087 como suma por etapas y distingue esa suma del tiempo real de una imagen en el *pipeline*. Los dominios de reloj también difieren. La fig. 11 presenta 0,229 W como análisis de potencia on-chip. Software exacto de referencia, método de estímulos del estimador, medición de placa, SAIF y separación cómputo/transferencia **No reportado en el PDF**. [Resumen, p. 1 y sec. IV, tabla IV y fig. 11, pp. 4–5](../01_Anclas_de_Replicacion_FPGA_RISCV/Design_and_FPGA_Implementation_of_CNN_Accelerator_with_RISC-V_for_System-on-Chip.pdf#page=5)

**Reproducibilidad y veredicto.** RTL público **No reportado en el PDF**. Usar como ejemplo de verificación de integración en la misma familia de dispositivo y reportar la latencia end-to-end con una frontera de tiempo común. Para una comparación cuantitativa se requiere resolver precisión, recursos y trabajo real por muestra. [sec. IV-D, pp. 4–5](../01_Anclas_de_Replicacion_FPGA_RISCV/Design_and_FPGA_Implementation_of_CNN_Accelerator_with_RISC-V_for_System-on-Chip.pdf#page=5)

## Dataflow y Roofline

Las páginas se cuentan desde el inicio de cada PDF. Las frecuencias de operación, los límites del modelo y Fmax se registran como medidas distintas. Las decisiones para XLR8ML se refieren a la Nexys A7-100T y al contrato INT8/INT32 con núcleo RISC-V intacto.

### Eyeriss y el análisis de row-stationary

#### Chen, Emer y Sze, ISCA 2016

Publicación revisada por pares. DOI 10.1109/ISCA.2016.40. [PDF](../02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2016_Dataflow_row_stationary.pdf)

- **Plataforma.** El modelo de energía usa una tecnología comercial de 65 nm (p. 2, metodología). No reportado en el PDF para recursos FPGA y Fmax de la comparación analítica.
- **Microarquitectura.** RS asigna la convolución de una fila a un PE. El arreglo comparte filas de pesos y activaciones entre PEs y reduce sumas parciales espacialmente. El mapeo pliega y replica el arreglo lógico sobre el físico, buscando reutilización en RF local, interconexión y GLB antes de acceder a DRAM. El artículo contrasta esta asignación con WS, OS y NLR (pp. 4–8, secs. III–V).
- **Aritmética e integración.** Evalúa el costo de operaciones y accesos de convolución. Contrato de recuantización INT8/INT32, ISA, bus, runtime y acople RISC-V: No reportado en el PDF.
- **Evaluación.** En las capas CONV de AlexNet, el modelo reporta eficiencia energética de RS de 1,4× a 2,5× frente a otros *dataflows*, bajo los límites de área y paralelismo comparados (p. 1, resumen, y p. 10, sec. VI). La descomposición por nivel de memoria procede del modelo de energía, apoyado por una demostración en silicio. Latencia de inferencia completa y transferencia atribuible a software: No reportado en el PDF.
- **Reproducibilidad y decisión.** RTL público del acelerador: No reportado en el PDF. Trasladar a Artix-7 el principio de reutilizar varias clases de datos. Emular una micro-SRAM por PE consumiría muchos puertos y bloques rígidos.

#### Chen, Krishna, Emer y Sze, IEEE JSSC 2017

Publicación revisada por pares. DOI 10.1109/JSSC.2016.2616357. [PDF](../02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2017_Acelerador_reconfigurable.pdf)

- **Plataforma.** TSMC 65 nm LP, dado de 4,0 × 4,0 mm, núcleo de 3,5 × 3,5 mm y reloj del núcleo entre 100 y 250 MHz según el punto de operación (p. 9, tabla IV). A 1 V usa 200 MHz y alcanza un pico de 33,6 GMAC/s (p. 9, sec. III). Usa 168 PEs en un arreglo de 12 × 14 y GLB de 108 kB. Cada PE contiene 448 bytes de SRAM para filtros y 24/48 bytes de registros para mapas de características/sumas parciales (pp. 3 y 9, fig. 4 y tabla IV). Para LUT, FF, BRAM y DSP de FPGA: No reportado en el PDF.
- **Microarquitectura.** Cada PE usa un MAC y scratchpads para activaciones, filtros y acumulaciones. El mapeo RS aprovecha reuso local y comunicación diagonal u horizontal según tensor. La red es reconfigurable y mantiene los datos del pase en chip, con compresión *run-length* entre GLB y DRAM y *data gating* de activaciones cero (pp. 3–8, sec. II).
- **Aritmética e integración.** Camino de datos de 16 bits para los datos de la convolución según sec. II, memoria de palabra de 16 bits y ReLU. Semántica TFLM INT8/INT32: No reportado en el PDF. El chip se integra con Caffe (sec. III, fig. 14, p. 9). Una interfaz RISC-V, MMIO, DMA y cambios de compilador para el caso XLR8ML: No reportado en el PDF.
- **Evaluación.** El chip mide 23,1 GMAC/s y 278 mW en las convoluciones de AlexNet, con lote 4 (pp. 9–10, tabla V). VGG-16 mide 0,7 cuadros/s y 236 mW en sus capas CONV, con lote 3 (p. 11, tabla VI). La tabla V distingue latencia de procesamiento y la medición que incluye el tráfico de DRAM. El desglose por bloque usa simulación posimplementación y la potencia de chip citada es de silicio (pp. 9–11). Baseline del mismo RISC-V: No reportado en el PDF.
- **Reproducibilidad y decisión.** RTL público del chip: No reportado en el PDF. Aprovechar el desglose entre tráfico y procesamiento y la adaptación del mapeo a cada capa. El punto de operación, voltaje, precisión y lote condicionan las cifras.

#### Chen, Emer y Sze, IEEE Micro 2017

*Using Dataflow to Optimize Energy Efficiency of Deep Neural Network Accelerators*. Artículo técnico de revista. [PDF](../02_Fundamentos_Dataflow_y_Roofline/Dataflow_eficiencia_energetica_DNN_2017.pdf)

- **Plataforma y arquitectura.** Modelo de acelerador espacial con RF, red de PEs, búfer global y DRAM. La fig. 4, p. 4, normaliza el costo por acceso respecto del MAC y distingue los niveles de memoria. La evaluación compara WS, OS, RS y NLR con igual restricción de área, no con un mapeo fijo arbitrario (pp. 5–9).
- **Aritmética e integración.** El costo normalizado ilustra MAC y transferencia. Contrato INT8/INT32, Fmax, recursos, acople RISC-V, runtime y código abierto del caso: No reportado en el PDF.
- **Evaluación y decisión.** Análisis de AlexNet. La energía por MAC se descompone por tensor y tipo de acceso (p. 9, figs. 9–10). Usar conteos de tráfico por nivel como covariables con ciclos y energía, evitando importar los costos normalizados del modelo a Artix-7.

### Roofline y exploración de mapeo

#### Chan Park, Sungkyung Park y Chester Sungchung Park, IEEE Access 2020

Publicación revisada por pares. DOI 10.1109/ACCESS.2020.3025550. [PDF](../02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf)

- **Plataforma.** Simulación con los supuestos de referencia Virtex-7 VX485T, 4,5 GB/s DDR y reloj de 100 MHz, con máximo de 2.800 DSP según sec. V-A, pp. 10–11. Son entradas del modelo. Fmax, utilización obtenida tras síntesis y potencia FPGA: No reportado en el PDF.
- **Microarquitectura.** Compara el espacio de desenrollado de bucles y de teselado de WS, OS, RS y NLR. Los parámetros de paralelismo y el número de pases gobiernan la ocupación del arreglo, la reutilización local y la capacidad de GLB. NLR toma datos del GLB sin scratchpad por PE. El modelo supone búfer doble para superponer transferencias con cómputo (pp. 4–11, secs. III–V). El CCR usa **OP/byte** contado entre DRAM y GLB (p. 5, sec. IV-A). En XLR8ML se puede usar MAC/byte con el techo de cómputo expresado en MAC/s.
- **Aritmética e integración.** Receta bit-exact INT8/INT32, árbitro real del bus, core RISC-V, runtime y cambios de compilador: No reportado en el PDF.
- **Evaluación.** El barrido incluye capas convolucionales de AlexNet y VGG-11. Figuras 14–17 y tablas de sec. V ilustran que cambia el mejor mapeo con la forma de capa y el presupuesto de memoria. El costo de transacción real de un SoC, el software de control y el solapamiento imperfecto quedan fuera de la simulación. Speedup de inferencia completa, energía y RTL abierto: No reportado en el PDF.
- **Decisión.** Usar los casos OS, WS y RS para definir un barrido de teselas con límites por capacidad **y** puertos de BRAM. Calibrar un techo por enlace físico y añadir términos de configuración, sincronización y colas al total.

#### Sabatini et al. 2026

**Referencia.** Anna Sabatini, Roberto Bagnato, Danilo Pietro Pau y Luca Vollero. *Offloading Boundaries in a Heterogeneous Embedded SoC: Characterization on CPU-FPGA*. *Semiconductor and Heterogeneous Integration*, 2026. DOI 10.3390/shi1030012. [Portada del PDF](../02_Fundamentos_Dataflow_y_Roofline/Sabatini_et_al_2026_Offloading_Boundaries_CPU_FPGA.pdf#page=1)

- **Plataforma y recursos.** AMD Kria KV260 con módulo K26 Zynq UltraScale+, Arm Cortex‑A53 y lógica programable a 100 MHz (sec. 3.2, tabla 2, p. 7). Los aceleradores HLS de una y cuatro vías ocupan respectivamente 1.751/2.817 LUT y 2.607/3.259 FF. Cada uno usa un RAMB18 y cero DSP (tabla 3, p. 9). La tabla documenta cierre a la frecuencia del ensayo. El Fmax medido por barrido figura como **No reportado en el PDF**.
- **Carga y acople.** Kernel sintético en `uint32` con tamaño e intensidad parametrizables. Referencias software con uno y cuatro núcleos Arm sobre Linux. El host controla por AXI4‑Lite y el acelerador usa interfaces AXI de datos hacia DDR con búfer DMA no coherente (secs. 3.3–3.7, pp. 7–10). El kernel carece de la requantización INT8/INT32 de XLR8ML (sec. 5.7, p. 23).
- **Qué mide.** El intervalo que llaman *kernel time* ya incluye arranque, sondeo y tráfico DDR. El extremo a extremo añade programación y sincronización de caché, con preparación de buffers y verificación fuera de esa ventana (sec. 3.8, p. 10). Se verificó la salida exacta en las 1.260 invocaciones del experimento (sec. 4.1, p. 12). En los casos medidos, el acelerador con mejor resultado quedó entre 13 y 22 veces más lento de extremo a extremo que la referencia de cuatro núcleos (sec. 4.7, figura 5, pp. 18–19).
- **Predicción frente a experimento.** La figura 4(a), p. 17, reúne datos medidos y modelos calibrados. La figura 4(b) proyecta otras configuraciones. La pérdida de ráfagas en el diseño de cuatro vías elevó el costo de transferencia (sec. 4.5, pp. 15–16). El tamaño del arreglo y la capacidad del enlace se deben medir conjuntamente.
- **Uso en XLR8ML.** Adoptar el barrido de tamaño e intensidad, declarar los límites de cada intervalo y contrastar predicciones con casos medidos. XLR8ML prueba cómo cambia el punto de cruce con la ruta de transporte en RISC‑V y Artix‑7 para operadores TinyML INT8/INT32. La declaración de disponibilidad (p. 24) indica que los autores publican fuentes HLS, bitstreams, scripts y datos de medición. [Artefactos indicados por los autores](https://github.com/sab-anna/Offloading-Boundaries-CPU-FPGA)

#### Zhaoqin Li, arXiv:2505.08992v3, 2025

Survey, preprint. La revisión por pares de esta versión no consta en el PDF. [PDF](../02_Fundamentos_Dataflow_y_Roofline/Revision_dataflow_tiling_FPGA_EdgeAI_2025.pdf)

- **Plataforma y microarquitectura.** Taxonomía WS, OS, RS y NLR, jerarquías, bloqueo multinivel, buffers y casos de FPGA (pp. 2–8, secs. II–V). Introduce MAESTRO y Timeloop y contrasta sus representaciones (pp. 4–5, tabla I).
- **Aritmética e integración.** Las precisiones y los runtimes pertenecen a los trabajos citados. Un sistema propio con bit-exact TFLM, Fmax, ocupación o cifras de potencia: No reportado en el PDF.
- **Evaluación y decisión.** Usar las definiciones para describir los parámetros de mapeo y su correspondencia con los bancos físicos. Confirmar cada cifra de las tablas de literatura en la fuente experimental. RTL del autor para un SoC comparable: No reportado en el PDF.

#### Gookyi, Lee, Kim, Jang y Lee, Sensors 2023

*Deep Learning Accelerators’ Configuration Space Exploration Effect on Performance and Resource Utilization: A Gemmini Case Study*. Revista revisada por pares. DOI 10.3390/s23052380. [PDF](../02_Fundamentos_Dataflow_y_Roofline/Gemmini_exploracion_configuracion_2023.pdf)

- **Plataforma.** Los diseños se sintetizan en Virtex UltraScale+ XCVU19P-FSVA3824-1-E (p. 15, sec. 4.2). La configuración de 8 × 8 con im2col en hardware ocupa 91.695 LUT, 34.414 registros CLB, 96 BRAM y 149 DSP (p. 19, tabla 2). Verilator usa 100 MHz para estimar tiempos, sin establecer Fmax de la implementación (pp. 14–15, secs. 4.1–4.2).
- **Microarquitectura.** Array sistólico configurable WS u OS, bancos de scratchpad y acumulador con DMA. La unidad opcional im2col genera direcciones y lee datos vía scratchpad (pp. 6–11, sec. 3). Recuantización bit-exact respecto a TFLM: No reportado en el PDF.
- **Integración.** Rocket y Gemmini de Chipyard, con comandos al acelerador desde programas C y sus bibliotecas. Es un ejemplo de extensión en el ecosistema, con simulación y síntesis separadas (pp. 5 y 13–15). Repositorio de código y configuración asociado en ref. [39].
- **Evaluación.** Baseline Rocket, tamaños de matrices sintéticas y descomposición por estrategia im2col/dataflow en Verilator, pp. 15–18, tablas 1 y figs. 15–16. La potencia es de estimación de Vivado, no un resultado de placa (p. 20, sec. 5.2). Speedup de inferencia TFLM en placa: No reportado en el PDF.
- **Decisión.** Reutilizar la metodología de barrido y llevar por separado el motor de direccionamiento y la ruta de cómputo. Las configuraciones de referencia exceden el presupuesto de LUT de la Nexys A7-100T.

#### Kwon, Lai, Pellauer, Krishna, Chen y Chandra, HPCA 2021

*Heterogeneous Dataflow Accelerators for Multi-DNN Workloads*. Congreso revisado por pares. [PDF](../02_Fundamentos_Dataflow_y_Roofline/Dataflow_heterogeneo_multi_DNN.pdf)

- **Plataforma y arquitectura.** Acelerador heterogéneo con varios sustratos de *dataflow* fijo, cada uno con PEs y memoria local, bajo un reparto de ancho de banda. Herald asigna capas y explora particiones de PEs y ancho de banda (pp. 4–8, secs. III–V).
- **Aritmética e integración.** Contrato INT8/INT32, RTL de un SoC RISC-V, runtime y ruta de host del prototipo: No reportado en el PDF.
- **Evaluación.** Distintas combinaciones de redes multitarea. MAESTRO para latencia y biblioteca de 28 nm para modelar el costo energético (p. 8, sec. V-A). El producto energía–retraso modelado depende del número de PEs y ancho de banda compartido. Fmax, recursos de placa y energía medida: No reportado en el PDF.
- **Decisión.** Usar la asignación de anchos de banda por capa y el análisis de trabajo heterogéneo para comparar *dataflows*. Adoptar inicialmente un sustrato compartido por la presión de área de la Artix-7.

### Implementaciones de reutilización local

#### Lesniak, Gutermann, Harbaum y Becker, ACM GLSVLSI 2024

Publicación revisada por pares. DOI 10.1145/3649476.3658737. [PDF](../02_Fundamentos_Dataflow_y_Roofline/Row_stationary_mejorado_acelerador_CNN_2024.pdf)

- **Plataforma.** Zynq UltraScale+ XCZU7EV (ZCU104), 10 × 7 PEs, scratchpad de 128 kB y Vivado 2023.1 (sec. 4.1, p. 4). sec. 4.2, p. 5, discute scratchpad a 250 MHz y PE a 50 MHz para la prueba de razón de relojes. La medición TRS de sec. 4.3 usa 100 MHz (p. 6). La tabla 3, p. 6, reporta 64.132 LUT, 36.501 registros y 201 BRAM para 10 × 7 y 147.996 LUT, 82.338 registros y 264 BRAM para 14 × 12. Fmax global y DSP: No reportado en el PDF.
- **Microarquitectura.** PE configurable con buffers de fila y FIFOs, scratchpad global, árbitros de activaciones y una matriz sistólica. SRS mapea filas de filtro a posiciones contiguas. TRS cambia su orientación y lleva activaciones desde el borde inferior, reduciendo los FIFOs de entrada activos y favoreciendo capas con más canales. La reutilización de 1 × 1 es limitada en el modelo de sec. 4.2. Modela particiones según la forma y los buffers (pp. 2–5, secs. 2–4). im2col explícito u operando comprimido: No reportado en el PDF.
- **Aritmética e integración.** Semántica concreta INT8/INT32, recuantización, puntos cero y saturación: No reportado en el PDF. Núcleo ARM Cortex-A53, Linux 5.15.19, driver de configuración y biblioteca de mapeo, AXI y PCIe opcional (sec. 4.1, p. 4). No hay dependencia de una extensión RISC-V.
- **Evaluación.** Simulación RTL ciclo a ciclo con activaciones y pesos aleatorios y barrido de geometría/FIFOs. El máximo de 2,3× anunciado compara capas y mapeos del mismo diseño (sec. 4.3, p. 6). La medición de una convolución TRS con R = S = 3 y C = M = 10 da 4,012 GOPS a 100 MHz incluyendo precarga y escritura, sin solapamiento entre trabajos (p. 6). Inferencia completa contra SW y consumo: No reportado en el PDF.
- **Reproducibilidad y decisión.** El texto declara una implementación VHDL completa y entorno de simulación (p. 1 y apéndice A, p. 7). Usar una variante RS compacta con arbitraje y bancos BRAM, manteniendo idéntica aritmética, interfaz y nivel de instrumentación respecto de OS. El ancho de banda del scratchpad condiciona el escalado y la configuración 10 × 7 ya supera el límite de LUT de la XC7A100T. [Repositorio citado por los autores](https://github.com/itiv-kit/flexnngine)

#### Fornt, Fontova-Musté, Caro, Abella, Moll, Altet y Studer, IEEE TVLSI 2023

Publicación revisada por pares. DOI 10.1109/TVLSI.2023.3286122. [PDF](../02_Fundamentos_Dataflow_y_Roofline/GeMM_im2col_en_linea_2023.pdf)

- **Plataforma.** GF22FDX de 22 nm, área de circuitos de 0,897 mm² dentro de un área de *floorplan* de 1,09 mm² (p. 3, sec. III, fig. 5). En simulación poslayout a 0,8 V reporta frecuencia máxima de 555 MHz, 284 GFLOP/s de pico FP16, 258 mW a ese régimen y 1,10 TFLOP/s/W (p. 3, tabla I). LUT, FF, BRAM y DSP: No reportado en el PDF.
- **Microarquitectura.** Arreglo OS de 16 × 16 con acumulación por salida y tres SRAM de 32 kB con doble buffer, cada una con bus de 256 bits (p. 3, sec. III). El feeder genera ventanas *on-the-fly*: mantiene filas contiguas, selecciona posiciones de kernel, hace *gather* en registros y encola por fila para el escalonamiento sistólico. Soporta *stride* y dilatación bajo la configuración del patrón (sec. II, pp. 1–3). Se mantiene en memoria el formato nativo.
- **Aritmética e integración.** MAC derivado de FPnew y acumulación, ambos FP16 (p. 3, sec. III). INT8/INT32, recuantización y host/driver RISC-V con MMIO: No reportado en el PDF. La referencia CPU para im2col explícito modela la transferencia posterior al *lowering*.
- **Evaluación.** ARPN, ResNet-50, VGG-16 y YOLOv3, comparados con im2col explícito. Tablas II–III y fig. 6, p. 4, separan bytes/operación, transacciones y esperas de memoria a un ancho de banda LPDDR3 supuesto de 6,4 GB/s. Se reduce más de la mitad de los bytes por operación en la mayoría de los modelos, y se usa DRAMPower para estimar energía de DRAM. El análisis no carga el costo de la CPU en el caso explícito. Medición de silicio e inferencia con TFLM: No reportado en el PDF.
- **Reproducibilidad y decisión.** FPnew citado como componente abierto. RTL integral del acelerador: No reportado en el PDF. Implementar primero un generador de direcciones sencillo y comparar tráfico con el mismo OS y la misma ABI, con teselas que incluyan *halo*.

#### Sestito, Agwa y Prodromakis, IEEE TCASAI 2025

*TrIM, Triangular Input Movement Systolic Array for Convolutional Neural Networks*. Manuscrito aceptado para publicación. DOI 10.1109/TCASAI.2025.3591073. [PDF](../02_Fundamentos_Dataflow_y_Roofline/TrIM_movimiento_triangular_CNN_2025.pdf)

- **Plataforma.** El resultado original de este PDF es principalmente analítico. La sec. VI, p. 12, remite a la implementación previa [33] al citar Zynq UltraScale+, reloj de 150 MHz, pico de 453,6 GOP/s e inferencia VGG-16 de 78,6 ms. Modelo exacto de FPGA y LUT/FF/BRAM/DSP de ese prototipo: No reportado en el PDF.
- **Microarquitectura.** Movimiento triangular con desplazamientos de activaciones y una fila de buffers de registros SRB. Reutiliza posiciones de la ventana entre PEs sin materializar im2col, combina pesos estacionarios con propagación de entradas y reduce psums verticalmente. Kernels y mapas mayores se acomodan por partición de bloques y acumulación de resultados (secs. III–IV, pp. 4–8, y sec. VI, p. 12).
- **Aritmética e integración.** PE con multiplicador y sumador. Formato numérico del prototipo, recuantización, punto cero, core, bus, DMA y runtime: No reportado en el PDF.
- **Evaluación.** Compara WS, RS y TrIM sobre fórmulas de accesos, throughput por PE y profundidad de registros para diferentes geometrías (sec. V, pp. 9–12). Las comparaciones se aplican al almacenamiento y movimiento modelados bajo sus hipótesis. Potencia/energía primaria en placa y baseline SW RISC-V: No reportado en el PDF.
- **Reproducibilidad y decisión.** RTL público: No reportado en el PDF. Tratar TrIM como opción de reuso de ventanas después de medir el costo de un feeder/RS compacto. Convertir los bancos de SRB a buffers de línea solo tras comprobar el ancho de banda interno y la latencia de llenado.

#### Zong, Ma, Ren, Cao, Li y Liu, Sensors 2026

*Architecture Design of a Convolutional Neural Network Accelerator for Heterogeneous Computing Based on a Fused Systolic Array*. Artículo revisado por pares. DOI 10.3390/s26020628. [PDF](../02_Fundamentos_Dataflow_y_Roofline/Zong_et_al_2026_Fused_Systolic_Array.pdf)

- **Plataforma.** La sec. 4.1, p. 10, indica Nexys Video, escribe `XCA7A35T` y da reloj de 100 MHz. Las tablas 4–5, pp. 11–12, rotulan Artix-7 200T y reportan 10.975 LUT, 6.670 FF, 269,50 BRAM y 123 DSP. La discrepancia exige conservar la identificación tal como aparece en la tabla y bloquear una atribución a XC7A35T. Fmax: No reportado en el PDF.
- **Microarquitectura y aritmética.** Arreglo sistólico fusionado para convolución y bloques CBS/POOL con memoria dedicada. Fusión de operadores del YOLOv5n y FP32 (pp. 4–9 y p. 12, tabla 5). Recuantización TFLM y política de tiling equivalente a XLR8ML: No reportado en el PDF.
- **Integración y evaluación.** SoC con CPU RISC-V, DTCM e interfaces ICB/AXI (p. 9, fig. 6). PC para entrenamiento y verificación (sec. 4.1). Tabla 5 da 20,6 GOP/s y 10,46 GOP/s/W para FP32, con comparadores de plataformas y precisiones heterogéneos. Desglose de ciclos host/cómputo, evaluación bit-exact y porcentaje de actividad SAIF: No reportado en el PDF.
- **Decisión.** La fusión puede disminuir materializaciones intermedias. La ocupación de memoria de este diseño y su FP32 hacen necesario reevaluar el método con el contrato de XLR8ML. RTL público y cambio de toolchain: No reportado en el PDF.

### Tutoriales y criterios de evaluación

#### Sze, Chen, Yang y Emer, tutorial y survey 2017

La copia es arXiv:1703.09039v2. El PDF local identifica una versión de autor y presenta la síntesis de literatura. [PDF](../02_Fundamentos_Dataflow_y_Roofline/Tutorial_procesamiento_eficiente_DNN_2017.pdf)

- **Arquitectura y plataforma.** Taxonomía de arreglos espaciales, reuse de pesos/activaciones/psums, RF–GLB–DRAM, WS/OS/RS/NLR y comparación de plataformas (pp. 12–19, sec. VI). Cuantización y sparsity en sec. VII, pp. 19–26.
- **Integración, aritmética y evaluación.** Resume múltiples aceleradores, precisiones y bancos de prueba. Plataforma propia, Fmax, recursos, host, bus, runtime, energía de un diseño propio y RTL: No reportado en el PDF.
- **Decisión.** Definir la jerarquía física antes de elegir paralelismo y comparar métricas con la guía de sec. VIII, pp. 26–28.

#### Emer, Sze y Chen, tutorial ISCA 2019

Diapositivas docentes. La revisión por pares de un resultado experimental propio no consta. [PDF](../02_Fundamentos_Dataflow_y_Roofline/Tutorial-on-DNN-05-DNN-Accelerator-Architectures.pdf)

- **Arquitectura y uso.** Describe topologías, el costo de la jerarquía de memoria, casos ShiDianNao y Eyeriss, y cómo tiling y asignación espacial cambian el reuso (diapositivas pp. 13–17, 39–64).
- **Evaluación e integración.** Cita plataformas y resultados publicados. Aritmética, bus, runtime, Fmax, ocupación, comparación bit-exact y repositorio de un diseño propio de estas diapositivas: No reportado en el PDF.
- **Decisión.** Usar los diagramas para fijar vocabulario, y citar el paper de origen al respaldar una cifra.

#### Sze, Chen, Yang y Emer, IEEE Solid-State Circuits Magazine 2020

*How to Evaluate Deep Neural Network Processors: TOPS/W (Alone) Considered Harmful*. Artículo técnico de revista. DOI 10.1109/MSSC.2020.3002140. [PDF](../02_Fundamentos_Dataflow_y_Roofline/Metricas_procesadores_DNN_TOPS_W.pdf)

- **Arquitectura, aritmética e integración.** Interpreta un procesador DNN típico por PEs, jerarquía de almacenamiento y dependencias del modelo y la precisión. Hardware FPGA propio, utilizaciones, Fmax, bus, runtime o RTL: No reportado en el PDF.
- **Evaluación.** Separa pico, throughput efectivo, latencia y energía inferencial, y muestra cómo el *batch*, la utilización, el alcance de potencia y el modelo cambian las comparaciones (pp. 4–12). No presenta una inferencia RISC-V de referencia ni un experimento de placa propio.
- **Decisión.** Reportar ciclos/capa y ciclos/inferencia con lote, alcance y referencia SW explícitos, y distinguir potencia del acelerador frente a sistema.

## Integración y runtimes

Los localizadores «p.» indican páginas físicas de las copias enlazadas. Las pruebas de software, la simulación, la síntesis, el estimador de potencia y la instrumentación física se identifican según el método de cada artículo.

### Manor y Greenberg 2022

**Identidad y rigor.** Erez Manor y Shlomo Greenberg. *Custom Hardware Inference Accelerator for TensorFlow Lite for Microcontrollers*. Artículo editorial revisado por pares en *IEEE Access*, DOI 10.1109/ACCESS.2022.3189776. [PDF, p. 1](../03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf#page=1)

**Plataforma.** Ultra96 con MicroBlaze, NPU de HLS y DDR externa. La tabla 1 registra 2.423 LUT, 2.985 FF, 14 BRAM y 17 DSP para la NPU. Para el sistema MCU-NPU reporta 4.530 LUT, 5.093 FF, 20 BRAM y 20 DSP, y para MicroBlaze indica 3 DSP. El párrafo de la misma página atribuye esos 3 DSP a la NPU. El desglose del DPE y QAE de la tabla respalda los 17 DSP de la NPU. La configuración principal trabaja a 100 MHz. Geometría del bloque BRAM y $F_{\max}$ **No reportado en el PDF**. [sec. IV, tablas 1–2, p. 7](../03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf#page=7)

**Microarquitectura y memoria.** Un decodificador RTD extrae pesos comprimidos de DDR y los alimenta a la unidad de producto punto DPE. El DPE aplica RLE y salta ceros, genera las direcciones del dato y acumula localmente. El QAE aplica cuantización y activación y vuelve a escribir por AXI4. Se reutiliza el procesamiento en convolución y capas densas y se configura el operador mediante registros. Una clasificación WS/OS/RS explícita de la NPU, un arreglo PE 2D y generación `im2col` **No reportado en el PDF**. [sec. III-A, figs. 1–5, algoritmos 1–2, pp. 4–6](../03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf#page=4)

**Aritmética.** El datapath descrito usa peso int8 con punto cero cero, activación de entrada uint8, acumulación de 32 bits y salida de 8 bits. Tras restar el *offset* de entrada, añadir sesgo y desplazar para reescalar, aplica punto cero de salida y ReLU o los límites de activación. El artículo verifica funcionalidad contra TFLite. Cobertura de casos de empate, comparación exhaustiva bit a bit del modelo y convención de saturación para activaciones firmadas propias de XLR8ML **No reportado en el PDF**. [sec. III-A, eq. 1, figs. 1 y 5, pp. 4–6 y sec. IV p. 7](../03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf#page=4)

**Integración HW/SW.** MicroBlaze ejecuta TFLM y un *kernel* adicional para invocar la NPU. Control AXI4-Lite, lectura de pesos por DMA maestro y lectura/escritura de datos por AXI4 maestro. Separan el modelo en mini-FlatBuffer y pesos externos, con compresión RLE para los modelos podados. La referencia usa TFLM original en el mismo MCU con GCC `-Os`. El diseño evita extensiones de ISA; el *runtime* y la representación de los datos sí cambian. [sec. III, figs. 1 y 6–8, pp. 4–7 y sec. IV, p. 7](../03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf#page=7)

**Evaluación.** En la tabla 7, VWW tarda 20.510 ms en MCU, 99,4 ms en el sistema acelerado denso (206×) y 28,3 ms con poda (724×). KWS pasa de 7.470 ms a 40,3 ms (185×) denso o 11,6 ms (644×) con poda. La tabla 6 separa operadores de KWS y la tabla 2 compara con otros procesadores que operan a distintas frecuencias. La tabla 1 da 47 mW para NPU y 80 mW para SoC, estimación Xilinx Power Estimator. El desglose temporal de transferencia/control, SAIF y energía física por inferencia **No reportado en el PDF**. [sec. IV, tablas 1–2, 6–7 y fig. 9, pp. 7–9](../03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf#page=9)

**Reproducibilidad y veredicto.** URL del RTL o del *kernel* TFLM modificado **No reportado en el PDF**. Adoptar el desacoplamiento AXI y la cuantización posterior a los MAC como patrón. En XLR8ML, mantener fijos el modelo, los pesos, el runtime y el núcleo para atribuir ganancias a la aceleración y probar poda aparte. [secs. III–V, pp. 4–9](../03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf#page=7)

### Li et al. 2026 · ZTA-Q

**Identidad y rigor.** Yike Li, Ajay Kumar M, Vishnu PS, Dimitrios S. Nikolopoulos, Bo Ji, Hans Vandierendonck y Deepu John. *ZTA-Q: an Open-source RISC-V Platform for Accurate Quantized CNN Inference*. Copia arXiv:2610.01867v1. Acreditación de revisión por pares en esta copia **No reportado en el PDF**. [PDF, p. 1](../03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf#page=1)

**Plataforma.** Digilent Arty A7-100T, no la Nexys del proyecto. Para ZTA-Q, 47.126 LUT, 52.084 registros, 85,5 BRAM en la unidad de tabla y 160 DSP a 83,3 MHz. El ztachip base registra 37.320 LUT, 46.251 registros, 85,5 BRAM y 64 DSP. Geometría de los BRAM, $F_{\max}$ medido, potencia y energía **No reportado en el PDF**. [sec. III-A, tabla III pp. 3–4](../03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf#page=3)

**Microarquitectura y memoria.** VexRiscv y controlador de datos coordinan un motor SIMD multinúcleo. Cada núcleo de aceleración tiene cuatro *pcores* de ocho carriles. El *dataplane* y *stream processor* administran DDR y memorias de los *pcores*. El compilador ajusta el agrupamiento y tesela canales de salida; pares multiplicador/desplazamiento se cargan junto a cada tesela. Clasificación WS/OS/RS y uso de `im2col` **No reportado en el PDF**. [sec. II-A–B, fig. 1, p. 2](../03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf#page=2)

**Aritmética.** Para la variante firmada, activaciones INT8 con punto cero de entrada, pesos convolucionales simétricos y acumulador INT32 con sesgo incluido. El producto con multiplicador firmado INT16 se corrige por signo y se desplaza 15 bits. Una segunda etapa redondea el desplazamiento de escala por canal usando signo, bit de redondeo y *sticky*. Después, el *stream processor* suma el punto cero de salida y aplica activación. Tabla IV también contiene un modelo UINT8. Saturación y empates definidos como un contrato bit a bit validado en todos los operadores **No reportado en el PDF**. [sec. II-B–C, eqs. 2–4 y fig. 1, pp. 2–3](../03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf#page=3)

**Integración HW/SW.** Parte del SoC ztachip con parser y compilador de modelos TFLite, que generan configuraciones de registros y programas tensoriales. El VexRiscv lanza operadores, el motor conserva intermedios de acumulación localmente y el flujo adapta el compilador de modelos para cuantización por canal. Protocolo exacto de bus CPU-acelerador y cambio del pipeline de CPU **No reportado en el PDF**. [sec. II-A–C, fig. 1, pp. 2–3](../03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf#page=2)

**Evaluación.** La ablación de MobileNetV2 mide error de salida por capa y exactitud de clasificación para distintas aproximaciones de redondeo. La tabla II usa un subconjunto de ImageNet, mientras la tabla IV da evaluación completa con MNIST o ImageNet. Así, MobileNetV2 INT8 tarda 170,0 ms en FPGA y presenta 70,68 % *top-1* frente a 70,72 % de TFLite en la tabla IV. El redondeo del desplazamiento se identifica como factor dominante en la fidelidad observada. La evidencia de equivalencia bit a bit completa, el *speedup* respecto a CPU puro en el mismo FPGA y el desglose cómputo/comunicación **No reportado en el PDF**. [sec. III-A–B, fig. 2 y tablas II–IV, pp. 3–4](../03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf#page=4)

**Reproducibilidad y veredicto.** El preprint remite a modelos y scripts de evaluación y a la base abierta ztachip. Mantener datos intermedios INT32 dentro del hardware y parametrizar el posprocesado por canal son ideas transferibles a XLR8ML. Usar el mismo cálculo de referencia de TFLM para coeficientes, signos y saturación, y construir pruebas de comparación por tensor antes de aceptar un modo aproximado. [sec. III-B, p. 4 y repositorio indicado](https://github.com/kevinli-hw/ZTA-Q)

### Garofalo et al. 2022 · DARKSIDE

- **Identidad y rigor.** Angelo Garofalo, Yvan Tortorella, Matteo Perotti, Luca Valente, Alessandro Nadalini, Luca Benini, Davide Rossi y Francesco Conti. *DARKSIDE: A Heterogeneous RISC-V Compute Cluster for Extreme-Edge On-Chip DNN Inference and Training*. IEEE *Open Journal of the Solid-State Circuits Society*, revista revisada por pares. DOI 10.1109/OJSSCS.2022.3210082. [PDF, p. 1](../03_RISCV_Integracion_y_Runtimes/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf#page=1)
- **Plataforma.** ASIC TSMC de 65 nm. Die total de 12 mm² y clúster de 4,84 mm². Objetivo de 250 MHz en peor condición y máximo medido de 290 MHz a 1,2 V. Recursos FPGA **No reportado en el PDF** para el ASIC. [sec. III, figs. 8–10, p. 7](../03_RISCV_Integracion_y_Runtimes/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf#page=7)
- **Microarquitectura y aritmética.** Clúster de ocho núcleos RVNN, motor depthwise DWE, TPE para multiplicación tensorial en FP16 y DataMover para reorganización de datos. Los motores HWPE mantienen búferes pequeños y comparten TCDM de 128 kB en 32 bancos SRAM de 4 kB. Aritmética entera de precisión múltiple en los núcleos y acarreo de datos para teselas. La equivalencia de una ruta de recuantización INT8 de TFLM **No reportado en el PDF**. [sec. II, figs. 1–7, pp. 3–7](../03_RISCV_Integracion_y_Runtimes/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf#page=3)
- **Integración y evaluación.** Los HWPE exponen registros MMIO de control y un puerto ancho hacia la TCDM. Los núcleos también usan extensiones RVNN, por lo que el sistema combina aceleración dedicada y cambios de ISA. Advantest hp9300 mide los kernels de MatMul en silicio. Los picos de 65 GOPS y 835 GOPS/W corresponden al barrido de cargas enteras y condiciones de operación. MobileNetV2 completo usa emulación GVSOC con L2 modelada de 2 MB para alojar la red. Distinción de tiempos MMIO/transferencia/cómputo para una Nexys, SAIF y runtime TFLM **No reportado en el PDF**. [sec. III y sec. IV-A–B, figs. 8–14, pp. 7–9](../03_RISCV_Integracion_y_Runtimes/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf#page=9)
- **Reproducibilidad y veredicto.** El artículo enlaza el emulador GVSOC y la especificación HWPE. URL de RTL completo de DARKSIDE **No reportado en el PDF**. Adoptar puertos separados de datos/control y bancos de memoria bajo un presupuesto explícito. Comparar por separado ASIC medido y modelo de inferencia, y caracterizar el acceso a BRAM con el arbitraje propio del FPGA. [sec. II p. 3 y sec. IV-B p. 9](../03_RISCV_Integracion_y_Runtimes/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf#page=9)

### Garofalo et al. · PULP-NN

- **Identidad y rigor.** Angelo Garofalo, Manuele Rusci, Francesco Conti, Davide Rossi y Luca Benini, *PULP-NN: accelerating quantized neural networks on parallel ultra-low-power RISC-V processors*. Artículo revisado por pares en *Philosophical Transactions of the Royal Society A*, cita del PDF de 2019, vol. 378, 20190155. DOI 10.1098/rsta.2019.0155. [PDF, p. 1](../03_RISCV_Integracion_y_Runtimes/PULP_NN_Garofalo_et_al.pdf#page=1)
- **Plataforma.** Microcontrolador comercial GAP8, clúster PULP y TCDM L1, con DMA L2↔L1. El punto de operación CIFAR-10 citado es 170 MHz y 1,2 V. Área del chip del experimento, recursos FPGA y $F_{\max}$ post-route **No reportado en el PDF**. [sec. 3(c), pp. 7–8 y sec. 5, fig. 11, p. 17](../03_RISCV_Integracion_y_Runtimes/PULP_NN_Garofalo_et_al.pdf#page=17)
- **Microarquitectura y aritmética.** Biblioteca C que transforma ventanas HWC con `im2col` localizado. Tiene microkernels con reutilización de registros entre píxeles y canales, ejecutados mediante instrucciones SIMD Xpulp y paralelización por núcleos. Para INT8, `sdotp4` toma cuatro pares de operandos empaquetados y acumula a INT32. Los formatos sub-byte se extraen y empaquetan para la aritmética disponible. No introduce un arreglo PE/MMIO. Constancia bit-exact con una referencia TFLM INT8/INT32 **No reportado en el PDF**. [secs. 3–4, figs. 1–3, pp. 6–12](../03_RISCV_Integracion_y_Runtimes/PULP_NN_Garofalo_et_al.pdf#page=8)
- **Integración y evaluación.** C con *builtins* para RV32IMCXpulp. CIFAR-10 completo llega a 241 cuadros/s y 0,27 mJ/cuadro a 170 MHz. El resumen también reporta hasta 63× para casos estudiados contra un núcleo secuencial RV32IMC de base. En la comparación de sistema, GAP8 y STM32 con CMSIS-NN tienen configuraciones de procesador, memorias y frecuencias distintas. Separación de transacciones MMIO del acelerador y SAIF **No reportado en el PDF**. [Resumen p. 1 y sec. 5, fig. 11, p. 17](../03_RISCV_Integracion_y_Runtimes/PULP_NN_Garofalo_et_al.pdf#page=17)
- **Reproducibilidad y veredicto.** Biblioteca pública y plataforma PULP como soporte de simulación. Usar para diseñar una línea base SW bien afinada, distinguir el coste `im2col` del cómputo y comparar empaquetado y localidad. Las aceleraciones dependientes de Xpulp se miden en su propia configuración. [sec. 5, p. 12 y biblioteca citada](https://github.com/pulp-platform/pulp-nn)

### Prakash et al. · CFU Playground

- **Identidad y rigor.** Shvetank Prakash, Tim Callahan, Joseph Bushagour, Colby Banbury, Alan V. Green, Pete Warden, Tim Ansell y Vijay Janapa Reddi. *CFU Playground: Full-Stack Open-Source Framework for Tiny Machine Learning (TinyML) Acceleration on FPGAs*. Copia arXiv:2201.01863v3 de 2023, vinculada al trabajo ISPASS. Constancia del proceso de revisión en la copia **No reportado en el PDF**. [PDF, p. 1](../03_RISCV_Integracion_y_Runtimes/CFU_Playground_marco_TinyML_FPGA.pdf#page=1)
- **Plataforma.** Para MobileNetV2, Arty A7-35T con XC7A35T. Para KWS, Fomu iCE40UP5K. La tabla II muestra recursos y frecuencia de plataformas soportadas y las figuras 5–6 grafican uso por variante. Conteo numérico desglosado de todos los recursos del bitstream final, $F_{\max}$ y potencia/energía de ambos demostradores **No reportado en el PDF**. [sec. IV, tabla II p. 4 y sec. V, figs. 5–6, pp. 7–9](../03_RISCV_Integracion_y_Runtimes/CFU_Playground_marco_TinyML_FPGA.pdf#page=7)
- **Microarquitectura y aritmética.** Varios bloques CFU, sin un arreglo PE único para el framework. En MNV2 se optimiza la convolución `1×1` con SIMD MAC, *pipeline*, posprocesado y almacenamiento local. En Fomu se integra el cálculo aritmético de KWS INT8. Estrategia universal WS/OS/RS, `im2col`, teselado de la CFU y prueba bit a bit equivalente a XLR8ML **No reportado en el PDF**. [sec. V-B, pp. 7–9](../03_RISCV_Integracion_y_Runtimes/CFU_Playground_marco_TinyML_FPGA.pdf#page=8)
- **Integración y evaluación.** VexRiscv y LiteX, TFLM con substitución de kernels y funciones C que generan instrucciones de CFU. En Arty, mejora de 55× en `CONV_2D` `1×1` y 3× para MNV2 completo. En Fomu, 75× para KWS con cambios de memoria, SW, CPU y CFU, de los cuales 3× se atribuyen directamente a la CFU. Desglose DMA/MMIO y potencia SAIF **No reportado en el PDF**. [secs. IV–V, pp. 4–9](../03_RISCV_Integracion_y_Runtimes/CFU_Playground_marco_TinyML_FPGA.pdf#page=9)
- **Reproducibilidad y veredicto.** Framework público, ejemplos de RTL y flujo de medición para operaciones y redes completas. Adoptar el ciclo de perfilado y la separación entre optimización de software y de hardware. La instrucción acoplada sirve de control experimental para estimar el coste de una invocación periférica en el futuro. [secs. III–V, pp. 4–9 y repositorio indicado](https://github.com/google/CFU-Playground)

### Sabih et al. 2024 · Sparsity con CFU

- **Identidad y rigor.** Muhammad Sabih, Abrarul Karim, Jakob Wittmann, Frank Hannig y Jürgen Teich. *Hardware/Software Co-Design of RISC-V Extensions for Accelerating Sparse DNNs on FPGAs*. Actas de IEEE ICFPT 2024, DOI 10.1109/ICFPT64416.2024.11113397. Detalle de revisión **No reportado en el PDF**. [PDF, p. 1](../03_RISCV_Integracion_y_Runtimes/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf#page=1)
- **Plataforma.** Arty A7-35T XC7A35T a 100 MHz. El SoC híbrido CSA con CFU registra 2.567 LUT, 1.591 FF, 9 BRAM y 6 DSP frente a 2.459 LUT, 1.470 FF, 9 BRAM y 4 DSP sin CFU. Geometría BRAM, $F_{\max}$, potencia y energía **No reportado en el PDF**. [sec. IV-I, tabla III, p. 8](../03_RISCV_Integracion_y_Runtimes/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf#page=8)
- **Microarquitectura y aritmética.** CFU con bloque SIMD de producto punto que salta bloques semiestructurados a partir de bits codificados en los pesos, y MAC secuencial de latencia variable para los no ceros sin estructura. La variante híbrida reúne ambos. Para el modo semiestructurado, el bit de metadatos deja pesos efectivamente de siete bits en el experimento de exactitud. Geometría de teselas, esquema explícito WS/OS/RS y contrato de recuantización bit a bit **No reportado en el PDF**. [secs. III–IV, figs. 4–7 y tabla II, pp. 4–7](../03_RISCV_Integracion_y_Runtimes/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf#page=7)
- **Integración y evaluación.** SoC LiteX/CFU Playground. Instrucciones personalizadas y software consciente de la codificación. Evalúa MobileNetV2, ResNet-56, DSCNN y detección de personas. La figura 10 informa hasta 5,1× en MobileNetV2-VWW para el perfil estudiado de sparsity semiestructurada y no estructurada. La referencia no omite operaciones en ceros. DMA/MMIO, desglose cómputo/comunicación y SAIF **No reportado en el PDF**. [sec. III-A, pp. 3–4 y sec. IV, fig. 10, p. 7](../03_RISCV_Integracion_y_Runtimes/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf#page=7)
- **Reproducibilidad y veredicto.** URL de RTL específico **No reportado en el PDF**. La máscara o la estructura de bloques guían una variante futura de XLR8ML. El resultado depende de distribución de ceros y de una codificación que cambia el contrato numérico de los pesos. [sec. IV-D–I, pp. 6–8](../03_RISCV_Integracion_y_Runtimes/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf#page=7)

### Parameshwara y Mokashi 2025 · Extensiones FPGA para inferencia

- **Identidad y rigor.** Arya Parameshwara y Santosh Hanamappa Mokashi. *FPGA-Accelerated RISC-V ISA Extensions for Efficient Neural Network Inference on Edge Devices*. arXiv:2511.06955v1, preprint. Constancia de revisión por pares **No reportado en el PDF**. [PDF, p. 1](../03_RISCV_Integracion_y_Runtimes/Extensiones_RISC-V_FPGA_inferencia_edge_2025.pdf#page=1)
- **Plataforma.** PYNQ-Z2 Zynq-7020, cierre a 50 MHz. La tabla V da solo para el núcleo 229 LUT, 253 FF, 16 BRAM y 0 DSP. La tabla VI da para el *overlay* 9.370 LUT, 96 DSP y 56 BRAM, sin FF de *overlay*. El párrafo siguiente ofrece otra descripción como porcentajes del bitstream integrado. Geometría BRAM explícita en tablas V–VI y $F_{\max}$ físico **No reportado en el PDF**. [sec. IV, tablas V–VI, p. 4](../03_RISCV_Integracion_y_Runtimes/Extensiones_RISC-V_FPGA_inferencia_edge_2025.pdf#page=4)
- **Microarquitectura y aritmética.** Arreglo sistólico para convolución y GEMM, unidades activación, DMA con búferes y jerarquía BRAM/DDR3. Punto fijo de 16 bits, con formatos Q8.8 y Q12.4 discutidos para activaciones y pesos. Contrato TFLM INT8/INT32 reproducido bit a bit, esquema WS/OS/RS y `im2col` **No reportado en el PDF**. [sec. III pp. 2–3, sec. VIII p. 7](../03_RISCV_Integracion_y_Runtimes/Extensiones_RISC-V_FPGA_inferencia_edge_2025.pdf#page=3)
- **Integración y evaluación.** El núcleo usa extensiones ISA `FPGA.VCONV`, `FPGA.GEMM`, `FPGA.RELU` y `FPGA.CUSTOM`. Comparación con software ARM Cortex-A9, con 2,14× de mejora promedio y 49,15 % de reducción promedio de energía en la tabla VII para cuatro modelos. Métodos declaran sensado INA226 e integración temporal, y la tabla IX distingue contribuciones de cómputo y DMA/control. Comparación SW puro con el mismo núcleo RISC-V y SAIF **No reportado en el PDF**. [sec. IV, tablas VII–VIII, p. 4, tabla IX, pp. 5–6 y método p. 3](../03_RISCV_Integracion_y_Runtimes/Extensiones_RISC-V_FPGA_inferencia_edge_2025.pdf#page=4)
- **Reproducibilidad y veredicto.** Artefactos y repositorio declarados. Sirve para discutir presupuesto del *overlay* y límites de ancho de banda. Las cifras comparan hosts distintos y no aíslan necesariamente el efecto del acelerador sobre el mismo núcleo. [Reproducibilidad, p. 8 y repositorio indicado](https://github.com/aryapkar/fpga-riscv-nn-extensions)

### Lu et al. 2025 · Precisión mixta con PCMA

- **Identidad y rigor.** Tianshuo Lu, Jiangyang Ding, Huachen Zhang, Bowen Jiang, Wei Xu y Zhilei Chai. *Efficient Flexible Edge Inference for Mixed-Precision Quantized DNN using Customized RISC-V Core*. Artículo de ACM *Transactions on Architecture and Code Optimization*, revista revisada por pares, DOI 10.1145/3768630. [PDF, pp. 1–2](../03_RISCV_Integracion_y_Runtimes/Inference_precision_mixta_RISC-V_2025.pdf#page=1)
- **Plataforma.** FPGA identificada como «ZCU3EG» en sec. 5.1. A 100 MHz, el diseño usa 5.338 LUT, 2.313 FF y 5 DSP, con 0,354 W de síntesis Vivado según tabla 1. En CMOS 55 nm a 300 MHz, la tabla 1 da 0,0665 mm² de celdas del núcleo, 2,97 mm² de área total y 2,74 mW estimados por síntesis. Modelo exacto de FPGA, BRAM, $F_{\max}$ físico y SAIF **No reportado en el PDF**. [sec. 5.1, p. 17 y sec. 5.4, tabla 1, pp. 19–20](../03_RISCV_Integracion_y_Runtimes/Inference_precision_mixta_RISC-V_2025.pdf#page=20)
- **Microarquitectura y aritmética.** El procesador integra PCMA, carriles SIMD configurables y empaquetado adaptativo para obtener reuso según CONV, depthwise, pointwise o GEMM. Tiling, `im2col` y *packing* suceden en SW previa a la instrucción SIMD. Tabla 1 destaca operación de 2 a 8 bits y fig. 15 reporta un modo ancho para capas con 9–16 bits. Contrato de saturación y recuantización bit-exact con TFLM **No reportado en el PDF**. [secs. 3–5, fig. 15, p. 19 y tabla 1 p. 20](../03_RISCV_Integracion_y_Runtimes/Inference_precision_mixta_RISC-V_2025.pdf#page=19)
- **Integración y evaluación.** Extiende CV32E40P y modifica la etapa de ejecución. El flujo genera C con ensamblador en línea para GCC o Clang. Reporta 1,23×–1,58× para operaciones de 2–8 bits en el resumen, con evaluación por kernel/modelo y CV32E40P de referencia. Los 1.204 GOPS/W son de la estimación ASIC de la tabla de comparación, con su propio escenario de 8 bits. DMA y latencia de un periférico desacoplado **No reportado en el PDF**. [Resumen, p. 1, sec. 5.1 p. 17 y sec. 5.5, tabla 2, p. 22](../03_RISCV_Integracion_y_Runtimes/Inference_precision_mixta_RISC-V_2025.pdf#page=22)
- **Reproducibilidad y veredicto.** URL de RTL completo del núcleo personalizado **No reportado en el PDF**. Comparar el empaquetado y coste de preprocesado de las capas sin asumir que la extensión de ejecución se puede transportar al diseño periférico. [secs. 3–5, pp. 6–22](../03_RISCV_Integracion_y_Runtimes/Inference_precision_mixta_RISC-V_2025.pdf#page=17)

### Louis et al. 2019 · TensorFlow Lite sobre RISC-V

- **Identidad y rigor.** Marcia Sahaya Louis, Zahra Azad, Leila Delshadtehrani, Suyog Gupta, Pete Warden, Vijay Janapa Reddi y Ajay Joshi. *Towards Deep Learning using TensorFlow Lite on RISC-V*. Taller CARRV 2019. Detalle del proceso de revisión **No reportado en el PDF**. [PDF, p. 1](../03_RISCV_Integracion_y_Runtimes/TensorFlow_Lite_en_RISC-V_extensiones_DNN_2019.pdf#page=1)
- **Plataforma e integración.** Rocket de cinco etapas en Zedboard para RISC-V de referencia y ARM HPI en gem5. Spike ejecuta la versión vectorial optimizada, dado que las instrucciones aún no estaban implementadas en ese Rocket. TensorFlow Lite requiere adaptación de kernels y de la cadena de ensamblado y compilación cruzada. Recursos, $F_{\max}$, potencia y energía **No reportado en el PDF**. [secs. 2–3, pp. 2–5](../03_RISCV_Integracion_y_Runtimes/TensorFlow_Lite_en_RISC-V_extensiones_DNN_2019.pdf#page=4)
- **Microarquitectura y aritmética.** Implementa un subconjunto de instrucciones vectoriales para producto punto, convolución y otras operaciones. Los modelos evaluados son FP32, con vector de 128 o 256 bits en Spike. Array/PE, acople MMIO, tiling de acelerador, `im2col` dedicado y recuantización INT8 **No reportado en el PDF**. [secs. 2.2–2.3, tabla 1 p. 3 y sec. 3 p. 4](../03_RISCV_Integracion_y_Runtimes/TensorFlow_Lite_en_RISC-V_extensiones_DNN_2019.pdf#page=3)
- **Evaluación y veredicto.** Instrumenta la región `Interpreter::Invoke()`. Rocket mide CSR de ciclos e instrucciones y Spike estima instrucciones retiradas de las variantes vectoriales. Reporta reducción media de 8× en instrucciones frente a RISC-V referencia, una métrica distinta de una reducción física de ciclos o latencia. RTL de las instrucciones vectoriales implementado y separación cómputo/transferencia **No reportado en el PDF**. Adoptar la definición explícita de región de interés y de la métrica, y conservar el mismo hardware para evaluaciones SW/HW de XLR8ML. [secs. 3–4, fig. 3, pp. 4–5](../03_RISCV_Integracion_y_Runtimes/TensorFlow_Lite_en_RISC-V_extensiones_DNN_2019.pdf#page=5)

### Wang 2026 · RINE

- **Identidad y rigor.** Chenji Wang. *Design of a neural network inference engine based on RISC-V architecture*. Artículo revisado por pares de *Cyber-Physical Systems*, edición de 2026 con publicación en línea en 2025. DOI 10.1080/23335777.2025.2584291. [PDF, pp. 1–2](../03_RISCV_Integracion_y_Runtimes/Wang_RINE_RISCV_2026.pdf#page=1)
- **Plataforma.** SiFive U74 emulado en QEMU a 1,0 GHz y 512 MB según sec. 4.1. Implementación FPGA/ASIC, nodo, número de recursos y $F_{\max}$ físico **No reportado en el PDF**. [sec. 4.1, p. 9](../03_RISCV_Integracion_y_Runtimes/Wang_RINE_RISCV_2026.pdf#page=9)
- **Microarquitectura y aritmética.** MAC vectorial por instrucción R personalizada, ReLU dedicada, particiones de bloques con doble búfer y fusiones por análisis de grafo. Topología de PE, clasificación WS/OS/RS, `im2col`, precisión de acumulación y recuantización/saturación para INT8 **No reportado en el PDF**. [sec. 3, fig. 1 y algoritmo 1, pp. 5–8](../03_RISCV_Integracion_y_Runtimes/Wang_RINE_RISCV_2026.pdf#page=7)
- **Integración y evaluación.** TFLM y OpenCV en el escenario emulado con cambios de ISA y optimización de compilador/grafo. Ablaciones prueban las contribuciones estimadas para MNIST y otros conjuntos. Por ejemplo, tabla 5 reporta 10,4 ms y 25,3 GOPS/W para RINE completo en MNIST. Medición física y calibración de potencia para esa cifra, relación con `mcycle`, recursos y tiempos separados de bus **No reportado en el PDF**. [secs. 4.1–4.3, tablas 2 y 5, pp. 9–13](../03_RISCV_Integracion_y_Runtimes/Wang_RINE_RISCV_2026.pdf#page=13)
- **Reproducibilidad y veredicto.** Repositorio RTL **No reportado en el PDF**. La idea de ablación es útil para separar efecto de fusión, teselado y planificación. La emulación no proporciona un comparador físico para Artix-7. [sec. 4, pp. 8–13](../03_RISCV_Integracion_y_Runtimes/Wang_RINE_RISCV_2026.pdf#page=13)

### Kalapothas et al. 2023 · Encuesta del ecosistema

- **Identidad y rigor.** Stavros Kalapothas, Manolis Galetakis, Georgios Flamis, Fotis Plessas y Paris Kitsos. *A Survey on RISC-V-Based Machine Learning Ecosystem*. Artículo de revista revisado por pares en *Information*, DOI 10.3390/info14020064. [PDF, p. 1](../03_RISCV_Integracion_y_Runtimes/Kalapothas_et_al_2023_Survey_RISCV_ML_Ecosystem.pdf#page=1)
- **Alcance técnico.** Describe núcleos abiertos como NEORV32, VexRiscv y PicoRV32, recursos publicados de diferentes implementaciones de FPGA, extensiones, y marcos como TVM y CFU Playground. Los números de sus tablas corresponden a configuraciones y fuentes distintas. Una microarquitectura, FPGA, PE, dataflow, motor de `im2col`, método de recuantización y interfaz HW/SW evaluados en un experimento propio **No reportado en el PDF**. [secs. 2–4, tablas 1–4, pp. 4–12](../03_RISCV_Integracion_y_Runtimes/Kalapothas_et_al_2023_Survey_RISCV_ML_Ecosystem.pdf#page=6)
- **Evaluación y veredicto.** Línea base unificada, descomposición cómputo/transferencia, medición de potencia y repositorio de RTL propio de la encuesta **No reportado en el PDF**. Es una ruta hacia documentación de núcleos y marcos. Para decidir XLR8ML, medir sistema y bitstream con versiones fijas y deducir ocupación del informe de Vivado de la propia Nexys. [secs. 3–6, pp. 5–17](../03_RISCV_Integracion_y_Runtimes/Kalapothas_et_al_2023_Survey_RISCV_ML_Ecosystem.pdf#page=11)

### Colombo et al. 2026 · PULP Cluster, Snitch Cluster y Spatz

- **Identidad y rigor.** Luca Colombo, Luigi Ghionda, Amirhossein Kiamarzi, Yvan Tortorella, Riccardo Giunti, Niccolò Giuliani, Samuele Colmi, Angelo Garofalo, Giuseppe Tagliavini y Davide Rossi. *Matching Architecture to Workload: Comparing RISC-V Parallel Accelerators for Energy-Efficient Embedded Computing*. Preprint `arXiv:2611.25947v1` (19 nov 2026, enviado a *Elsevier*). SHA-256 `2e41ec23366a52ff9f2ef02fad50c0c6b153ea306fc520e4d6a7559dffee17b1`. [PDF, p. 1](../03_RISCV_Integracion_y_Runtimes/Colombo_et_al_2026_Matching_Architecture_to_Workload_arXiv_2611.25947v1.pdf#page=1)
- **Plataforma.** Implementación física ASIC en GlobalFoundries GF12 (`Design Compiler NXT v2025.06` síntesis topográfica SSPG 0,72 V −40 °C, `Cadence Innovus v23.33` P&R a 500 MHz, `QuestaSim v2025.3`, `PrimeTime 2025.06` TT 0,80 V 25 °C). Todos integran `128 KiB` TCDM L1 en 16 bancos (32 cortes SRAM de 8 KiB) y DMA dedicado: `PULP Cluster` (8 núcleos RI5CY + FPnew + red logarítmica, `810 MHz`, `0,396 mm²`), `Snitch Cluster` (8+1 núcleos RV32IMAF + 3 SSR + FREP, `827 MHz`, `0,456 mm²`), y `Spatz Cluster` (1 Snitch + VPU RVV 1.0 con 8 FPUs + VRF compartida + XIF, `846 MHz`, `0,299 mm²`). Implementación en FPGA Artix-7 **No reportado en el PDF**. [secs. 3, 6.1–6.2, tablas 1 y 4, figs. 1 y 3, pp. 3–5, 10–12](../03_RISCV_Integracion_y_Runtimes/Colombo_et_al_2026_Matching_Architecture_to_Workload_arXiv_2611.25947v1.pdf#page=10)
- **Microarquitectura y aritmética.** Contrasta tres paradigmas sobre 22 kernels FP32 (LA, DSP, ML, LLM): SIMD/SPMD multinúcleo (`PULP`), *streaming* con registros SSR y bucle FREP que elimina `load/store` explícitos del lazo interno (`Snitch`), y vectorial (`Spatz`, ventana deslizante VLSU+VSLDU+VFMAcc). En Conv3x3 (`32×32`, filtro `3×3`, paso 1), obtiene `6.302` ciclos (`16,07 %` FPU) en PULP, `2.284` (`44,33 %`) en Snitch y `2.189` (`46,25 %`) en Spatz. En `Matmul` consume `64 mW` (PULP), `77 mW` (Snitch) y `42 mW` (Spatz), y `17 / 17 / 8,36 mW` en reposo. Contrato INT8/INT32 TinyML, recuantización y generación `im2col` en FPGA **No reportado en el PDF**. [secs. 4–5, 6.3, tablas 2–3, figs. 2, 4 y 5, pp. 5–9, 12–13](../03_RISCV_Integracion_y_Runtimes/Colombo_et_al_2026_Matching_Architecture_to_Workload_arXiv_2611.25947v1.pdf#page=7)
- **Integración y evaluación.** Cuantifica esfuerzo de programación (tabla 3): PULP `1.837` líneas (`0,71 %` ASM, `48` primitivas sinc.), Snitch `1.366` líneas (`14,28 %` ASM, `58` primitivas) y Spatz `2.892` líneas (`37,28 %` ASM, `27` primitivas). En promedio (fig. 6), Spatz logra `2,07×`/`1,35×` rendimiento, `2,99×`/`2,54×` eficiencia energética y `2,75×`/`2,06×` eficiencia de área frente a PULP y Snitch en carga regular densa, pero su utilización FPU cae hasta `2,08 %` en control irregular; Snitch domina cargas *memory-intensive* con acceso lineal (`GEMV`, `Encoder`, `Residual`, `Attention`, `Layernorm`) y PULP domina flujo irregular/ramificado (`Cholesky`, `SVD`, `Random Forest`). Medición en bus AXI4 de SoC FPGA pequeño **No reportado en el PDF**. [secs. 5.5, 7–8, tabla 3, figs. 5–6, pp. 10, 13–15](../03_RISCV_Integracion_y_Runtimes/Colombo_et_al_2026_Matching_Architecture_to_Workload_arXiv_2611.25947v1.pdf#page=13)
- **Reproducibilidad y veredicto.** Basado en clústeres RISC-V abiertos (`PULP`, `Snitch`, `Spatz`), con scripts privados GF12 **No reportado en el PDF**. Aporta la justificación arquitectónica clave para XLR8ML: demuestra que un solo paradigma no domina todas las fases (regulares vs. control/reducción), motiva el uso de ventana deslizante y desacoplamiento tipo *streaming*/DMA cuando los datos son regulares, y explica por qué en FPGA de bajos recursos (`Nexys A7-100T`) conviene evitar redes logarítmicas o multi-banco costosas a favor de BRAM dual-port compartida y descarga escalar ligera (`+Vec` para `NoConv` de `ECG-AFib`). [secs. 6.2–6.3, 8–9, pp. 10–15](../03_RISCV_Integracion_y_Runtimes/Colombo_et_al_2026_Matching_Architecture_to_Workload_arXiv_2611.25947v1.pdf#page=14)

## Optimizaciones y modelos

Las páginas se cuentan desde la primera hoja de cada PDF local. Cada cifra conserva la unidad y el alcance de su fuente. Las recomendaciones para XLR8ML se identifican en el veredicto de cada ficha. La ficha de RAMAN se encuentra en el [grupo de referencias ASIC y FPGA](02_Fichas_tecnicas.md#asic-y-fpga-de-referencia).

### Shanker y Teo, Integer Intelligence (2026)

**Identidad.** Manjusha Shanker y Tee Hui Teo. *Integer Intelligence: A Reproducible Path from Training to FPGA*. *Electronics*, artículo de revista arbitrada. P. 1. [PDF local](../04_Optimizaciones_TinyML_y_Modelos/Shanker_Teo_2026_Integer_Intelligence.pdf) · [DOI 10.3390/electronics15051117](https://doi.org/10.3390/electronics15051117)

**Plataforma y recursos.** Cmod A7, Artix-7 XC7A35T. MMCM desde reloj de 12 MHz hacia reloj de sistema cercano a 100 MHz (sec. 3.4.1, p. 16). La Figura 14, p. 17, muestra barras de LUT, FF, BRAM y DSP sin etiquetas exactas. Conteos exactos, unidad BRAM y Fmax exacta figuran como **No reportado en el PDF**. Los 100 MHz son la frecuencia de trabajo descrita.

**Microarquitectura.** LeNet usa un esquema de streaming *row-stationary* con búferes de línea en BRAM y ventana deslizante para convolución. El plan de ciclos usa acumulación OS: conserva las sumas parciales en registros locales de la fila de salida y desplaza la ventana, sin materializar una matriz im2col externa. Los bloques de pesos se cargan mediante doble búfer y se solapan con el cálculo; las capas densas usan un mapeo GEMM (sec. 3.4.1, Figura 12, p. 16; sec. 3.9.3, p. 23; Tabla 6, p. 24). La descripción del PE *evaluate then act* separa detección de contribuciones válidas del MAC y permite bypass (sec. 3.6, p. 19). La discusión compara la solución de búferes de línea con una tesela sistólica (sec. 3.10, pp. 24–26). Tamaño exacto del bloque de pesos y forma de la tesela en el flujo publicado figuran como **No reportado en el PDF**.

**Aritmética y verificación.** PTQ con escalas simétricas por tensor, punto cero igual a cero, pesos y activaciones INT8, acumulador INT32 y bias en el dominio correspondiente. Recuantización con desplazamiento, redondeo al par más cercano y saturación. El trabajo usa trazas internas, aserciones de overflow INT32 y seguimiento de saturación (secs. 2.4.3, 3.3.3–3.4, pp. 11, 14–16). El protocolo sec. 2.4.3 admite ±1 LSB. Para XOR, compara enteros y usa el logit previo a la sigmoide como referencia cuando la sigmoide de RTL se aproxima (sec. 3.7.1, p. 19, Tablas 2–3, pp. 20–21). LeNet compara logits y selecciona tensores intermedios con tasa de coincidencia cercana a uno (sec. 3.9.2, p. 23).

**Integración y reproducibilidad.** Python genera referencia INT8 y vectores, Verilog y testbenches ejecutan la ruta fija, y se exportan parámetros, restricciones y trazas (secs. 2.3–2.4, pp. 8–12; sec. 3.4.2, p. 17). La conclusión menciona un repositorio de scripts, restricciones y pruebas, p. 27. URL explícita del RTL, host RISC-V, bus de invocación, runtime TFLM y cambios a compilador o pipeline figuran como **No reportado en el PDF**.

**Evaluación.** XOR documenta la traza aritmética y la demostración en placa. MNIST compara LeNet-5 FP32 y PTQ simétrica, con exactitud de 98,11% y 98,13%, respectivamente (Tabla 4, p. 22). Para LeNet, la Tabla 6, p. 24, reporta un total de 568.894 ciclos, 0,005689 s y 175,78 inferencias/s. sec. 3.9.3 mezcla modelado del plan OS y descripción de ciclos medidos. La Tabla 7 de la misma página indica alrededor de 6.400 inferencias/s para el trabajo. La diferencia requiere aclaración para comparar throughput. Baseline SW sobre RISC-V, ciclos de DMA/control, potencia, energía y protocolo SAIF figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** Reutilizar el método para exportar escala y bias, reproducir el modelo entero y comprobar cada frontera del datapath. La validación del proyecto requiere igualdad exacta con el software del core y los mismos operadores TFLM, incluidos puntos cero distintos de cero, rounding y saturación. El trabajo ordena la verificación, pero la tolerancia de sus ensayos y los logits seleccionados tienen un alcance más limitado.

### Cao et al., HMSA (2025)

**Identidad.** Yongxiang Cao, Hongxu Jiang, Huiyong Li, Yu Tang, Dongcheng Shi y Guocheng Zhao. *HMSA: High-Performance Heterogeneous Mixed-Precision CNN Systolic Array Accelerator on FPGA*. *ACM Transactions on Embedded Computing Systems*, revista arbitrada. P. 1. [PDF local](../04_Optimizaciones_TinyML_y_Modelos/HMSA_precision_mixta_FPGA_2025.pdf) · [DOI 10.1145/3759458](https://doi.org/10.1145/3759458)

**Plataforma y recursos.** Xilinx VC709 con Virtex-7 XC7VX690T, RTL Verilog en Vivado (sec. 5.1, p. 18). Tabla 4, p. 24, reporta 200 MHz de operación, 363 k LUT, 340 k FF, 3.328 DSP y 1.280 BRAM en las filas propias para VGG16 y ResNet50. Tipo exacto de BRAM en el conteo y Fmax independiente figuran como **No reportado en el PDF**.

**Microarquitectura.** La cuadrícula sistólica OS contiene D-MAC para operaciones empaquetadas en DSP y L-MAC en lógica. El modelo de coste selecciona tanto el empaquetado como la asignación de recursos. Conserva psums cerca del PE y reduce fan-out de búfer mediante el flujo sistólico. El controlador ajusta las teselas y programa DMA desde DDR a búferes separados de entradas, pesos y resultados en modo ping-pong. También dispone de etapas de cuantización, pooling, activación, suma residual y movimiento. El flujo mapea los operadores a multiplicación matricial. Materialización global de im2col figuran como **No reportado en el PDF**. secs. 3.1–3.2, pp. 7–13; sec. 4.1, Figura 9, pp. 14–15.

**Aritmética.** DSP48E1 con entradas efectivas de 25 y 18 bits y salida P de 48 bits (sec. 3.1, p. 7). El paralelismo de los productos depende del par de anchos, los bits de separación y la corrección necesaria al extraer resultados. La Tabla 1, p. 20, caracteriza rutas DSP para combinaciones de precisión. Se documentan escalas de cuantización en el formato de instrucciones (sec. 4.1, p. 15). Ancho exacto de cada acumulador extremo a extremo y regla de redondeo y saturación TFLM figuran como **No reportado en el PDF**.

**Integración y reproducibilidad.** Su compilador de redes descompone el grafo y emite instrucciones del acelerador para operaciones y carga de datos. El DMA administra DDR y búferes locales (secs. 4.1–4.2, pp. 14–17). Rutina bare-metal sobre NEORV32/PULPissimo, cambios en un pipeline RISC-V, y enlace al RTL abierto figuran como **No reportado en el PDF**.

**Evaluación.** Redes VGG16 y ResNet50 con búsqueda de anchos basada en HAQ y comparaciones de aceleradores previos, Tabla 4 y sec. 5.5, p. 24. VGG16, 4,62 TOP/s y 6,65 ms. ResNet50, 2,88 TOP/s y 1,26 ms. Las cifras de TOP/s de pico y las obtenidas al ejecutar modelos responden a experimentos distintos (sec. 5, pp. 18–24). Baseline SW en el mismo core, separación de ciclos de transporte/control y potencia o energía del diseño bajo un protocolo comparable a SAIF figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** Adoptar la búsqueda conjunta de anchos y empaquetado DSP después de establecer la línea base INT8. Antes de extrapolar el paralelismo del multiplicador hay que verificar recuperación de signo, aislamiento de campos, acumulación sin acarreo entre productos y coste en LUT, FF y ciclos.

### Xu et al., CMSA (2021)

**Identidad.** Rui Xu, Sheng Ma, Yaohua Wang, Xinhai Chen y Yang Guo. *Configurable Multi-directional Systolic Array Architecture for Convolutional Neural Networks*. *ACM Transactions on Architecture and Code Optimization*, revista arbitrada. P. 1. [PDF local](../04_Optimizaciones_TinyML_y_Modelos/CMSA_array_sistolico_multidireccional_CNN.pdf) · [DOI 10.1145/3460776](https://doi.org/10.1145/3460776)

**Plataforma y recursos.** Simulación ciclo a ciclo con SCALE-Sim y síntesis del RTL en biblioteca comercial de 65 nm con Synopsys Design Compiler (sec. 5.1, p. 18). En la comparación de throughput se fija 500 MHz para ambos arrays (sec. 5.2, p. 19). La comparación de área da un aumento promedio del 3,4% (sec. 5.2, p. 19). Fmax medida, ocupación FPGA, área absoluta tabulada y potencia en placa figuran como **No reportado en el PDF**.

**Microarquitectura.** Array 2D configurable. La convolución regular usa OS. Para mapas espaciales pequeños se divide el array en mitades y se alimentan pesos desde arriba y desde abajo. Para *depthwise* se pliega el flujo WS unidimensional sobre las filas y se usan registros extra para preparar los pesos. Un buffer global configurable agrupa bancos SRAM y arbitra los caminos de lectura/escritura. El paper usa representación GEMM para explicar y dividir capas. Una unidad física de im2col en línea figuran como **No reportado en el PDF**. secs. 2.3 y 4, pp. 6–7, 12–17, Figuras 5, 9–15.

**Aritmética e integración.** El PE maneja registros, rutas de propagación de activaciones/pesos/psums y un cálculo MAC. El control decide direcciones y modos de datos (secs. 4.3–4.4, pp. 15–17). Formato numérico de pesos, activaciones y acumuladores, modo de recuantización, core host, bus, runtime, cambios de compilador/pipeline y repositorio RTL abierto figuran como **No reportado en el PDF**.

**Evaluación.** ResNet-18/CIFAR-10 y MobileNet/V2, frente a array tradicional (sec. 5, pp. 17–21). En las capas finales de ResNet-18, la utilización mejora de 52% a 86% con un array de 15×15 (Figura 17, p. 19). En depthwise de MobileNet pasa de menos de 10% a alrededor de 70% y alcanza 14,8× para array de 18×18 (sec. 5.2, p. 19 y Figura 18, p. 20). sec. 5.2, p. 19, reporta mejoras totales de cómputo de 1,63× y 2× para MobileNet y MobileNetV2 frente al array tradicional. En arrays grandes se reporta hasta 20% menos energía relativa (Figura 19, pp. 20–21). Medición de potencia en placa, pérdidas de bus y benchmark SW en el mismo core figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** En una extensión depthwise, perfilar ocupación de PEs y probar partición por canales antes de ampliar el array. El coste de conmutadores y bancos en Artix-7 requiere medición propia, debido a que la evaluación publicada usa biblioteca ASIC y simulación del array.

### Fajardo et al., CNN para fibrilación auricular (2025)

**Identidad.** Carlos A. Fajardo, Andrés S. Parra y Tania Castellanos-Parada. *Lightweight Deep Learning for Atrial Fibrillation Detection: Efficient Models for Wearable Devices*. *Ingeniería e Investigación*, artículo de revista arbitrada. P. 1. [PDF local](../04_Optimizaciones_TinyML_y_Modelos/Deteccion_fibrilacion_atrial_modelos_ligeros_2025.pdf) · [DOI 10.15446/ing.investig.114530](https://doi.org/10.15446/ing.investig.114530)

**Plataforma y recursos.** Teensy 4.1 con ARM Cortex-M7, 8 MB flash y 1 MB RAM, sec. «Hardware deployment», p. 5. La Tabla 3, p. 6, presenta mediciones a 150 MHz y 600 MHz. FPGA, LUT/FF/BRAM/DSP, área ASIC y Fmax de acelerador figuran como **No reportado en el PDF**.

**Arquitectura de red y aritmética.** CNN temporal con bloques residuales, ReLU, average pooling y reducción tardía de resolución. La carga usa ECG de una derivación y produce tres salidas para ritmo normal, arritmia y ruido. Fibrilación y flutter se agrupan en arritmia (pp. 2–3, Figura 3). Se prueban destilación, poda por magnitud y cuantización afín **uint8** con escala y punto cero, sec. «Compressed models», pp. 4–5, Ec. (5). Ancho del acumulador, rounding, saturación, modelo de PE, dataflow RTL, teselas, im2col o jerarquía hardware especializada figuran como **No reportado en el PDF**.

**Integración y reproducibilidad.** Entrenamiento Python Keras/TensorFlow, despliegue MCU y detección con señales del dataset público Icentia11k. Los conjuntos de entrenamiento, validación y prueba se separan por pacientes (pp. 2–4, Tabla 1 y Figura 2). Runtime exacto del despliegue, repositorio RTL, pesos exportados, soporte RISC-V, bus y cambios a compilador o pipeline figuran como **No reportado en el PDF**.

**Evaluación.** Comparaciones de KPIs de clasificación frente a baselines sin compresión, destilación, poda y cuantización. Los KB de la Tabla 2 describen tamaño de modelo. Los KB de la Tabla 3 describen memoria pico del despliegue MCU. Los tiempos de la Tabla 3 corresponden al modelo y dispositivo reportados en esa tabla, sin un desglose por operador o DMA. Potencia, energía, runtime HW/SW bajo el mismo RISC-V y operaciones por ciclo figuran como **No reportado en el PDF**.

| Modelo | F1 y tamaño base | F1 y tamaño cuantizado | Parámetros | MFLOPs | RAM pico MCU | Latencia a 150 / 600 MHz |
|---|---|---|---:|---:|---:|---:|
| CNN1 | 0,81 · 31 KB | 0,80 · 8 KB | 4.455 | 1,84 | 115,3 KB | 227 / 58 ms |
| CNN4 | 0,90 · 98 KB | 0,89 · 24 KB | 20.289 | 6,53 | 295,7 KB | 816 / 210 ms |
| CNN5 | 0,91 · 296 KB | 0,90 · 74 KB | 73.343 | 25,45 | 529,0 KB | 2.039 / 599 ms |

El F1 y el tamaño se extraen de la Tabla 2, p. 5. Los parámetros, MFLOPs, RAM y latencia salen de la Tabla 3, p. 6. La Tabla 4, p. 7, sitúa el modelo base CNN4 en F1 0,902 con más decimales.

**Veredicto para XLR8ML.** CNN1 y CNN4 ofrecen cargas reales diferenciadas para medir qué fracción termina en el acelerador. Congelar versión de datos y pesos, reproducir los operadores en software RISC-V y documentar la conversión al contrato INT8. Los FLOPs publicados sirven para contextualizar el modelo. El recuento de MACs por capa y los ciclos end-to-end se obtienen con el modelo realmente ejecutado.


### Ng et al., precisión mixta con MAC bit-serial (2024)

**Identidad.** Wei Soon Ng, Wang Ling Goh y Yuan Gao. *High Accuracy and Low Latency Mixed Precision Neural Network Acceleration for TinyML Applications on Resource-Constrained FPGAs*. IEEE International Symposium on Circuits and Systems, congreso arbitrado. P. 1. [PDF local](../04_Optimizaciones_TinyML_y_Modelos/Precision_mixta_TinyML_FPGA_2024.pdf) · [DOI 10.1109/ISCAS58744.2024.10558440](https://doi.org/10.1109/ISCAS58744.2024.10558440)

**Plataforma.** Digilent Arty A7-35T, XC7A35T. Síntesis e implementación en Vivado 2022.1, sec. IV, p. 4. Configuración propia con 16 k LUT y 20,5 BRAM de 36 kb, Tabla III, p. 4. FF, DSP y Fmax figuran como **No reportado en el PDF**.

**Arquitectura y aritmética.** Pipeline streaming entre capas, con unidades dedicadas por capa y canal de salida bajo OS. Los MAC bit-serial desplazan y suman. Los canales de convolución agrupada tienen precisión dinámica, con alineamiento de escala cableado por canal y balance de throughput según folding y unrolling (sec. III, pp. 2–3, Figuras 1–3). Tabla I, p. 3, distingue anchos de peso, activación y psum por capa. Por ejemplo, Freq_0 usa 5/10/14 y Final_conv 10/8/24. Se omite cálculo si la activación no es positiva dentro del flujo descrito (sec. III, p. 3). Saturación exacta, convenio signed INT8, im2col y tiling de teselas externas figuran como **No reportado en el PDF**.

**Integración, evaluación y artefactos.** RTL independiente por capas y exportación de parámetros, sin un flujo de invocación RISC-V descrito. SCNN para reconocimiento de palabras de MLPerf Tiny, La Tabla III, p. 4, reporta 91,01% de exactitud, latencia media de 0,210 ms, energía de 0,0237 mJ para FPGA y 0,252 mJ para la placa, potencia media de 0,113 W y 1,20 W, respectivamente. El pie de tabla indica que el resultado no fue verificado por MLCommons y distingue medidas atribuidas a la placa. Ciclos de bus, benchmark SW sobre el mismo core, procedimiento SAIF, TFLM en host, cambios al compilador/pipeline y repositorio RTL abierto figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** Aporta un comparador en Artix-7 de bajo coste y un método de equilibrar etapas por operador. Las ventajas dependen del streaming dedicado y del hardware específico de la red. Evaluar la misma carga con delegación por bus antes de extrapolar la latencia.

### Dai et al., HWSA (2025)

**Identidad.** Xuejing Dai, Jinze Zhang, Zhongfeng Wang y Jun Lin. *HWSA: A High-Ratio Weight Sparse Accelerator for Efficient CNN Inference*. *IEEE Transactions on Circuits and Systems I: Regular Papers*, revista arbitrada. P. 1. [PDF local](../04_Optimizaciones_TinyML_y_Modelos/HWSA_sparsity_pesos_CNN_2025.pdf) · [DOI 10.1109/TCSI.2025.3541582](https://doi.org/10.1109/TCSI.2025.3541582)

**Plataforma.** Virtex UltraScale+ XCVU9P, proceso de 16 nm, reloj de 200 MHz, 1.088 DSP, 239 k de lógica y 1.009,5 BRAM (Tabla V, p. 13). La tabla usa la columna *Logic utilization* y la unidad genérica *BRAM*. Conteo identificado estrictamente como LUT, FF, unidad explícita del BRAM y Fmax independiente figuran como **No reportado en el PDF**.

**Microarquitectura.** PE con archivo de registros, multiplexores y MACs en paralelo para una tesela espacial. Un coeficiente no nulo se comparte en los MAC del PE. La selección de activaciones usa su posición codificada y los acumuladores se conservan en memoria de psums. Conmutación entre paralelismo por canales, por posiciones de tesela y un modo combinado. Jerarquía con DRAM, grupos SRAM de entrada/pesos/psums y SRAM de salida. La agrupación y ordenamiento de pesos intenta equilibrar carga desigual entre PEs (secs. III–IV, pp. 3–9; Figuras 2–7). Precisión de cada tensor, convenio de saturación y materialización im2col explícita figuran como **No reportado en el PDF**.

**Integración y evaluación.** Poda agrupada basada en ADMM y clasificación de canales fuera del chip. sec. V, pp. 10–13, separa comparaciones simuladas de ciclos por capas y prototipado FPGA. Tabla V, p. 13, presenta 350,49 GOPS para ResNet-50 con poda agrupada y 326,01 GOP/s para ResNet-152. Reporta 11,1 W en esa tabla. Método de potencia y separación de transferencias, latencia SW en el mismo core, host, runtime, cambios al compilador de CPU/pipeline y RTL abierto figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** Antes de implementar poda irregular, registrar ciclos activos por grupo, bits de índices y dispersión de la carga. HWSA orienta la comparación de esquemas de poda, con recursos y bancos muy superiores a la FPGA del proyecto.

### Heo et al., Sparse Periodic Systolic Dataflow (2022)

**Identidad.** Jung Hwan Heo, Arash Fayyazi, Amirhossein Esmaili y Massoud Pedram. *Sparse Periodic Systolic Dataflow for Lowering Latency and Power Dissipation of Convolutional Neural Network Accelerators*. ACM/IEEE ISLPED, congreso arbitrado. P. 1. [PDF local](../04_Optimizaciones_TinyML_y_Modelos/Sparse_Periodic_Systolic_Dataflow_2022.pdf) · [DOI 10.1145/3531437.3539715](https://doi.org/10.1145/3531437.3539715)

**Plataforma.** AWS EC2 F1 con Virtex UltraScale+ Xilinx VU9P, Vivado HLS 2019.1 (sec. 7.1, p. 5). 342 MHz, 115.290 LUT, 1.038 DSP48E y 512 BRAM18 con SPS, frente a 2.942 BRAM18 del acelerador denso con los mismos LUT y DSP (Tabla 2, p. 6). FF y Fmax independiente figuran como **No reportado en el PDF**.

**Microarquitectura, aritmética e integración.** Arreglo sistólico 2D con un DSP y BRAM próxima por PE. El compilador de redes compacta y permuta pesos con patrón periódico PPW. La unidad IMU relaciona índices de pesos no nulos con activaciones. Las activaciones se desplazan entre vecinos y el árbol suma psums al final. Jerarquía RF, BRAM local y bancos DRAM separados para entrada, pesos e índices (secs. 4–6, pp. 3–5 y Figuras 3–4). En el experimento de formato se usan pesos unsigned de 8 bits (sec. 7.1, p. 5). Acumulador, recuantización, im2col en hardware, núcleo host, bus de invocación, runtime RISC-V y repositorio RTL abierto figuran como **No reportado en el PDF**.

**Evaluación y veredicto.** VGG16/CIFAR-10 en la evaluación de hardware y VGG y ResNet en la comparación de formatos (sec. 7, pp. 5–6). La Figura 9, p. 6, indica 4,49× de ahorro relativo de energía frente al acelerador denso, con costos diferenciados de mover pesos, MAC, manejar índices y reordenar. Medición en placa o SAIF, energía absoluta y desglose temporal SW/control/DMA figuran como **No reportado en el PDF**. Adoptar el criterio de contar pesos e índices conjuntamente. Los bancos DRAM separados son una hipótesis que requerirá otro mapeo cuando la ruta de XLR8ML comparta ancho de banda.

### Mentzos et al., R2T-Tiny (2025)

**Identidad.** Georgios Mentzos, Valentin Alexander Frey, Konstantinos Balaskas, Georgios Zervakis y Jörg Henkel. *R2T-Tiny: Runtime-Reconfigurable Throughput-Optimized TinyML for Hybrid Inference Acceleration on FPGA SoCs*. IEEE/ACM ICCAD, congreso arbitrado. P. 1. [PDF local](../04_Optimizaciones_TinyML_y_Modelos/R2T_TinyML_aceleracion_reconfigurable_FPGA_SoC.pdf) · [DOI 10.1109/ICCAD66269.2025.11240939](https://doi.org/10.1109/ICCAD66269.2025.11240939)

**Plataforma.** PYNQ-Z2 con región de lógica reconfigurable, Vivado 2019.2. La instancia de ZyCap para reconfiguración ocupa 806 FF y 620 LUT, y reporta 382 MB/s de reconfiguración (sec. IV-A, p. 7). Ocupación total tabulada de cada diseño final, Fmax, área y potencia figuran como **No reportado en el PDF**.

**Microarquitectura e integración.** Divide las capas en particiones y selecciona entre acelerador genérico sistólico basado en DNNDK y bloques streaming completamente paralelos de hls4ml. La lógica se reutiliza temporalmente para cargar bitstreams parciales. PetaLinux en el host controla DMA, ICAP e interrupciones. Las activaciones entre particiones y los bitstreams se guardan en memoria externa. El control alterna búferes y amortiza reconfiguración mediante batching (sec. III, pp. 3–6, Figuras 2–4). PE interno de cada configuración, im2col concreto, ISA RISC-V y cambios al pipeline figuran como **No reportado en el PDF**.

**Aritmética y evaluación.** Referencia QAT de 8 bits, cuantización mixta por capa y poda fina selectiva para reducir área y habilitar más particiones (Tabla II, p. 7 y Figura 6, p. 8). Tabla III y sec. IV-B, p. 8, cuantifican 1,6× de throughput medio frente a DNNDK con batch 1.024, pérdida media de exactitud de 0,85% y hasta 7 ms de sobrecosto de reconfiguración para lotes pequeños. Los modelos son MobileNetV1, ResNet y DS-CNN. Anchos de acumuladores, recuantización bit a bit, energía, SAIF y enlace de repositorio del diseño completo figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** Usar el análisis de sensibilidad por capa para separar ahorro de bits y ahorro real de ciclos. El escenario de throughput por lotes no representa inferencia aislada. La reconfiguración agrega un costo que debe contabilizarse si se abre esa línea.

### Thejaswini et al., FHA y AFHA (2025)

**Identidad.** Thejaswini P., Gautham Suresh, V. Chiraag y Sukumar Nandi. *Approximate CNN Hardware Accelerators for Resource Constrained Devices*. *IEEE Access*, artículo arbitrado. P. 1. [PDF local](../04_Optimizaciones_TinyML_y_Modelos/CNN_aproximadas_ASIC_2025.pdf) · [DOI 10.1109/ACCESS.2025.3529668](https://doi.org/10.1109/ACCESS.2025.3529668)

**Plataforma y evaluación.** Síntesis RTL Verilog con Cadence Genus y biblioteca TSMC de 90 nm (sec. IV, p. 8). Para AFHA entera de 8 bits, Tabla 3, p. 9, reporta 634.716,93 µm², 15,17 mW y 9,14 ms. sec. IV, p. 9, reporta 64,74% de exactitud en esa configuración. Los resultados provienen de un AlexNet compacto y su referencia software FHA de 32 bits sobre una plataforma Intel/Nvidia (sec. IV, pp. 7–9). El encabezado de energía de la Tabla 3 usa pJ y requiere aclarar las unidades frente a los valores de tiempo y potencia de la misma fila. FPGA, LUT/FF/BRAM/DSP, Fmax y medición SAIF en placa figuran como **No reportado en el PDF**.

**Microarquitectura, aritmética e integración.** Pipeline feed-forward específico, con registros entre fases, convolución, pooling, activación y bloques de cuantización en hardware. AFHA añade poda en hardware y MAC aproximado mediante simplificación de sumadores de productos parciales. Se ensayan versiones de 8, 16 y 32 bits (secs. III–IV, pp. 3–9). TensorFlow/Python sirve como referencia aritmética. Dataflow estacionario, tiling, im2col, reglas INT8/INT32 de TFLM, host RISC-V, bus, cambio al compilador/pipeline, separación DMA y repositorio RTL abierto figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** Usar como contraste para discutir por qué la aproximación aritmética y el ahorro sin paridad constituyen un experimento independiente. El speedup con PEs y baseline de distinto sustrato no es una predicción para Artix-7.


### Kim et al., TinyCES (2023)

**Identidad.** Eunchan Kim, Jaehyuk Kim, Juyoung Park, Haneul Ko y Yeunwoong Kyung. *TinyML-Based Classification in an ECG Monitoring Embedded System*. *Computers, Materials & Continua*, artículo arbitrado. P. 1. [PDF local](../04_Optimizaciones_TinyML_y_Modelos/Clasificacion_TinyML_ECG_embebido_2023.pdf) · [DOI 10.32604/cmc.2023.031663](https://doi.org/10.32604/cmc.2023.031663)

**Plataforma, cómputo e integración.** Arduino Nano 33 BLE Sense, ARM Cortex-M4, TensorFlow Lite for Microcontrollers y despliegue como arreglo C++ de 27.246 bytes (sec. 3.4, p. 9). CNN binaria en Keras/TensorFlow sobre segmentos de ECG. El vector temporal se representa como tensor de altura unitaria y se procesa por Conv2D, max pooling y capas densas (sec. 3.3, pp. 7–8 y Figura 4). PE, dataflow, tiling, im2col, formato fijo completo, recuantización, RISC-V, bus, RTL abierto, ciclo de reloj, Fmax, LUT/FF/BRAM/DSP y potencia figuran como **No reportado en el PDF**.

**Evaluación y veredicto.** PTB Diagnostic ECG, 2.911 ejemplos de prueba y aproximadamente 97% de exactitud del modelo convertido (sec. 3.4 y Figura 6, pp. 9–10). El prototipo compara almacenamiento y tráfico de comunicación con enfoques Holter y retroalimentación en tiempo real (sec. 4, pp. 10–12). Latencia hardware de cada operador, ciclos, energía y costo de control figuran como **No reportado en el PDF**. Es una referencia de conversión y partición entre adquisición, inferencia y comunicación. La carga y el dataset difieren de los de Fajardo et al.

### Howard et al., MobileNets (2017)

**Identidad.** Andrew G. Howard, Menglong Zhu, Bo Chen, Dmitry Kalenichenko, Weijun Wang, Tobias Weyand, Marco Andreetto y Hartwig Adam. *MobileNets: Efficient Convolutional Neural Networks for Mobile Vision Applications*. Preprint arXiv:1704.04861v1, la edición local no acredita revisión por pares (p. 1). [PDF local](../04_Optimizaciones_TinyML_y_Modelos/MobileNets_CNN_moviles_eficientes.pdf) · [arXiv](https://arxiv.org/abs/1704.04861)

**Arquitectura.** Separa extracción espacial depthwise por canal y mezcla pointwise. Ancho y resolución se escalan para crear modelos con distintos presupuestos. Figura 2, secs. 3.1–3.3, pp. 2–4. Plataforma FPGA, PE, tiling hardware, im2col, BRAM, acumuladores INT32 y regla de recuantización para este modelo, integración RISC-V y RTL figuran como **No reportado en el PDF**.

**Evaluación y veredicto.** El MobileNet de la Tabla 4, p. 5, reporta 569 M de multiply-adds, 4,2 M de parámetros y 70,6% de exactitud ImageNet frente a 4.866 M, 29,3 M y 71,7% con convolución completa. En la Tabla 2, p. 4, las convoluciones pointwise concentran 94,86% de los multiply-adds. Ese porcentaje es de operaciones, y la fracción de ciclos se debe medir para un mapeo concreto. Potencia, Fmax FPGA, latencia con el mismo host, ciclos de cómputo y bus figuran como **No reportado en el PDF**. Usar la red para aislar depthwise y pointwise, preservando proporciones reales de canales y dimensiones. La agrupación de ambos operadores en bloques de MobileNetV2 requiere tratar su propia arquitectura.

### Shuvo et al., revisión de aceleración edge (2023)

**Identidad.** Md. Maruf Hossain Shuvo, Syed Kamrul Islam, Jianlin Cheng y Bashir I. Morshed. *Efficient Acceleration of Deep Learning Inference on Resource-Constrained Edge Devices: A Review*. *Proceedings of the IEEE*, revista arbitrada. Publicado en línea en 2022 y en número de enero de 2023, pp. 1–2. [PDF local](../04_Optimizaciones_TinyML_y_Modelos/Revision_aceleracion_inferencia_edge.pdf) · [DOI 10.1109/JPROC.2022.3226481](https://doi.org/10.1109/JPROC.2022.3226481)

**Plataforma, arquitectura e integración.** Revisión de algoritmos, cuantización, poda, codiseño y aceleradores. El resumen y la introducción separan los costes de comunicación, memoria y cómputo y ubican los dominios de aplicación (pp. 1–4). La Tabla 7, p. 32, compila SoCs de trabajos citados. Una plataforma propia, PE, dataflow, jerarquía, anchos de operación, recuantización, bus, runtime y RTL de un acelerador de los autores figuran como **No reportado en el PDF**.

**Evaluación y veredicto.** El corpus reseñado usa métricas de distintas fuentes, dispositivos y condiciones. Para un benchmark primario común, speedup sobre el mismo RISC-V, ciclos DMA/control, recursos y energía de un artefacto del artículo figura **No reportado en el PDF**. Aprovechar la taxonomía para ordenar el estado del arte y acudir a cada PDF primario para copiar cifras a una tabla comparativa.

### Ray, revisión de TinyML (2022)

**Identidad.** Partha Pratim Ray. *A review on TinyML: State-of-the-art and prospects*. *Journal of King Saud University – Computer and Information Sciences*, revista arbitrada. El PDF corresponde al volumen de 2022 con publicación en línea en 2021 (p. 1). [PDF local](../04_Optimizaciones_TinyML_y_Modelos/Revision_estado_y_perspectivas_TinyML_2022.pdf) · [DOI 10.1016/j.jksuci.2021.11.019](https://doi.org/10.1016/j.jksuci.2021.11.019)

**Plataforma, arquitectura e integración.** Revisión de dispositivos y bibliotecas, técnicas como cuantización y poda y marcos de TinyML (secs. 2–5, pp. 2–23). Un diseño propio en un FPGA o nodo, PE, dataflow, im2col, jerarquía implementada, datapath de recuantización, core, interfaz, compilador y RTL figuran como **No reportado en el PDF**.

**Evaluación y veredicto.** Usar la revisión para contextualizar la selección de runtime y límites de memoria de TinyML. Una línea base HW/SW común, conteos de recursos, ciclos, potencia y energía del artículo figuran como **No reportado en el PDF**.

### Lin et al., Tiny Machine Learning Progress and Futures (2023)

**Identidad.** Ji Lin, Ligeng Zhu, Wei-Ming Chen, Wei-Chen Wang y Song Han. *Tiny Machine Learning: Progress and Futures*. *IEEE Circuits and Systems Magazine*, artículo de revisión (p. 1). Procedimiento de arbitraje específico de esta edición figuran como **No reportado en el PDF**. [PDF local](../04_Optimizaciones_TinyML_y_Modelos/TinyML_avances_y_futuro_2023.pdf) · [DOI 10.1109/MCAS.2023.3302182](https://doi.org/10.1109/MCAS.2023.3302182)

**Plataforma y arquitectura.** Revisión y discusión de MCUNet, TinyNAS y TinyEngine. TinyEngine especializa kernels y planificación de memoria. Su inferencia por parches reduce activaciones pico en capas iniciales, con intercambio entre memoria y cómputo (secs. III–IV, pp. 10–15). Se discuten firmware y runtimes para MCU. Diseño FPGA propio, LUT/FF/BRAM/DSP, PE RTL, nodo ASIC, Fmax, recuantización bit a bit para un acelerador RISC-V y puerto MMIO/DMA figuran como **No reportado en el PDF**.

**Evaluación y veredicto.** Los resultados comparan librerías y modelos en MCU, ver tablas de plataformas pp. 4–5 y Figura 7, p. 12. No hay un experimento DMA/control del SoC propuesto en XLR8ML. Sus ciclos, potencia y energía figuran como **No reportado en el PDF**. Medir uso pico de activaciones y reutilización de memoria en software de referencia y en hardware.

## ASIC y FPGA de referencia

Los localizadores usan el número de página desde la primera página del PDF. Las métricas de nodo, tecnología de memoria y alcance de medición se conservan con su plataforma original.

### TinyForge y memorias a medida

#### Giordano, Doshi, Lu y Murmann, ACM ASPLOS 2024

*TinyForge: A Design Space Exploration to Advance Energy and Silicon Area Trade-offs in tinyML Compute Architectures with Custom Latch Arrays*. Congreso revisado por pares. [PDF](../05_Referencia_ASIC_y_FPGA_Gama_Alta/TinyForge_exploracion_diseno_TinyML.pdf)

- **Plataforma.** Análisis pos-síntesis con PDK CMOS de 28 nm (pp. 2 y 4, secs. 1 y 3). El artículo distingue validación en silicio del macro CLA de los puntos de diseño modelados. LUT, FF, BRAM, DSP y Fmax de un sistema FPGA equivalente: No reportado en el PDF.
- **Microarquitectura.** Compara SRAM, *synthesized latch arrays* (SLA) y *custom latch arrays* (CLA), con cómputo digital convencional y cómputo digital en memoria. Explora arreglos combinacionales, sistólicos e híbridos, y memoria central o distribuida cerca del PE. El optimizador usa la distribución por capa para seleccionar datos residentes, tiling y tamaños de memoria (sec. 3, pp. 4–7). La arquitectura admite distintos anchos de bits; sec. 3.2, p. 5, discute el ejemplo 4b/4b. Aritmética bit-exact con semántica TFLM: No reportado en el PDF.
- **Integración.** TinyForge optimiza área y energía bajo restricción de latencia con NSGA-II. El flujo usa primitivas caracterizadas y un optimizador de dataflow (sec. 3, pp. 4–7). SoC RISC-V con MMIO/DMA, runtime de inferencia y RTL replicable integral del SoC: No reportado en el PDF.
- **Evaluación.** MLPerf Tiny y BERT-Tiny (p. 2, sec. 1). Un punto comparativo de CLA-DIMC frente a SRAM-DIMC en sec. 4, p. 10, reporta 20 % menos energía/inferencia y 3,7× menos área. El resultado corresponde a exploración bajo el modelo de energía/área. Tráfico y energía de memoria cambian el frente de Pareto; medición end-to-end de ese SoC en FPGA: No reportado en el PDF.
- **Decisión.** Adoptar barridos con Pareto bajo una restricción de latencia, caracterizando por separado costo de acceso al BRAM, RF y bus. La granularidad y la densidad de un CLA no se trasladan a un bloque BRAM.

#### Lin, Huang, Oh, Wang y Seok, IEEE JSSC 2024

*iMCU: A 28-nm Digital In-Memory Computing-Based Microcontroller Unit for TinyML*. Artículo revisado por pares. DOI 10.1109/JSSC.2024.3362274. [PDF](../05_Referencia_ASIC_y_FPGA_Gama_Alta/iMCU_computo_en_memoria_TinyML_2024.pdf)

- **Plataforma.** Prototipo en CMOS de 28 nm y área física de 2,73 mm² (p. 8, sec. V, fig. 16). El diseño selecciona 25 MHz para el host y 200 MHz para el acelerador (p. 7, sec. IV). Los límites de FPGA y sus métricas LUT/FF/BRAM/DSP: No reportado en el PDF.
- **Microarquitectura.** Macros de SRAM con cómputo digital local, buffers y unidades de acumulación, y superposición de transferencias con cómputo (secs. III–IV, pp. 3–7). El objetivo es reducir tráfico al nivel de mover operandos junto a la memoria y ajustar la asignación de tiles al macro.
- **Aritmética e integración.** Flujo de modelos cuantizados de 8 bits y conversión a TFLite Micro. Host RISC-V de 32 bits, DMA y bus AHB/APB de 32 bits, g++ y TFLM (p. 2, sec. II, figs. 1–2). La preparación genera binarios y datos a partir del modelo. Demostración de paridad bit a bit de todos los operadores TFLM, y cambios a ISA o compilador: No reportado en el PDF.
- **Evaluación.** Se usa Spike para identificar el peso de las convoluciones (sec. II, p. 3). sec. V, figs. 17–19, pp. 8–9, presenta mediciones del chip y distingue acelerador y MCU. El acelerador obtiene 8,86 TOPS/W a 0,6 V contando adiciones y multiplicaciones de 8 bits en los macros IMC (p. 9). Ciclos por capa instrumentados como XLR8ML o transferencia/control usando `mcycle`: No reportado en el PDF.
- **Reproducibilidad y decisión.** RTL público del chip: No reportado en el PDF. Adoptar la partición de las cargas por perfilamiento y el procesamiento próximo al buffer. Mantener referencia separada para núcleos FPGA por la tecnología de memoria y el dominio energético del ASIC.

#### Yang y Sze, IEEE IEDM 2019

*Design Considerations for Efficient Deep Neural Networks on Processing-in-Memory Accelerators*. Artículo de congreso técnico. Estado explícito de revisión de esta copia: No reportado en el PDF. [PDF](../05_Referencia_ASIC_y_FPGA_Gama_Alta/Consideraciones_DNN_procesamiento_en_memoria.pdf)

- **Arquitectura.** Análisis de *processing in memory* con macro para producto matriz–vector. Estudia cómo utilizar los arrays, guardar pesos y cuantizar entradas considerando el costo de movimiento de las activaciones y los efectos de dispositivo (pp. 2–4, secs. II–III).
- **Evaluación e integración.** Experimentos con modelos de clasificación ImageNet y variaciones de ruido y ancho de bit (p. 1, resumen, y p. 3, figs. 7–8). Fmax, área de un chip propio, ocupación FPGA, host, bus, runtime, RTL y latencia de inferencia TFLM: No reportado en el PDF.
- **Decisión.** Comparar la reutilización de pesos y activaciones según cada capa. Las perturbaciones de PIM analógico no forman parte del MVP de aritmética digital.

### Acceso a memoria y sparsity en una FPGA distinta

#### Krishna et al., IEEE Internet of Things Journal 2024

*RAMAN: A Reconfigurable and Sparse tinyML Accelerator for Inference on Edge*. Artículo revisado por pares. La portada identifica a Adithya Krishna, Srikanth Rohit Nudurupati, D. G. Chandana, Pritesh Dwivedi, André van Schaik, Mahesh Mehendale y Chetan Singh Thakur. [PDF](../04_Optimizaciones_TinyML_y_Modelos/RAMAN_acelerador_sparse_TinyML_2024.pdf)

- **Plataforma.** Efinix Ti60, reloj evaluado 75 MHz, 37,2 k LUT y 8,6 k registros (pp. 1, 10–11 y 14, secs. IV–V). La tabla II, p. 10, reporta 52.261 celdas XLR, 61 DSP y 168/118 bloques de memoria Efinix según se ejecute MobileNetV1†/DS-CNN†. Los LUT son de 4 entradas (p. 12). Los tipos de bloque son propios de Efinix. Fmax y área de un ASIC RAMAN: No reportado en el PDF.
- **Microarquitectura.** Arreglo de 3 × 4 PEs con 48 MAC, red reconfigurable, GLB-MEM, cachés de parámetros y activaciones, registros de psums y módulo de posprocesamiento (sec. III, pp. 4–10, y sec. V, p. 14). El mapa de activaciones no nulas controla *gating* en DW y salto de ejecución en PW, junto con compresión de pesos y poda balanceada. Usa organización de datos distinta según conv, DW, PW y FC, y programas generados con teselado y planificación en SRAM. Sistema con DRAM, o im2col explícito: No reportado en el PDF.
- **Aritmética e integración.** Pesos y activaciones de 2, 4 u 8 bits en punto fijo y psums de 24 bits en la configuración evaluada (p. 10, tabla II). El módulo posterior escala y activa los resultados del PE (pp. 7–8, sec. III). Contrato bit-exact INT8/INT32, host RISC-V con MMIO/DMA y plugin TFLM de invocación: No reportado en el PDF.
- **Evaluación.** MobileNetV1 adaptada y DS-CNN adaptada, con etiquetas visuales y KWS, respectivamente (p. 10, sec. IV). A 75 MHz, 7,2 GOp/s nominales por unidades físicas, y 13,5/10,5 GOp/s efectivos sobre los modelos adaptados contando operaciones evitadas (p. 10). Potencias estimadas de 136,96/131,77 mW en Efinix (p. 11). Las tablas III–V, p. 12, desglosan accesos a caché y capacidad de memoria. Baseline SW RISC-V y separación de sobrecosto de ese host: No reportado en el PDF.
- **Reproducibilidad y decisión.** Vídeo de demostración en sec. V. RTL integral abierto: No reportado en el PDF. Evaluar reutilización y fusión densa primero, y un salto de ceros solo si los perfiles muestran suficiente densidad evitable y si los balances por PE favorecen PW. Reportar por separado operaciones ejecutadas y omitidas.

### ProCon-V y los límites del acople por ISA

#### Kamaleldin, Aouinti y Göhringer, IEEE Transactions on Computers 2026

*ProCon-V: A Programmable Tightly Coupled Convolution Accelerator Based on RISC-V Custom Instructions for Edge Devices*. Artículo revisado por pares. [PDF](../05_Referencia_ASIC_y_FPGA_Gama_Alta/Kamaleldin_et_al_2026_ProCon-V.pdf)

- **Plataforma.** Virtex UltraScale+ XCVU9P. Núcleo a 150 MHz y acelerador a 300 MHz (p. 10, sec. V-A). El SoC utiliza 28.522 LUT, 20.835 FF, 248 URAM y 313 DSP y el *compute tile*, 26.909 LUT, 19.744 FF, 105 URAM y 313 DSP (p. 10, tabla II). URAM y BRAM36 tienen distinta capacidad y puertos. Fmax y BRAM36 del mismo diseño: No reportado en el PDF.
- **Microarquitectura.** Arreglo sistólico WS con *scratchpads* de pesos, entradas y sumas parciales. El generador de direcciones im2col alimenta el array y los bloques posteriores acumulan a través de canales. El diseño configura pesos por grupos, retiene psums intermedias y usa dos dominios de reloj (sec. III, pp. 5–9). Cada PE usa multiplicación INT8 por INT8 y resultado parcial firmado de 16 bits. El banco de 32 bits almacena dos psums de 16 bits, no una sola INT32 (pp. 8–9, figs. 7–8). Rounding, saturación y paridad TFLM: No reportado en el PDF.
- **Integración.** CV32E40X por la interfaz de extensiones XIF nativa. Las cuatro instrucciones nuevas se integran al GNU toolchain RISC-V y las invoca una función C (sec. IV, p. 9). El artículo mantiene el pipeline base a través de la interfaz y amplía el contrato ISA/software. El diseño excede las restricciones de XLR8ML por interfaz y recursos.
- **Evaluación.** Capas de RadioML, MobileNet-v1, ResNet-50 y casos propios (pp. 10–13, tablas III–VIII). Distingue fases de carga de pesos/datos, cómputo y transferencia. sec. V-D, p. 14, informa un pico de 174,4 GOP/s para el acelerador y 46,6 GOP/s para el SoC incluyendo memoria. El SoC estima 3.495 mW en Vivado. Las cifras de 181,7 GOPS/W del acelerador y 13,3 GOPS/W del SoC contabilizan distinta potencia (tabla X, p. 14). Inferencia TFLM completa medida con `mcycle`: No reportado en el PDF.
- **Reproducibilidad y decisión.** Se publica el núcleo de base por separado. RTL abierto del acelerador y scripts completos de evaluación: No reportado en el PDF. Usar como contraste de granularidad y como referencia para medir el efecto del tráfico, conservando MMIO y DMA como interfaz de XLR8ML.

### Compilación a dataflow y diseño HLS

#### Bosio, Minnella, Urso, Casu, Lavagno, Lazarescu y Pasini, IEEE TCAD 2025

*NN2FPGA: Optimizing CNN Inference on FPGAs With Binary Integer Programming*. Artículo revisado por pares. La edición local corresponde a mayo de 2025, DOI 10.1109/TCAD.2024.3507570. [PDF](../05_Referencia_ASIC_y_FPGA_Gama_Alta/NN2FPGA_optimizacion_CNN_FPGA_2025.pdf)

- **Plataforma.** Kria KV260, Ultra96-v2 y ZCU102 (pp. 10–11, sec. V). MobileNetV2 de 8 bits en ZCU102 ocupa 139,4 kLUT, 162,8 kFF, 1.797 DSP, 912 BRAM y 0 URAM después de place and route (p. 10, tabla VII). Opera a 214 MHz (p. 10, tabla VI). Los kernels fuera de contexto se sintetizan a 300 MHz (p. 10, tabla V). Fmax del sistema: No reportado en el PDF.
- **Microarquitectura.** Compila redes a aceleradores estáticos *streaming* con HLS, convoluciones desenrolladas y buffers especializados para conexiones residuales. El problema de programación entera balancea throughput por capa y disponibilidad de recursos. Los buffers de sincronización, la partición y el empaquetamiento buscan reducir presión de memoria (pp. 3–10, secs. III–V).
- **Aritmética e integración.** Cuantización por modelo y mapeo de productos pequeños a DSP y LUT. El flujo transforma grafos cuantizados a kernels HLS. Contrato completo INT8/INT32 TFLM, invocación en RISC-V bajo ISA intacta, y equivalencia de red bit a bit contra ese core: No reportado en el PDF.
- **Evaluación.** Redes CIFAR-10 e ImageNet, lotes según el dataset y potencia medida con sensores de placa. En ImageNet, MobileNetV2 en ZCU102 logra 2.115 fps con lote 400, latencia de 2,061 ms, potencia de 13,5 W y exactitud 71,73 % (p. 10, tabla VI). Separación del gasto MMIO/transferencias en un SoC RISC-V: No reportado en el PDF.
- **Reproducibilidad y decisión.** El PDF publica el repositorio de NN2FPGA (p. 2). Usar como contraste para seleccionar paralelismo por operador y evaluar costos de las ramas residuales. Comparar las cifras de throughput con el lote y alcance de energía visibles.

#### Coutinho y Oliveira, SBMO/IEEE MTT-S IMOC 2025

*FPGA-Based Dataflow Neural Network Accelerators for Intelligent Edge Signal Processing*. Artículo de congreso. Estado explícito de revisión de la copia: No reportado en el PDF. [PDF](../05_Referencia_ASIC_y_FPGA_Gama_Alta/Dataflow_FPGA_senales_edge.pdf)

- **Plataforma.** Zynq UltraScale+ MPSoC ZCU102 (sec. III, p. 4). El proyecto integrado reporta 85.891 LUT, 18.717 FF, 6 BRAM y 342 DSP, opera a 100 MHz y publica máximo de 103 MHz (p. 5, tablas II–III).
- **Microarquitectura y aritmética.** Pipeline dataflow sintetizado a partir de modelos Simulink con HDL Coder. Elige precisiones según error y compara FP32 con implementaciones de punto fijo (pp. 2–4, secs. II–III). Recuantización affine TFLM INT8/INT32, nombre de un tiling de RS/OS/WS y host RISC-V: No reportado en el PDF.
- **Evaluación.** Compara módulos de clasificación de señales y DLPU en latencia y error, y hace una prueba en línea (sec. III, p. 4, tabla I, y p. 5). Potencia/energía, separación del tiempo de transferencia desde RISC-V y repositorio de HDL: No reportado en el PDF.
- **Decisión.** Mantener como contraste de generación HLS y latencia de pipeline para aplicaciones de flujo continuo. La ocupación del diseño integrado excede los presupuestos de la Nexys A7-100T en LUT y DSP.

## Referencias pendientes de Consensus y otras guías

El CSV y el informe de Consensus identifican once trabajos sin PDF local. Las guías de lectura y una mención en el informe añaden tres referencias. Los estados se refieren a la biblioteca de XLR8ML. Los enlaces permiten localizar una edición para lectura, y los motivos expresan el rol propuesto por título, resumen o guía. [Papers.csv](Material_de_consulta/Busqueda_y_contexto/Papers.csv) · [Auditoría de inventario](../99_Archivo_Fuera_de_Alcance/05_Historial_documental/Registros/Auditoria_Fase_1_XLR8ML.md)

### Prioridad alta

- **[PENDIENTE PDF — solo metadatos]** Kanamori et al. (2022), *RVCar: An FPGA-Based Simple and Open-Source Mini Motor Car System with a RISC-V Soft Processor*. Comparador para RISC-V y CNN en Nexys A7. Fila 8 del CSV. [DOI 10.1587/transinf.2022pap0004](https://doi.org/10.1587/transinf.2022pap0004) · [IEICE](https://www.jstage.jst.go.jp/article/transinf/E105.D/12/E105.D_2022PAP0004/_article)
- **[PENDIENTE PDF — solo metadatos]** Anuradha et al. (2026), *Bare-Metal Reconfigurable Accelerators for PicoRV32 RISC-V SoC via AXI-Lite Interface on Zynq-7000*. Referencia para experimentos de invocación y control por AXI-Lite. El CSV describe una prueba de periféricos. Fila 15 del CSV. [DOI 10.1109/icssit69151.2026.11656490](https://doi.org/10.1109/icssit69151.2026.11656490)
- **[PENDIENTE PDF — solo metadatos]** Borras et al. (2022), *Open-source FPGA-ML codesign for the MLPerf Tiny Benchmark*. Referencia metodológica de evaluación de cargas TinyML en FPGA. Fila 12 del CSV. [DOI 10.48550/arXiv.2206.11791](https://doi.org/10.48550/arXiv.2206.11791) · [Preprint](https://arxiv.org/abs/2206.11791)

### Prioridad media

- **[PENDIENTE PDF — solo metadatos]** Nguyen et al. (2022), *Tiny Neuron Network System based on RISC-V Processor: A Decentralized Approach for IoT Applications*. Comparador de integración RISC-V para inferencia en Artix-7. Fila 10 del CSV. [DOI 10.1109/atc55345.2022.9942990](https://doi.org/10.1109/atc55345.2022.9942990)
- **[PENDIENTE PDF — solo metadatos]** Vijayaraghavan et al. (2026), *A Configurable RISC-V Co-Processor with Instruction-Controlled Stream-Based Accelerators*. Contraste de acoplamiento por instrucciones frente al bus del proyecto. Fila 6 del CSV. [DOI 10.1145/3816253](https://doi.org/10.1145/3816253)
- **[PENDIENTE PDF — solo metadatos]** AskariHemmat et al. (2023), *BARVINN: Arbitrary Precision DNN Accelerator Controlled by a RISC-V CPU*. Referencia de precisión configurable con control RISC-V. Fila 7 del CSV. [DOI 10.1145/3566097.3567872](https://doi.org/10.1145/3566097.3567872) · [Preprint](https://arxiv.org/abs/2301.00290)
- **[PENDIENTE PDF — solo metadatos]** Shang et al. (2024), *An algorithm/hardware co-optimized method to accelerate CNNs with compressed convolutional weights on FPGA*. Referencia de compresión de pesos indicada en las guías anteriores. [Clasificación previa](../99_Archivo_Fuera_de_Alcance/05_Historial_documental/Notas_y_analisis/Clasificacion_estado_del_arte.md) · [DOI 10.1002/cpe.8011](https://doi.org/10.1002/cpe.8011)

### Prioridad baja

- **[PENDIENTE PDF — solo metadatos]** Huang et al. (2024), *A Precision-Scalable RISC-V DNN Processor with On-Device Learning Capability at the Extreme Edge*. Precedente de precisión escalable y aprendizaje en dispositivo. Fila 16 del CSV. [DOI 10.1109/asp-dac58780.2024.10473817](https://doi.org/10.1109/asp-dac58780.2024.10473817) · [Preprint](https://arxiv.org/abs/2309.08186)
- **[PENDIENTE PDF — solo metadatos]** He et al. (2023), *Agile Hardware and Software Co-Design for RISC-V-Based Multi-Precision Deep Learning Microprocessor*. Referencia de codiseño de precisión mixta. Fila 17 del CSV. [DOI 10.1145/3566097.3567871](https://doi.org/10.1145/3566097.3567871)
- **[PENDIENTE PDF — solo metadatos]** Dymarkowski et al. (2026), *FlexViT: A Flexible FPGA-Based Accelerator for Edge Vision Transformers*. Referencia de flexibilidad para una familia de modelos fuera del MVP. Fila 18 del CSV. [DOI 10.23919/fplcps00026.2026.00026](https://doi.org/10.23919/fplcps00026.2026.00026) · [Preprint](https://arxiv.org/abs/2606.31938)
- **[PENDIENTE PDF — solo metadatos]** Abarajithan et al. (2026), *cgra4ml: A Hardware/Software Framework to Implement Neural Networks for Scientific Edge Computing*. Referencia de herramientas de codiseño. Fila 19 del CSV. [DOI 10.1145/3801097](https://doi.org/10.1145/3801097) · [PDF de autores](https://kastner.ucsd.edu/wp-content/uploads/2026/03/admin/trets26-cgra4ml.pdf)
- **[PENDIENTE PDF — solo metadatos]** Kumar et al. (2025), *Bare-Metal RISC-V + NVDLA SoC for Efficient Deep Learning Inference*. Contraste de integración con NVDLA. Fila 20 del CSV. [DOI 10.1109/socc66126.2025.11235344](https://doi.org/10.1109/socc66126.2025.11235344) · [Preprint](https://arxiv.org/abs/2508.16095)
- **[PENDIENTE PDF — solo metadatos]** Kalay y Öztürk (2026), *Dataflow-Reconfigurable CNN Accelerator Design*. Lectura opcional de dataflows reconfigurables. [Guía previa](../99_Archivo_Fuera_de_Alcance/05_Historial_documental/Notas_y_analisis/Estado_del_arte.md) · [DOI 10.1109/MM.2026.3671071](https://doi.org/10.1109/MM.2026.3671071)
- **[PENDIENTE PDF — solo metadatos]** *SPEED: A Scalable RISC-V Vector Processor Enabling Efficient Multi-Precision DNN Inference*. Mencionado en el informe de Consensus, p. 3, como contraste de precisión mixta. [Preprint](https://arxiv.org/abs/2409.14017)
