# Fichas de ASIC y FPGAs de referencia para XLR8ML

> Documento histórico. Conserva el estado de su redacción original. Para retomar el trabajo, consulta la [guía de referencia](../../../00_Proyecto_y_Guias/00_Empezar_aqui.md) y el [índice del historial](../README.md).

Los localizadores usan el número de página desde la primera página del PDF. Las métricas de nodo, tecnología de memoria y alcance de medición se conservan con su plataforma original.

## TinyForge y memorias a medida

### Giordano, Doshi, Lu y Murmann, ACM ASPLOS 2024

*TinyForge: A Design Space Exploration to Advance Energy and Silicon Area Trade-offs in tinyML Compute Architectures with Custom Latch Arrays*. Congreso revisado por pares. [PDF](../../../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/TinyForge_exploracion_diseno_TinyML.pdf)

- **Plataforma.** Análisis pos-síntesis con PDK CMOS de 28 nm (pp. 2 y 4, §§1 y 3). El artículo distingue validación en silicio del macro CLA de los puntos de diseño modelados. LUT, FF, BRAM, DSP y Fmax de un sistema FPGA equivalente: No reportado en el PDF.
- **Microarquitectura.** Compara SRAM, *synthesized latch arrays* (SLA) y *custom latch arrays* (CLA), con cómputo digital convencional y cómputo digital en memoria. Explora arreglos combinacionales, sistólicos e híbridos, y memoria central o distribuida cerca del PE. El optimizador usa la distribución por capa para seleccionar datos residentes, tiling y tamaños de memoria (§3, pp. 4–7). La arquitectura admite distintos anchos de bits; §3.2, p. 5, discute el ejemplo 4b/4b. Aritmética bit-exact con semántica TFLM: No reportado en el PDF.
- **Integración.** TinyForge optimiza área y energía bajo restricción de latencia con NSGA-II. El flujo usa primitivas caracterizadas y un optimizador de dataflow (§3, pp. 4–7). SoC RISC-V con MMIO/DMA, runtime de inferencia y RTL replicable integral del SoC: No reportado en el PDF.
- **Evaluación.** MLPerf Tiny y BERT-Tiny (p. 2, §1). Un punto comparativo de CLA-DIMC frente a SRAM-DIMC en §4, p. 10, reporta 20 % menos energía/inferencia y 3,7× menos área. El resultado corresponde a exploración bajo el modelo de energía/área. Tráfico y energía de memoria cambian el frente de Pareto; medición end-to-end de ese SoC en FPGA: No reportado en el PDF.
- **Decisión.** Adoptar barridos con Pareto bajo una restricción de latencia, caracterizando por separado costo de acceso al BRAM, RF y bus. La granularidad y la densidad de un CLA no se trasladan a un bloque BRAM.

### Lin, Huang, Oh, Wang y Seok, IEEE JSSC 2024

*iMCU: A 28-nm Digital In-Memory Computing-Based Microcontroller Unit for TinyML*. Artículo revisado por pares. DOI 10.1109/JSSC.2024.3362274. [PDF](../../../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/iMCU_computo_en_memoria_TinyML_2024.pdf)

- **Plataforma.** Prototipo en CMOS de 28 nm y área física de 2,73 mm² (p. 8, §V, fig. 16). El diseño selecciona 25 MHz para el host y 200 MHz para el acelerador (p. 7, §IV). Los límites de FPGA y sus métricas LUT/FF/BRAM/DSP: No reportado en el PDF.
- **Microarquitectura.** Macros de SRAM con cómputo digital local, buffers y unidades de acumulación, y superposición de transferencias con cómputo (§§III–IV, pp. 3–7). El objetivo es reducir tráfico al nivel de mover operandos junto a la memoria y ajustar la asignación de tiles al macro.
- **Aritmética e integración.** Flujo de modelos cuantizados de 8 bits y conversión a TFLite Micro. Host RISC-V de 32 bits, DMA y bus AHB/APB de 32 bits, g++ y TFLM (p. 2, §II, figs. 1–2). La preparación genera binarios y datos a partir del modelo. Demostración de paridad bit a bit de todos los operadores TFLM, y cambios a ISA o compilador: No reportado en el PDF.
- **Evaluación.** Se usa Spike para identificar el peso de las convoluciones (§II, p. 3). §V, figs. 17–19, pp. 8–9, presenta mediciones del chip y distingue acelerador y MCU. El acelerador obtiene 8,86 TOPS/W a 0,6 V contando adiciones y multiplicaciones de 8 bits en los macros IMC (p. 9). Ciclos por capa instrumentados como XLR8ML o transferencia/control usando `mcycle`: No reportado en el PDF.
- **Reproducibilidad y decisión.** RTL público del chip: No reportado en el PDF. Adoptar la partición de las cargas por perfilamiento y el procesamiento próximo al buffer. Mantener referencia separada para núcleos FPGA por la tecnología de memoria y el dominio energético del ASIC.

### Yang y Sze, IEEE IEDM 2019

*Design Considerations for Efficient Deep Neural Networks on Processing-in-Memory Accelerators*. Artículo de congreso técnico. Estado explícito de revisión de esta copia: No reportado en el PDF. [PDF](../../../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/Consideraciones_DNN_procesamiento_en_memoria.pdf)

- **Arquitectura.** Análisis de *processing in memory* con macro para producto matriz–vector. Estudia cómo utilizar los arrays, guardar pesos y cuantizar entradas considerando el costo de movimiento de las activaciones y los efectos de dispositivo (pp. 2–4, §§II–III).
- **Evaluación e integración.** Experimentos con modelos de clasificación ImageNet y variaciones de ruido y ancho de bit (p. 1, resumen, y p. 3, figs. 7–8). Fmax, área de un chip propio, ocupación FPGA, host, bus, runtime, RTL y latencia de inferencia TFLM: No reportado en el PDF.
- **Decisión.** Comparar la reutilización de pesos y activaciones según cada capa. Las perturbaciones de PIM analógico no forman parte del MVP de aritmética digital.

## Acceso a memoria y sparsity en una FPGA distinta

### Krishna et al., IEEE Internet of Things Journal 2024

*RAMAN: A Reconfigurable and Sparse tinyML Accelerator for Inference on Edge*. Artículo revisado por pares. La portada identifica a Adithya Krishna, Srikanth Rohit Nudurupati, D. G. Chandana, Pritesh Dwivedi, André van Schaik, Mahesh Mehendale y Chetan Singh Thakur. [PDF](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/RAMAN_acelerador_sparse_TinyML_2024.pdf)

- **Plataforma.** Efinix Ti60, reloj evaluado 75 MHz, 37,2 k LUT y 8,6 k registros (pp. 1, 10–11 y 14, §§IV–V). La tabla II, p. 10, reporta 52.261 celdas XLR, 61 DSP y 168/118 bloques de memoria Efinix según se ejecute MobileNetV1†/DS-CNN†. Los LUT son de 4 entradas (p. 12). Los tipos de bloque son propios de Efinix. Fmax y área de un ASIC RAMAN: No reportado en el PDF.
- **Microarquitectura.** Arreglo de 3 × 4 PEs con 48 MAC, red reconfigurable, GLB-MEM, cachés de parámetros y activaciones, registros de psums y módulo de posprocesamiento (§III, pp. 4–10, y §V, p. 14). El mapa de activaciones no nulas controla *gating* en DW y salto de ejecución en PW, junto con compresión de pesos y poda balanceada. Usa organización de datos distinta según conv, DW, PW y FC, y programas generados con teselado y planificación en SRAM. Sistema con DRAM, o im2col explícito: No reportado en el PDF.
- **Aritmética e integración.** Pesos y activaciones de 2, 4 u 8 bits en punto fijo y psums de 24 bits en la configuración evaluada (p. 10, tabla II). El módulo posterior escala y activa los resultados del PE (pp. 7–8, §III). Contrato bit-exact INT8/INT32, host RISC-V con MMIO/DMA y plugin TFLM de invocación: No reportado en el PDF.
- **Evaluación.** MobileNetV1 adaptada y DS-CNN adaptada, con etiquetas visuales y KWS, respectivamente (p. 10, §IV). A 75 MHz, 7,2 GOp/s nominales por unidades físicas, y 13,5/10,5 GOp/s efectivos sobre los modelos adaptados contando operaciones evitadas (p. 10). Potencias estimadas de 136,96/131,77 mW en Efinix (p. 11). Las tablas III–V, p. 12, desglosan accesos a caché y capacidad de memoria. Baseline SW RISC-V y separación de sobrecosto de ese host: No reportado en el PDF.
- **Reproducibilidad y decisión.** Vídeo de demostración en §V. RTL integral abierto: No reportado en el PDF. Evaluar reutilización y fusión densa primero, y un salto de ceros solo si los perfiles muestran suficiente densidad evitable y si los balances por PE favorecen PW. Reportar por separado operaciones ejecutadas y omitidas.

## ProCon-V y los límites del acople por ISA

### Kamaleldin, Aouinti y Göhringer, IEEE Transactions on Computers 2026

*ProCon-V: A Programmable Tightly Coupled Convolution Accelerator Based on RISC-V Custom Instructions for Edge Devices*. Artículo revisado por pares. [PDF](../../../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/Kamaleldin_et_al_2026_ProCon-V.pdf)

- **Plataforma.** Virtex UltraScale+ XCVU9P. Núcleo a 150 MHz y acelerador a 300 MHz (p. 10, §V-A). El SoC utiliza 28.522 LUT, 20.835 FF, 248 URAM y 313 DSP y el *compute tile*, 26.909 LUT, 19.744 FF, 105 URAM y 313 DSP (p. 10, tabla II). URAM y BRAM36 tienen distinta capacidad y puertos. Fmax y BRAM36 del mismo diseño: No reportado en el PDF.
- **Microarquitectura.** Arreglo sistólico WS con *scratchpads* de pesos, entradas y sumas parciales. El generador de direcciones im2col alimenta el array y los bloques posteriores acumulan a través de canales. El diseño configura pesos por grupos, retiene psums intermedias y usa dos dominios de reloj (§III, pp. 5–9). Cada PE usa multiplicación INT8 por INT8 y resultado parcial firmado de 16 bits. El banco de 32 bits almacena dos psums de 16 bits, no una sola INT32 (pp. 8–9, figs. 7–8). Rounding, saturación y paridad TFLM: No reportado en el PDF.
- **Integración.** CV32E40X por la interfaz de extensiones XIF nativa. Las cuatro instrucciones nuevas se integran al GNU toolchain RISC-V y las invoca una función C (§IV, p. 9). El artículo mantiene el pipeline base a través de la interfaz y amplía el contrato ISA/software. El diseño excede las restricciones de XLR8ML por interfaz y recursos.
- **Evaluación.** Capas de RadioML, MobileNet-v1, ResNet-50 y casos propios (pp. 10–13, tablas III–VIII). Distingue fases de carga de pesos/datos, cómputo y transferencia. §V-D, p. 14, informa un pico de 174,4 GOP/s para el acelerador y 46,6 GOP/s para el SoC incluyendo memoria. El SoC estima 3.495 mW en Vivado. Las cifras de 181,7 GOPS/W del acelerador y 13,3 GOPS/W del SoC contabilizan distinta potencia (tabla X, p. 14). Inferencia TFLM completa medida con `mcycle`: No reportado en el PDF.
- **Reproducibilidad y decisión.** Se publica el núcleo de base por separado. RTL abierto del acelerador y scripts completos de evaluación: No reportado en el PDF. Usar como contraste de granularidad y como referencia para medir el efecto del tráfico, conservando MMIO y DMA como interfaz de XLR8ML.

## Compilación a dataflow y diseño HLS

### Bosio, Minnella, Urso, Casu, Lavagno, Lazarescu y Pasini, IEEE TCAD 2025

*NN2FPGA: Optimizing CNN Inference on FPGAs With Binary Integer Programming*. Artículo revisado por pares. La edición local corresponde a mayo de 2025, DOI 10.1109/TCAD.2024.3507570. [PDF](../../../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/NN2FPGA_optimizacion_CNN_FPGA_2025.pdf)

- **Plataforma.** Kria KV260, Ultra96-v2 y ZCU102 (pp. 10–11, §V). MobileNetV2 de 8 bits en ZCU102 ocupa 139,4 kLUT, 162,8 kFF, 1.797 DSP, 912 BRAM y 0 URAM después de place and route (p. 10, tabla VII). Opera a 214 MHz (p. 10, tabla VI). Los kernels fuera de contexto se sintetizan a 300 MHz (p. 10, tabla V). Fmax del sistema: No reportado en el PDF.
- **Microarquitectura.** Compila redes a aceleradores estáticos *streaming* con HLS, convoluciones desenrolladas y buffers especializados para conexiones residuales. El problema de programación entera balancea throughput por capa y disponibilidad de recursos. Los buffers de sincronización, la partición y el empaquetamiento buscan reducir presión de memoria (pp. 3–10, §§III–V).
- **Aritmética e integración.** Cuantización por modelo y mapeo de productos pequeños a DSP y LUT. El flujo transforma grafos cuantizados a kernels HLS. Contrato completo INT8/INT32 TFLM, invocación en RISC-V bajo ISA intacta, y equivalencia de red bit a bit contra ese core: No reportado en el PDF.
- **Evaluación.** Redes CIFAR-10 e ImageNet, lotes según el dataset y potencia medida con sensores de placa. En ImageNet, MobileNetV2 en ZCU102 logra 2.115 fps con lote 400, latencia de 2,061 ms, potencia de 13,5 W y exactitud 71,73 % (p. 10, tabla VI). Separación del gasto MMIO/transferencias en un SoC RISC-V: No reportado en el PDF.
- **Reproducibilidad y decisión.** El PDF publica el repositorio de NN2FPGA (p. 2). Usar como contraste para seleccionar paralelismo por operador y evaluar costos de las ramas residuales. Comparar las cifras de throughput con el lote y alcance de energía visibles.

### Coutinho y Oliveira, SBMO/IEEE MTT-S IMOC 2025

*FPGA-Based Dataflow Neural Network Accelerators for Intelligent Edge Signal Processing*. Artículo de congreso. Estado explícito de revisión de la copia: No reportado en el PDF. [PDF](../../../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/Dataflow_FPGA_senales_edge.pdf)

- **Plataforma.** Zynq UltraScale+ MPSoC ZCU102 (§III, p. 4). El proyecto integrado reporta 85.891 LUT, 18.717 FF, 6 BRAM y 342 DSP, opera a 100 MHz y publica máximo de 103 MHz (p. 5, tablas II–III).
- **Microarquitectura y aritmética.** Pipeline dataflow sintetizado a partir de modelos Simulink con HDL Coder. Elige precisiones según error y compara FP32 con implementaciones de punto fijo (pp. 2–4, §§II–III). Recuantización affine TFLM INT8/INT32, nombre de un tiling de RS/OS/WS y host RISC-V: No reportado en el PDF.
- **Evaluación.** Compara módulos de clasificación de señales y DLPU en latencia y error, y hace una prueba en línea (§III, p. 4, tabla I, y p. 5). Potencia/energía, separación del tiempo de transferencia desde RISC-V y repositorio de HDL: No reportado en el PDF.
- **Decisión.** Mantener como contraste de generación HLS y latencia de pipeline para aplicaciones de flujo continuo. La ocupación del diseño integrado excede los presupuestos de la Nexys A7-100T en LUT y DSP.
