# Fichas de optimizaciones TinyML y modelos

> Documento histórico. Conserva el estado de su redacción original. Para retomar el trabajo, consulta la [guía de referencia](../../../00_Proyecto_y_Guias/00_Empezar_aqui.md) y el [índice del historial](../README.md).

Las páginas se cuentan desde la primera hoja de cada PDF local. Cada cifra conserva la unidad y el alcance de su fuente. Las recomendaciones para XLR8ML se identifican en el veredicto de cada ficha. La ficha de RAMAN se encuentra en el [grupo de referencias ASIC y FPGA](05_ASIC_y_FPGA_Gama_Alta.md).

## Shanker y Teo, Integer Intelligence (2026)

**Identidad.** Manjusha Shanker y Tee Hui Teo. *Integer Intelligence: A Reproducible Path from Training to FPGA*. *Electronics*, artículo de revista arbitrada. P. 1. [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Shanker_Teo_2026_Integer_Intelligence.pdf) · [DOI 10.3390/electronics15051117](https://doi.org/10.3390/electronics15051117)

**Plataforma y recursos.** Cmod A7, Artix-7 XC7A35T. MMCM desde reloj de 12 MHz hacia reloj de sistema cercano a 100 MHz (§3.4.1, p. 16). La Figura 14, p. 17, muestra barras de LUT, FF, BRAM y DSP sin etiquetas exactas. Conteos exactos, unidad BRAM y Fmax exacta figuran como **No reportado en el PDF**. Los 100 MHz son la frecuencia de trabajo descrita.

**Microarquitectura.** LeNet usa un esquema de streaming *row-stationary* con búferes de línea en BRAM y ventana deslizante para convolución. El plan de ciclos usa acumulación OS: conserva las sumas parciales en registros locales de la fila de salida y desplaza la ventana, sin materializar una matriz im2col externa. Los bloques de pesos se cargan mediante doble búfer y se solapan con el cálculo; las capas densas usan un mapeo GEMM (§3.4.1, Figura 12, p. 16; §3.9.3, p. 23; Tabla 6, p. 24). La descripción del PE *evaluate then act* separa detección de contribuciones válidas del MAC y permite bypass (§3.6, p. 19). La discusión compara la solución de búferes de línea con una tesela sistólica (§3.10, pp. 24–26). Tamaño exacto del bloque de pesos y forma de la tesela en el flujo publicado figuran como **No reportado en el PDF**.

**Aritmética y verificación.** PTQ con escalas simétricas por tensor, punto cero igual a cero, pesos y activaciones INT8, acumulador INT32 y bias en el dominio correspondiente. Recuantización con desplazamiento, redondeo al par más cercano y saturación. El trabajo usa trazas internas, aserciones de overflow INT32 y seguimiento de saturación (§§2.4.3, 3.3.3–3.4, pp. 11, 14–16). El protocolo §2.4.3 admite ±1 LSB. Para XOR, compara enteros y usa el logit previo a la sigmoide como referencia cuando la sigmoide de RTL se aproxima (§3.7.1, p. 19, Tablas 2–3, pp. 20–21). LeNet compara logits y selecciona tensores intermedios con tasa de coincidencia cercana a uno (§3.9.2, p. 23).

**Integración y reproducibilidad.** Python genera referencia INT8 y vectores, Verilog y testbenches ejecutan la ruta fija, y se exportan parámetros, restricciones y trazas (§§2.3–2.4, pp. 8–12; §3.4.2, p. 17). La conclusión menciona un repositorio de scripts, restricciones y pruebas, p. 27. URL explícita del RTL, host RISC-V, bus de invocación, runtime TFLM y cambios a compilador o pipeline figuran como **No reportado en el PDF**.

**Evaluación.** XOR documenta la traza aritmética y la demostración en placa. MNIST compara LeNet-5 FP32 y PTQ simétrica, con exactitud de 98,11% y 98,13%, respectivamente (Tabla 4, p. 22). Para LeNet, la Tabla 6, p. 24, reporta un total de 568.894 ciclos, 0,005689 s y 175,78 inferencias/s. §3.9.3 mezcla modelado del plan OS y descripción de ciclos medidos. La Tabla 7 de la misma página indica alrededor de 6.400 inferencias/s para el trabajo. La diferencia requiere aclaración para comparar throughput. Baseline SW sobre RISC-V, ciclos de DMA/control, potencia, energía y protocolo SAIF figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** Reutilizar el método para exportar escala y bias, reproducir el modelo entero y comprobar cada frontera del datapath. La validación del proyecto requiere igualdad exacta con el software del core y los mismos operadores TFLM, incluidos puntos cero distintos de cero, rounding y saturación. El trabajo ordena la verificación, pero la tolerancia de sus ensayos y los logits seleccionados tienen un alcance más limitado.

## Cao et al., HMSA (2025)

**Identidad.** Yongxiang Cao, Hongxu Jiang, Huiyong Li, Yu Tang, Dongcheng Shi y Guocheng Zhao. *HMSA: High-Performance Heterogeneous Mixed-Precision CNN Systolic Array Accelerator on FPGA*. *ACM Transactions on Embedded Computing Systems*, revista arbitrada. P. 1. [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/HMSA_precision_mixta_FPGA_2025.pdf) · [DOI 10.1145/3759458](https://doi.org/10.1145/3759458)

**Plataforma y recursos.** Xilinx VC709 con Virtex-7 XC7VX690T, RTL Verilog en Vivado (§5.1, p. 18). Tabla 4, p. 24, reporta 200 MHz de operación, 363 k LUT, 340 k FF, 3.328 DSP y 1.280 BRAM en las filas propias para VGG16 y ResNet50. Tipo exacto de BRAM en el conteo y Fmax independiente figuran como **No reportado en el PDF**.

**Microarquitectura.** La cuadrícula sistólica OS contiene D-MAC para operaciones empaquetadas en DSP y L-MAC en lógica. El modelo de coste selecciona tanto el empaquetado como la asignación de recursos. Conserva psums cerca del PE y reduce fan-out de búfer mediante el flujo sistólico. El controlador ajusta las teselas y programa DMA desde DDR a búferes separados de entradas, pesos y resultados en modo ping-pong. También dispone de etapas de cuantización, pooling, activación, suma residual y movimiento. El flujo mapea los operadores a multiplicación matricial. Materialización global de im2col figuran como **No reportado en el PDF**. §§3.1–3.2, pp. 7–13; §4.1, Figura 9, pp. 14–15.

**Aritmética.** DSP48E1 con entradas efectivas de 25 y 18 bits y salida P de 48 bits (§3.1, p. 7). El paralelismo de los productos depende del par de anchos, los bits de separación y la corrección necesaria al extraer resultados. La Tabla 1, p. 20, caracteriza rutas DSP para combinaciones de precisión. Se documentan escalas de cuantización en el formato de instrucciones (§4.1, p. 15). Ancho exacto de cada acumulador extremo a extremo y regla de redondeo y saturación TFLM figuran como **No reportado en el PDF**.

**Integración y reproducibilidad.** Su compilador de redes descompone el grafo y emite instrucciones del acelerador para operaciones y carga de datos. El DMA administra DDR y búferes locales (§§4.1–4.2, pp. 14–17). Rutina bare-metal sobre NEORV32/PULPissimo, cambios en un pipeline RISC-V, y enlace al RTL abierto figuran como **No reportado en el PDF**.

**Evaluación.** Redes VGG16 y ResNet50 con búsqueda de anchos basada en HAQ y comparaciones de aceleradores previos, Tabla 4 y §5.5, p. 24. VGG16, 4,62 TOP/s y 6,65 ms. ResNet50, 2,88 TOP/s y 1,26 ms. Las cifras de TOP/s de pico y las obtenidas al ejecutar modelos responden a experimentos distintos (§5, pp. 18–24). Baseline SW en el mismo core, separación de ciclos de transporte/control y potencia o energía del diseño bajo un protocolo comparable a SAIF figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** Adoptar la búsqueda conjunta de anchos y empaquetado DSP después de establecer la línea base INT8. Antes de extrapolar el paralelismo del multiplicador hay que verificar recuperación de signo, aislamiento de campos, acumulación sin acarreo entre productos y coste en LUT, FF y ciclos.

## Xu et al., CMSA (2021)

**Identidad.** Rui Xu, Sheng Ma, Yaohua Wang, Xinhai Chen y Yang Guo. *Configurable Multi-directional Systolic Array Architecture for Convolutional Neural Networks*. *ACM Transactions on Architecture and Code Optimization*, revista arbitrada. P. 1. [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/CMSA_array_sistolico_multidireccional_CNN.pdf) · [DOI 10.1145/3460776](https://doi.org/10.1145/3460776)

**Plataforma y recursos.** Simulación ciclo a ciclo con SCALE-Sim y síntesis del RTL en biblioteca comercial de 65 nm con Synopsys Design Compiler (§5.1, p. 18). En la comparación de throughput se fija 500 MHz para ambos arrays (§5.2, p. 19). La comparación de área da un aumento promedio del 3,4% (§5.2, p. 19). Fmax medida, ocupación FPGA, área absoluta tabulada y potencia en placa figuran como **No reportado en el PDF**.

**Microarquitectura.** Array 2D configurable. La convolución regular usa OS. Para mapas espaciales pequeños se divide el array en mitades y se alimentan pesos desde arriba y desde abajo. Para *depthwise* se pliega el flujo WS unidimensional sobre las filas y se usan registros extra para preparar los pesos. Un buffer global configurable agrupa bancos SRAM y arbitra los caminos de lectura/escritura. El paper usa representación GEMM para explicar y dividir capas. Una unidad física de im2col en línea figuran como **No reportado en el PDF**. §§2.3 y 4, pp. 6–7, 12–17, Figuras 5, 9–15.

**Aritmética e integración.** El PE maneja registros, rutas de propagación de activaciones/pesos/psums y un cálculo MAC. El control decide direcciones y modos de datos (§§4.3–4.4, pp. 15–17). Formato numérico de pesos, activaciones y acumuladores, modo de recuantización, core host, bus, runtime, cambios de compilador/pipeline y repositorio RTL abierto figuran como **No reportado en el PDF**.

**Evaluación.** ResNet-18/CIFAR-10 y MobileNet/V2, frente a array tradicional (§5, pp. 17–21). En las capas finales de ResNet-18, la utilización mejora de 52% a 86% con un array de 15×15 (Figura 17, p. 19). En depthwise de MobileNet pasa de menos de 10% a alrededor de 70% y alcanza 14,8× para array de 18×18 (§5.2, p. 19 y Figura 18, p. 20). §5.2, p. 19, reporta mejoras totales de cómputo de 1,63× y 2× para MobileNet y MobileNetV2 frente al array tradicional. En arrays grandes se reporta hasta 20% menos energía relativa (Figura 19, pp. 20–21). Medición de potencia en placa, pérdidas de bus y benchmark SW en el mismo core figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** En una extensión depthwise, perfilar ocupación de PEs y probar partición por canales antes de ampliar el array. El coste de conmutadores y bancos en Artix-7 requiere medición propia, debido a que la evaluación publicada usa biblioteca ASIC y simulación del array.

## Fajardo et al., CNN para fibrilación auricular (2025)

**Identidad.** Carlos A. Fajardo, Andrés S. Parra y Tania Castellanos-Parada. *Lightweight Deep Learning for Atrial Fibrillation Detection: Efficient Models for Wearable Devices*. *Ingeniería e Investigación*, artículo de revista arbitrada. P. 1. [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Deteccion_fibrilacion_atrial_modelos_ligeros_2025.pdf) · [DOI 10.15446/ing.investig.114530](https://doi.org/10.15446/ing.investig.114530)

**Plataforma y recursos.** Teensy 4.1 con ARM Cortex-M7, 8 MB flash y 1 MB RAM, §«Hardware deployment», p. 5. La Tabla 3, p. 6, presenta mediciones a 150 MHz y 600 MHz. FPGA, LUT/FF/BRAM/DSP, área ASIC y Fmax de acelerador figuran como **No reportado en el PDF**.

**Arquitectura de red y aritmética.** CNN temporal con bloques residuales, ReLU, average pooling y reducción tardía de resolución. La carga usa ECG de una derivación y produce tres salidas para ritmo normal, arritmia y ruido. Fibrilación y flutter se agrupan en arritmia (pp. 2–3, Figura 3). Se prueban destilación, poda por magnitud y cuantización afín **uint8** con escala y punto cero, §«Compressed models», pp. 4–5, Ec. (5). Ancho del acumulador, rounding, saturación, modelo de PE, dataflow RTL, teselas, im2col o jerarquía hardware especializada figuran como **No reportado en el PDF**.

**Integración y reproducibilidad.** Entrenamiento Python Keras/TensorFlow, despliegue MCU y detección con señales del dataset público Icentia11k. Los conjuntos de entrenamiento, validación y prueba se separan por pacientes (pp. 2–4, Tabla 1 y Figura 2). Runtime exacto del despliegue, repositorio RTL, pesos exportados, soporte RISC-V, bus y cambios a compilador o pipeline figuran como **No reportado en el PDF**.

**Evaluación.** Comparaciones de KPIs de clasificación frente a baselines sin compresión, destilación, poda y cuantización. Los KB de la Tabla 2 describen tamaño de modelo. Los KB de la Tabla 3 describen memoria pico del despliegue MCU. Los tiempos de la Tabla 3 corresponden al modelo y dispositivo reportados en esa tabla, sin un desglose por operador o DMA. Potencia, energía, runtime HW/SW bajo el mismo RISC-V y operaciones por ciclo figuran como **No reportado en el PDF**.

| Modelo | F1 y tamaño base | F1 y tamaño cuantizado | Parámetros | MFLOPs | RAM pico MCU | Latencia a 150 / 600 MHz |
|---|---|---|---:|---:|---:|---:|
| CNN1 | 0,81 · 31 KB | 0,80 · 8 KB | 4.455 | 1,84 | 115,3 KB | 227 / 58 ms |
| CNN4 | 0,90 · 98 KB | 0,89 · 24 KB | 20.289 | 6,53 | 295,7 KB | 816 / 210 ms |
| CNN5 | 0,91 · 296 KB | 0,90 · 74 KB | 73.343 | 25,45 | 529,0 KB | 2.039 / 599 ms |

El F1 y el tamaño se extraen de la Tabla 2, p. 5. Los parámetros, MFLOPs, RAM y latencia salen de la Tabla 3, p. 6. La Tabla 4, p. 7, sitúa el modelo base CNN4 en F1 0,902 con más decimales.

**Veredicto para XLR8ML.** CNN1 y CNN4 ofrecen cargas reales diferenciadas para medir qué fracción termina en el acelerador. Congelar versión de datos y pesos, reproducir los operadores en software RISC-V y documentar la conversión al contrato INT8. Los FLOPs publicados sirven para contextualizar el modelo. El recuento de MACs por capa y los ciclos end-to-end se obtienen con el modelo realmente ejecutado.


## Ng et al., precisión mixta con MAC bit-serial (2024)

**Identidad.** Wei Soon Ng, Wang Ling Goh y Yuan Gao. *High Accuracy and Low Latency Mixed Precision Neural Network Acceleration for TinyML Applications on Resource-Constrained FPGAs*. IEEE International Symposium on Circuits and Systems, congreso arbitrado. P. 1. [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Precision_mixta_TinyML_FPGA_2024.pdf) · [DOI 10.1109/ISCAS58744.2024.10558440](https://doi.org/10.1109/ISCAS58744.2024.10558440)

**Plataforma.** Digilent Arty A7-35T, XC7A35T. Síntesis e implementación en Vivado 2022.1, §IV, p. 4. Configuración propia con 16 k LUT y 20,5 BRAM de 36 kb, Tabla III, p. 4. FF, DSP y Fmax figuran como **No reportado en el PDF**.

**Arquitectura y aritmética.** Pipeline streaming entre capas, con unidades dedicadas por capa y canal de salida bajo OS. Los MAC bit-serial desplazan y suman. Los canales de convolución agrupada tienen precisión dinámica, con alineamiento de escala cableado por canal y balance de throughput según folding y unrolling (§III, pp. 2–3, Figuras 1–3). Tabla I, p. 3, distingue anchos de peso, activación y psum por capa. Por ejemplo, Freq_0 usa 5/10/14 y Final_conv 10/8/24. Se omite cálculo si la activación no es positiva dentro del flujo descrito (§III, p. 3). Saturación exacta, convenio signed INT8, im2col y tiling de teselas externas figuran como **No reportado en el PDF**.

**Integración, evaluación y artefactos.** RTL independiente por capas y exportación de parámetros, sin un flujo de invocación RISC-V descrito. SCNN para reconocimiento de palabras de MLPerf Tiny, La Tabla III, p. 4, reporta 91,01% de exactitud, latencia media de 0,210 ms, energía de 0,0237 mJ para FPGA y 0,252 mJ para la placa, potencia media de 0,113 W y 1,20 W, respectivamente. El pie de tabla indica que el resultado no fue verificado por MLCommons y distingue medidas atribuidas a la placa. Ciclos de bus, benchmark SW sobre el mismo core, procedimiento SAIF, TFLM en host, cambios al compilador/pipeline y repositorio RTL abierto figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** Aporta un comparador en Artix-7 de bajo coste y un método de equilibrar etapas por operador. Las ventajas dependen del streaming dedicado y del hardware específico de la red. Evaluar la misma carga con delegación por bus antes de extrapolar la latencia.

## Dai et al., HWSA (2025)

**Identidad.** Xuejing Dai, Jinze Zhang, Zhongfeng Wang y Jun Lin. *HWSA: A High-Ratio Weight Sparse Accelerator for Efficient CNN Inference*. *IEEE Transactions on Circuits and Systems I: Regular Papers*, revista arbitrada. P. 1. [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/HWSA_sparsity_pesos_CNN_2025.pdf) · [DOI 10.1109/TCSI.2025.3541582](https://doi.org/10.1109/TCSI.2025.3541582)

**Plataforma.** Virtex UltraScale+ XCVU9P, proceso de 16 nm, reloj de 200 MHz, 1.088 DSP, 239 k de lógica y 1.009,5 BRAM (Tabla V, p. 13). La tabla usa la columna *Logic utilization* y la unidad genérica *BRAM*. Conteo identificado estrictamente como LUT, FF, unidad explícita del BRAM y Fmax independiente figuran como **No reportado en el PDF**.

**Microarquitectura.** PE con archivo de registros, multiplexores y MACs en paralelo para una tesela espacial. Un coeficiente no nulo se comparte en los MAC del PE. La selección de activaciones usa su posición codificada y los acumuladores se conservan en memoria de psums. Conmutación entre paralelismo por canales, por posiciones de tesela y un modo combinado. Jerarquía con DRAM, grupos SRAM de entrada/pesos/psums y SRAM de salida. La agrupación y ordenamiento de pesos intenta equilibrar carga desigual entre PEs (§§III–IV, pp. 3–9; Figuras 2–7). Precisión de cada tensor, convenio de saturación y materialización im2col explícita figuran como **No reportado en el PDF**.

**Integración y evaluación.** Poda agrupada basada en ADMM y clasificación de canales fuera del chip. §V, pp. 10–13, separa comparaciones simuladas de ciclos por capas y prototipado FPGA. Tabla V, p. 13, presenta 350,49 GOPS para ResNet-50 con poda agrupada y 326,01 GOP/s para ResNet-152. Reporta 11,1 W en esa tabla. Método de potencia y separación de transferencias, latencia SW en el mismo core, host, runtime, cambios al compilador de CPU/pipeline y RTL abierto figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** Antes de implementar poda irregular, registrar ciclos activos por grupo, bits de índices y dispersión de la carga. HWSA orienta la comparación de esquemas de poda, con recursos y bancos muy superiores a la FPGA del proyecto.

## Heo et al., Sparse Periodic Systolic Dataflow (2022)

**Identidad.** Jung Hwan Heo, Arash Fayyazi, Amirhossein Esmaili y Massoud Pedram. *Sparse Periodic Systolic Dataflow for Lowering Latency and Power Dissipation of Convolutional Neural Network Accelerators*. ACM/IEEE ISLPED, congreso arbitrado. P. 1. [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Sparse_Periodic_Systolic_Dataflow_2022.pdf) · [DOI 10.1145/3531437.3539715](https://doi.org/10.1145/3531437.3539715)

**Plataforma.** AWS EC2 F1 con Virtex UltraScale+ Xilinx VU9P, Vivado HLS 2019.1 (§7.1, p. 5). 342 MHz, 115.290 LUT, 1.038 DSP48E y 512 BRAM18 con SPS, frente a 2.942 BRAM18 del acelerador denso con los mismos LUT y DSP (Tabla 2, p. 6). FF y Fmax independiente figuran como **No reportado en el PDF**.

**Microarquitectura, aritmética e integración.** Arreglo sistólico 2D con un DSP y BRAM próxima por PE. El compilador de redes compacta y permuta pesos con patrón periódico PPW. La unidad IMU relaciona índices de pesos no nulos con activaciones. Las activaciones se desplazan entre vecinos y el árbol suma psums al final. Jerarquía RF, BRAM local y bancos DRAM separados para entrada, pesos e índices (§§4–6, pp. 3–5 y Figuras 3–4). En el experimento de formato se usan pesos unsigned de 8 bits (§7.1, p. 5). Acumulador, recuantización, im2col en hardware, núcleo host, bus de invocación, runtime RISC-V y repositorio RTL abierto figuran como **No reportado en el PDF**.

**Evaluación y veredicto.** VGG16/CIFAR-10 en la evaluación de hardware y VGG y ResNet en la comparación de formatos (§7, pp. 5–6). La Figura 9, p. 6, indica 4,49× de ahorro relativo de energía frente al acelerador denso, con costos diferenciados de mover pesos, MAC, manejar índices y reordenar. Medición en placa o SAIF, energía absoluta y desglose temporal SW/control/DMA figuran como **No reportado en el PDF**. Adoptar el criterio de contar pesos e índices conjuntamente. Los bancos DRAM separados son una hipótesis que requerirá otro mapeo cuando la ruta de XLR8ML comparta ancho de banda.

## Mentzos et al., R2T-Tiny (2025)

**Identidad.** Georgios Mentzos, Valentin Alexander Frey, Konstantinos Balaskas, Georgios Zervakis y Jörg Henkel. *R2T-Tiny: Runtime-Reconfigurable Throughput-Optimized TinyML for Hybrid Inference Acceleration on FPGA SoCs*. IEEE/ACM ICCAD, congreso arbitrado. P. 1. [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/R2T_TinyML_aceleracion_reconfigurable_FPGA_SoC.pdf) · [DOI 10.1109/ICCAD66269.2025.11240939](https://doi.org/10.1109/ICCAD66269.2025.11240939)

**Plataforma.** PYNQ-Z2 con región de lógica reconfigurable, Vivado 2019.2. La instancia de ZyCap para reconfiguración ocupa 806 FF y 620 LUT, y reporta 382 MB/s de reconfiguración (§IV-A, p. 7). Ocupación total tabulada de cada diseño final, Fmax, área y potencia figuran como **No reportado en el PDF**.

**Microarquitectura e integración.** Divide las capas en particiones y selecciona entre acelerador genérico sistólico basado en DNNDK y bloques streaming completamente paralelos de hls4ml. La lógica se reutiliza temporalmente para cargar bitstreams parciales. PetaLinux en el host controla DMA, ICAP e interrupciones. Las activaciones entre particiones y los bitstreams se guardan en memoria externa. El control alterna búferes y amortiza reconfiguración mediante batching (§III, pp. 3–6, Figuras 2–4). PE interno de cada configuración, im2col concreto, ISA RISC-V y cambios al pipeline figuran como **No reportado en el PDF**.

**Aritmética y evaluación.** Referencia QAT de 8 bits, cuantización mixta por capa y poda fina selectiva para reducir área y habilitar más particiones (Tabla II, p. 7 y Figura 6, p. 8). Tabla III y §IV-B, p. 8, cuantifican 1,6× de throughput medio frente a DNNDK con batch 1.024, pérdida media de exactitud de 0,85% y hasta 7 ms de sobrecosto de reconfiguración para lotes pequeños. Los modelos son MobileNetV1, ResNet y DS-CNN. Anchos de acumuladores, recuantización bit a bit, energía, SAIF y enlace de repositorio del diseño completo figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** Usar el análisis de sensibilidad por capa para separar ahorro de bits y ahorro real de ciclos. El escenario de throughput por lotes no representa inferencia aislada. La reconfiguración agrega un costo que debe contabilizarse si se abre esa línea.

## Thejaswini et al., FHA y AFHA (2025)

**Identidad.** Thejaswini P., Gautham Suresh, V. Chiraag y Sukumar Nandi. *Approximate CNN Hardware Accelerators for Resource Constrained Devices*. *IEEE Access*, artículo arbitrado. P. 1. [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/CNN_aproximadas_ASIC_2025.pdf) · [DOI 10.1109/ACCESS.2025.3529668](https://doi.org/10.1109/ACCESS.2025.3529668)

**Plataforma y evaluación.** Síntesis RTL Verilog con Cadence Genus y biblioteca TSMC de 90 nm (§IV, p. 8). Para AFHA entera de 8 bits, Tabla 3, p. 9, reporta 634.716,93 µm², 15,17 mW y 9,14 ms. §IV, p. 9, reporta 64,74% de exactitud en esa configuración. Los resultados provienen de un AlexNet compacto y su referencia software FHA de 32 bits sobre una plataforma Intel/Nvidia (§IV, pp. 7–9). El encabezado de energía de la Tabla 3 usa pJ y requiere aclarar las unidades frente a los valores de tiempo y potencia de la misma fila. FPGA, LUT/FF/BRAM/DSP, Fmax y medición SAIF en placa figuran como **No reportado en el PDF**.

**Microarquitectura, aritmética e integración.** Pipeline feed-forward específico, con registros entre fases, convolución, pooling, activación y bloques de cuantización en hardware. AFHA añade poda en hardware y MAC aproximado mediante simplificación de sumadores de productos parciales. Se ensayan versiones de 8, 16 y 32 bits (§§III–IV, pp. 3–9). TensorFlow/Python sirve como referencia aritmética. Dataflow estacionario, tiling, im2col, reglas INT8/INT32 de TFLM, host RISC-V, bus, cambio al compilador/pipeline, separación DMA y repositorio RTL abierto figuran como **No reportado en el PDF**.

**Veredicto para XLR8ML.** Usar como contraste para discutir por qué la aproximación aritmética y el ahorro sin paridad constituyen un experimento independiente. El speedup con PEs y baseline de distinto sustrato no es una predicción para Artix-7.


## Kim et al., TinyCES (2023)

**Identidad.** Eunchan Kim, Jaehyuk Kim, Juyoung Park, Haneul Ko y Yeunwoong Kyung. *TinyML-Based Classification in an ECG Monitoring Embedded System*. *Computers, Materials & Continua*, artículo arbitrado. P. 1. [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Clasificacion_TinyML_ECG_embebido_2023.pdf) · [DOI 10.32604/cmc.2023.031663](https://doi.org/10.32604/cmc.2023.031663)

**Plataforma, cómputo e integración.** Arduino Nano 33 BLE Sense, ARM Cortex-M4, TensorFlow Lite for Microcontrollers y despliegue como arreglo C++ de 27.246 bytes (§3.4, p. 9). CNN binaria en Keras/TensorFlow sobre segmentos de ECG. El vector temporal se representa como tensor de altura unitaria y se procesa por Conv2D, max pooling y capas densas (§3.3, pp. 7–8 y Figura 4). PE, dataflow, tiling, im2col, formato fijo completo, recuantización, RISC-V, bus, RTL abierto, ciclo de reloj, Fmax, LUT/FF/BRAM/DSP y potencia figuran como **No reportado en el PDF**.

**Evaluación y veredicto.** PTB Diagnostic ECG, 2.911 ejemplos de prueba y aproximadamente 97% de exactitud del modelo convertido (§3.4 y Figura 6, pp. 9–10). El prototipo compara almacenamiento y tráfico de comunicación con enfoques Holter y retroalimentación en tiempo real (§4, pp. 10–12). Latencia hardware de cada operador, ciclos, energía y costo de control figuran como **No reportado en el PDF**. Es una referencia de conversión y partición entre adquisición, inferencia y comunicación. La carga y el dataset difieren de los de Fajardo et al.

## Howard et al., MobileNets (2017)

**Identidad.** Andrew G. Howard, Menglong Zhu, Bo Chen, Dmitry Kalenichenko, Weijun Wang, Tobias Weyand, Marco Andreetto y Hartwig Adam. *MobileNets: Efficient Convolutional Neural Networks for Mobile Vision Applications*. Preprint arXiv:1704.04861v1, la edición local no acredita revisión por pares (p. 1). [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/MobileNets_CNN_moviles_eficientes.pdf) · [arXiv](https://arxiv.org/abs/1704.04861)

**Arquitectura.** Separa extracción espacial depthwise por canal y mezcla pointwise. Ancho y resolución se escalan para crear modelos con distintos presupuestos. Figura 2, §§3.1–3.3, pp. 2–4. Plataforma FPGA, PE, tiling hardware, im2col, BRAM, acumuladores INT32 y regla de recuantización para este modelo, integración RISC-V y RTL figuran como **No reportado en el PDF**.

**Evaluación y veredicto.** El MobileNet de la Tabla 4, p. 5, reporta 569 M de multiply-adds, 4,2 M de parámetros y 70,6% de exactitud ImageNet frente a 4.866 M, 29,3 M y 71,7% con convolución completa. En la Tabla 2, p. 4, las convoluciones pointwise concentran 94,86% de los multiply-adds. Ese porcentaje es de operaciones, y la fracción de ciclos se debe medir para un mapeo concreto. Potencia, Fmax FPGA, latencia con el mismo host, ciclos de cómputo y bus figuran como **No reportado en el PDF**. Usar la red para aislar depthwise y pointwise, preservando proporciones reales de canales y dimensiones. La agrupación de ambos operadores en bloques de MobileNetV2 requiere tratar su propia arquitectura.

## Shuvo et al., revisión de aceleración edge (2023)

**Identidad.** Md. Maruf Hossain Shuvo, Syed Kamrul Islam, Jianlin Cheng y Bashir I. Morshed. *Efficient Acceleration of Deep Learning Inference on Resource-Constrained Edge Devices: A Review*. *Proceedings of the IEEE*, revista arbitrada. Publicado en línea en 2022 y en número de enero de 2023, pp. 1–2. [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Revision_aceleracion_inferencia_edge.pdf) · [DOI 10.1109/JPROC.2022.3226481](https://doi.org/10.1109/JPROC.2022.3226481)

**Plataforma, arquitectura e integración.** Revisión de algoritmos, cuantización, poda, codiseño y aceleradores. El resumen y la introducción separan los costes de comunicación, memoria y cómputo y ubican los dominios de aplicación (pp. 1–4). La Tabla 7, p. 32, compila SoCs de trabajos citados. Una plataforma propia, PE, dataflow, jerarquía, anchos de operación, recuantización, bus, runtime y RTL de un acelerador de los autores figuran como **No reportado en el PDF**.

**Evaluación y veredicto.** El corpus reseñado usa métricas de distintas fuentes, dispositivos y condiciones. Para un benchmark primario común, speedup sobre el mismo RISC-V, ciclos DMA/control, recursos y energía de un artefacto del artículo figura **No reportado en el PDF**. Aprovechar la taxonomía para ordenar el estado del arte y acudir a cada PDF primario para copiar cifras a una tabla comparativa.

## Ray, revisión de TinyML (2022)

**Identidad.** Partha Pratim Ray. *A review on TinyML: State-of-the-art and prospects*. *Journal of King Saud University – Computer and Information Sciences*, revista arbitrada. El PDF corresponde al volumen de 2022 con publicación en línea en 2021 (p. 1). [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Revision_estado_y_perspectivas_TinyML_2022.pdf) · [DOI 10.1016/j.jksuci.2021.11.019](https://doi.org/10.1016/j.jksuci.2021.11.019)

**Plataforma, arquitectura e integración.** Revisión de dispositivos y bibliotecas, técnicas como cuantización y poda y marcos de TinyML (§§2–5, pp. 2–23). Un diseño propio en un FPGA o nodo, PE, dataflow, im2col, jerarquía implementada, datapath de recuantización, core, interfaz, compilador y RTL figuran como **No reportado en el PDF**.

**Evaluación y veredicto.** Usar la revisión para contextualizar la selección de runtime y límites de memoria de TinyML. Una línea base HW/SW común, conteos de recursos, ciclos, potencia y energía del artículo figuran como **No reportado en el PDF**.

## Lin et al., Tiny Machine Learning Progress and Futures (2023)

**Identidad.** Ji Lin, Ligeng Zhu, Wei-Ming Chen, Wei-Chen Wang y Song Han. *Tiny Machine Learning: Progress and Futures*. *IEEE Circuits and Systems Magazine*, artículo de revisión (p. 1). Procedimiento de arbitraje específico de esta edición figuran como **No reportado en el PDF**. [PDF local](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/TinyML_avances_y_futuro_2023.pdf) · [DOI 10.1109/MCAS.2023.3302182](https://doi.org/10.1109/MCAS.2023.3302182)

**Plataforma y arquitectura.** Revisión y discusión de MCUNet, TinyNAS y TinyEngine. TinyEngine especializa kernels y planificación de memoria. Su inferencia por parches reduce activaciones pico en capas iniciales, con intercambio entre memoria y cómputo (§§III–IV, pp. 10–15). Se discuten firmware y runtimes para MCU. Diseño FPGA propio, LUT/FF/BRAM/DSP, PE RTL, nodo ASIC, Fmax, recuantización bit a bit para un acelerador RISC-V y puerto MMIO/DMA figuran como **No reportado en el PDF**.

**Evaluación y veredicto.** Los resultados comparan librerías y modelos en MCU, ver tablas de plataformas pp. 4–5 y Figura 7, p. 12. No hay un experimento DMA/control del SoC propuesto en XLR8ML. Sus ciclos, potencia y energía figuran como **No reportado en el PDF**. Medir uso pico de activaciones y reutilización de memoria en software de referencia y en hardware.
