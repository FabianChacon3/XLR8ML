# Fichas de dataflow y Roofline para XLR8ML

> Documento histórico. Conserva el estado de su redacción original. Para retomar el trabajo, consulta la [guía de referencia](../../../00_Proyecto_y_Guias/00_Empezar_aqui.md) y el [índice del historial](../README.md).

Las páginas se cuentan desde el inicio de cada PDF. Las frecuencias de operación, los límites del modelo y Fmax se registran como medidas distintas. Las decisiones para XLR8ML se refieren a la Nexys A7-100T y al contrato INT8/INT32 con núcleo RISC-V intacto.

## Eyeriss y el análisis de row-stationary

### Chen, Emer y Sze, ISCA 2016

Publicación revisada por pares. DOI 10.1109/ISCA.2016.40. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2016_Dataflow_row_stationary.pdf)

- **Plataforma.** El modelo de energía usa una tecnología comercial de 65 nm (p. 2, metodología). No reportado en el PDF para recursos FPGA y Fmax de la comparación analítica.
- **Microarquitectura.** RS asigna la convolución de una fila a un PE. El arreglo comparte filas de pesos y activaciones entre PEs y reduce sumas parciales espacialmente. El mapeo pliega y replica el arreglo lógico sobre el físico, buscando reutilización en RF local, interconexión y GLB antes de acceder a DRAM. El artículo contrasta esta asignación con WS, OS y NLR (pp. 4–8, §§III–V).
- **Aritmética e integración.** Evalúa el costo de operaciones y accesos de convolución. Contrato de recuantización INT8/INT32, ISA, bus, runtime y acople RISC-V: No reportado en el PDF.
- **Evaluación.** En las capas CONV de AlexNet, el modelo reporta eficiencia energética de RS de 1,4× a 2,5× frente a otros *dataflows*, bajo los límites de área y paralelismo comparados (p. 1, resumen, y p. 10, §VI). La descomposición por nivel de memoria procede del modelo de energía, apoyado por una demostración en silicio. Latencia de inferencia completa y transferencia atribuible a software: No reportado en el PDF.
- **Reproducibilidad y decisión.** RTL público del acelerador: No reportado en el PDF. Trasladar a Artix-7 el principio de reutilizar varias clases de datos. Emular una micro-SRAM por PE consumiría muchos puertos y bloques rígidos.

### Chen, Krishna, Emer y Sze, IEEE JSSC 2017

Publicación revisada por pares. DOI 10.1109/JSSC.2016.2616357. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2017_Acelerador_reconfigurable.pdf)

- **Plataforma.** TSMC 65 nm LP, dado de 4,0 × 4,0 mm, núcleo de 3,5 × 3,5 mm y reloj del núcleo entre 100 y 250 MHz según el punto de operación (p. 9, tabla IV). A 1 V usa 200 MHz y alcanza un pico de 33,6 GMAC/s (p. 9, §III). Usa 168 PEs en un arreglo de 12 × 14 y GLB de 108 kB. Cada PE contiene 448 bytes de SRAM para filtros y 24/48 bytes de registros para mapas de características/sumas parciales (pp. 3 y 9, fig. 4 y tabla IV). Para LUT, FF, BRAM y DSP de FPGA: No reportado en el PDF.
- **Microarquitectura.** Cada PE usa un MAC y scratchpads para activaciones, filtros y acumulaciones. El mapeo RS aprovecha reuso local y comunicación diagonal u horizontal según tensor. La red es reconfigurable y mantiene los datos del pase en chip, con compresión *run-length* entre GLB y DRAM y *data gating* de activaciones cero (pp. 3–8, §II).
- **Aritmética e integración.** Camino de datos de 16 bits para los datos de la convolución según §II, memoria de palabra de 16 bits y ReLU. Semántica TFLM INT8/INT32: No reportado en el PDF. El chip se integra con Caffe (§III, fig. 14, p. 9). Una interfaz RISC-V, MMIO, DMA y cambios de compilador para el caso XLR8ML: No reportado en el PDF.
- **Evaluación.** El chip mide 23,1 GMAC/s y 278 mW en las convoluciones de AlexNet, con lote 4 (pp. 9–10, tabla V). VGG-16 mide 0,7 cuadros/s y 236 mW en sus capas CONV, con lote 3 (p. 11, tabla VI). La tabla V distingue latencia de procesamiento y la medición que incluye el tráfico de DRAM. El desglose por bloque usa simulación posimplementación y la potencia de chip citada es de silicio (pp. 9–11). Baseline del mismo RISC-V: No reportado en el PDF.
- **Reproducibilidad y decisión.** RTL público del chip: No reportado en el PDF. Aprovechar el desglose entre tráfico y procesamiento y la adaptación del mapeo a cada capa. El punto de operación, voltaje, precisión y lote condicionan las cifras.

### Chen, Emer y Sze, IEEE Micro 2017

*Using Dataflow to Optimize Energy Efficiency of Deep Neural Network Accelerators*. Artículo técnico de revista. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Dataflow_eficiencia_energetica_DNN_2017.pdf)

- **Plataforma y arquitectura.** Modelo de acelerador espacial con RF, red de PEs, búfer global y DRAM. La fig. 4, p. 4, normaliza el costo por acceso respecto del MAC y distingue los niveles de memoria. La evaluación compara WS, OS, RS y NLR con igual restricción de área, no con un mapeo fijo arbitrario (pp. 5–9).
- **Aritmética e integración.** El costo normalizado ilustra MAC y transferencia. Contrato INT8/INT32, Fmax, recursos, acople RISC-V, runtime y código abierto del caso: No reportado en el PDF.
- **Evaluación y decisión.** Análisis de AlexNet. La energía por MAC se descompone por tensor y tipo de acceso (p. 9, figs. 9–10). Usar conteos de tráfico por nivel como covariables con ciclos y energía, evitando importar los costos normalizados del modelo a Artix-7.

## Roofline y exploración de mapeo

### Chan Park, Sungkyung Park y Chester Sungchung Park, IEEE Access 2020

Publicación revisada por pares. DOI 10.1109/ACCESS.2020.3025550. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf)

- **Plataforma.** Simulación con los supuestos de referencia Virtex-7 VX485T, 4,5 GB/s DDR y reloj de 100 MHz, con máximo de 2.800 DSP según §V-A, pp. 10–11. Son entradas del modelo. Fmax, utilización obtenida tras síntesis y potencia FPGA: No reportado en el PDF.
- **Microarquitectura.** Compara el espacio de desenrollado de bucles y de teselado de WS, OS, RS y NLR. Los parámetros de paralelismo y el número de pases gobiernan la ocupación del arreglo, la reutilización local y la capacidad de GLB. NLR toma datos del GLB sin scratchpad por PE. El modelo supone búfer doble para superponer transferencias con cómputo (pp. 4–11, §§III–V). El CCR usa **OP/byte** contado entre DRAM y GLB (p. 5, §IV-A). En XLR8ML se puede usar MAC/byte con el techo de cómputo expresado en MAC/s.
- **Aritmética e integración.** Receta bit-exact INT8/INT32, árbitro real del bus, core RISC-V, runtime y cambios de compilador: No reportado en el PDF.
- **Evaluación.** El barrido incluye capas convolucionales de AlexNet y VGG-11. Figuras 14–17 y tablas de §V ilustran que cambia el mejor mapeo con la forma de capa y el presupuesto de memoria. El costo de transacción real de un SoC, el software de control y el solapamiento imperfecto quedan fuera de la simulación. Speedup de inferencia completa, energía y RTL abierto: No reportado en el PDF.
- **Decisión.** Usar los casos OS, WS y RS para definir un barrido de teselas con límites por capacidad **y** puertos de BRAM. Calibrar un techo por enlace físico y añadir términos de configuración, sincronización y colas al total.

### Zhaoqin Li, arXiv:2505.08992v3, 2025

Survey, preprint. La revisión por pares de esta versión no consta en el PDF. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Revision_dataflow_tiling_FPGA_EdgeAI_2025.pdf)

- **Plataforma y microarquitectura.** Taxonomía WS, OS, RS y NLR, jerarquías, bloqueo multinivel, buffers y casos de FPGA (pp. 2–8, §§II–V). Introduce MAESTRO y Timeloop y contrasta sus representaciones (pp. 4–5, tabla I).
- **Aritmética e integración.** Las precisiones y los runtimes pertenecen a los trabajos citados. Un sistema propio con bit-exact TFLM, Fmax, ocupación o cifras de potencia: No reportado en el PDF.
- **Evaluación y decisión.** Usar las definiciones para describir los parámetros de mapeo y su correspondencia con los bancos físicos. Confirmar cada cifra de las tablas de literatura en la fuente experimental. RTL del autor para un SoC comparable: No reportado en el PDF.

### Gookyi, Lee, Kim, Jang y Lee, Sensors 2023

*Deep Learning Accelerators’ Configuration Space Exploration Effect on Performance and Resource Utilization: A Gemmini Case Study*. Revista revisada por pares. DOI 10.3390/s23052380. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Gemmini_exploracion_configuracion_2023.pdf)

- **Plataforma.** Los diseños se sintetizan en Virtex UltraScale+ XCVU19P-FSVA3824-1-E (p. 15, §4.2). La configuración de 8 × 8 con im2col en hardware ocupa 91.695 LUT, 34.414 registros CLB, 96 BRAM y 149 DSP (p. 19, tabla 2). Verilator usa 100 MHz para estimar tiempos, sin establecer Fmax de la implementación (pp. 14–15, §§4.1–4.2).
- **Microarquitectura.** Array sistólico configurable WS u OS, bancos de scratchpad y acumulador con DMA. La unidad opcional im2col genera direcciones y lee datos vía scratchpad (pp. 6–11, §3). Recuantización bit-exact respecto a TFLM: No reportado en el PDF.
- **Integración.** Rocket y Gemmini de Chipyard, con comandos al acelerador desde programas C y sus bibliotecas. Es un ejemplo de extensión en el ecosistema, con simulación y síntesis separadas (pp. 5 y 13–15). Repositorio de código y configuración asociado en ref. [39].
- **Evaluación.** Baseline Rocket, tamaños de matrices sintéticas y descomposición por estrategia im2col/dataflow en Verilator, pp. 15–18, tablas 1 y figs. 15–16. La potencia es de estimación de Vivado, no un resultado de placa (p. 20, §5.2). Speedup de inferencia TFLM en placa: No reportado en el PDF.
- **Decisión.** Reutilizar la metodología de barrido y llevar por separado el motor de direccionamiento y la ruta de cómputo. Las configuraciones de referencia exceden el presupuesto de LUT de la Nexys A7-100T.

### Kwon, Lai, Pellauer, Krishna, Chen y Chandra, HPCA 2021

*Heterogeneous Dataflow Accelerators for Multi-DNN Workloads*. Congreso revisado por pares. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Dataflow_heterogeneo_multi_DNN.pdf)

- **Plataforma y arquitectura.** Acelerador heterogéneo con varios sustratos de *dataflow* fijo, cada uno con PEs y memoria local, bajo un reparto de ancho de banda. Herald asigna capas y explora particiones de PEs y ancho de banda (pp. 4–8, §§III–V).
- **Aritmética e integración.** Contrato INT8/INT32, RTL de un SoC RISC-V, runtime y ruta de host del prototipo: No reportado en el PDF.
- **Evaluación.** Distintas combinaciones de redes multitarea. MAESTRO para latencia y biblioteca de 28 nm para modelar el costo energético (p. 8, §V-A). El producto energía–retraso modelado depende del número de PEs y ancho de banda compartido. Fmax, recursos de placa y energía medida: No reportado en el PDF.
- **Decisión.** Usar la asignación de anchos de banda por capa y el análisis de trabajo heterogéneo para comparar *dataflows*. Adoptar inicialmente un sustrato compartido por la presión de área de la Artix-7.

## Implementaciones de reutilización local

### Lesniak, Gutermann, Harbaum y Becker, ACM GLSVLSI 2024

Publicación revisada por pares. DOI 10.1145/3649476.3658737. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Row_stationary_mejorado_acelerador_CNN_2024.pdf)

- **Plataforma.** Zynq UltraScale+ XCZU7EV (ZCU104), 10 × 7 PEs, scratchpad de 128 kB y Vivado 2023.1 (§4.1, p. 4). §4.2, p. 5, discute scratchpad a 250 MHz y PE a 50 MHz para la prueba de razón de relojes. La medición TRS de §4.3 usa 100 MHz (p. 6). La tabla 3, p. 6, reporta 64.132 LUT, 36.501 registros y 201 BRAM para 10 × 7 y 147.996 LUT, 82.338 registros y 264 BRAM para 14 × 12. Fmax global y DSP: No reportado en el PDF.
- **Microarquitectura.** PE configurable con buffers de fila y FIFOs, scratchpad global, árbitros de activaciones y una matriz sistólica. SRS mapea filas de filtro a posiciones contiguas. TRS cambia su orientación y lleva activaciones desde el borde inferior, reduciendo los FIFOs de entrada activos y favoreciendo capas con más canales. La reutilización de 1 × 1 es limitada en el modelo de §4.2. Modela particiones según la forma y los buffers (pp. 2–5, §§2–4). im2col explícito u operando comprimido: No reportado en el PDF.
- **Aritmética e integración.** Semántica concreta INT8/INT32, recuantización, puntos cero y saturación: No reportado en el PDF. Núcleo ARM Cortex-A53, Linux 5.15.19, driver de configuración y biblioteca de mapeo, AXI y PCIe opcional (§4.1, p. 4). No hay dependencia de una extensión RISC-V.
- **Evaluación.** Simulación RTL ciclo a ciclo con activaciones y pesos aleatorios y barrido de geometría/FIFOs. El máximo de 2,3× anunciado compara capas y mapeos del mismo diseño (§4.3, p. 6). La medición de una convolución TRS con R = S = 3 y C = M = 10 da 4,012 GOPS a 100 MHz incluyendo precarga y escritura, sin solapamiento entre trabajos (p. 6). Inferencia completa contra SW y consumo: No reportado en el PDF.
- **Reproducibilidad y decisión.** El texto declara una implementación VHDL completa y entorno de simulación (p. 1 y apéndice A, p. 7). Usar una variante RS compacta con arbitraje y bancos BRAM, manteniendo idéntica aritmética, interfaz y nivel de instrumentación respecto de OS. El ancho de banda del scratchpad condiciona el escalado y la configuración 10 × 7 ya supera el límite de LUT de la XC7A100T. [Repositorio citado por los autores](https://github.com/itiv-kit/flexnngine)

### Fornt, Fontova-Musté, Caro, Abella, Moll, Altet y Studer, IEEE TVLSI 2023

Publicación revisada por pares. DOI 10.1109/TVLSI.2023.3286122. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/GeMM_im2col_en_linea_2023.pdf)

- **Plataforma.** GF22FDX de 22 nm, área de circuitos de 0,897 mm² dentro de un área de *floorplan* de 1,09 mm² (p. 3, §III, fig. 5). En simulación poslayout a 0,8 V reporta frecuencia máxima de 555 MHz, 284 GFLOP/s de pico FP16, 258 mW a ese régimen y 1,10 TFLOP/s/W (p. 3, tabla I). LUT, FF, BRAM y DSP: No reportado en el PDF.
- **Microarquitectura.** Arreglo OS de 16 × 16 con acumulación por salida y tres SRAM de 32 kB con doble buffer, cada una con bus de 256 bits (p. 3, §III). El feeder genera ventanas *on-the-fly*: mantiene filas contiguas, selecciona posiciones de kernel, hace *gather* en registros y encola por fila para el escalonamiento sistólico. Soporta *stride* y dilatación bajo la configuración del patrón (§II, pp. 1–3). Se mantiene en memoria el formato nativo.
- **Aritmética e integración.** MAC derivado de FPnew y acumulación, ambos FP16 (p. 3, §III). INT8/INT32, recuantización y host/driver RISC-V con MMIO: No reportado en el PDF. La referencia CPU para im2col explícito modela la transferencia posterior al *lowering*.
- **Evaluación.** ARPN, ResNet-50, VGG-16 y YOLOv3, comparados con im2col explícito. Tablas II–III y fig. 6, p. 4, separan bytes/operación, transacciones y esperas de memoria a un ancho de banda LPDDR3 supuesto de 6,4 GB/s. Se reduce más de la mitad de los bytes por operación en la mayoría de los modelos, y se usa DRAMPower para estimar energía de DRAM. El análisis no carga el costo de la CPU en el caso explícito. Medición de silicio e inferencia con TFLM: No reportado en el PDF.
- **Reproducibilidad y decisión.** FPnew citado como componente abierto. RTL integral del acelerador: No reportado en el PDF. Implementar primero un generador de direcciones sencillo y comparar tráfico con el mismo OS y la misma ABI, con teselas que incluyan *halo*.

### Sestito, Agwa y Prodromakis, IEEE TCASAI 2025

*TrIM, Triangular Input Movement Systolic Array for Convolutional Neural Networks*. Manuscrito aceptado para publicación. DOI 10.1109/TCASAI.2025.3591073. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/TrIM_movimiento_triangular_CNN_2025.pdf)

- **Plataforma.** El resultado original de este PDF es principalmente analítico. La §VI, p. 12, remite a la implementación previa [33] al citar Zynq UltraScale+, reloj de 150 MHz, pico de 453,6 GOP/s e inferencia VGG-16 de 78,6 ms. Modelo exacto de FPGA y LUT/FF/BRAM/DSP de ese prototipo: No reportado en el PDF.
- **Microarquitectura.** Movimiento triangular con desplazamientos de activaciones y una fila de buffers de registros SRB. Reutiliza posiciones de la ventana entre PEs sin materializar im2col, combina pesos estacionarios con propagación de entradas y reduce psums verticalmente. Kernels y mapas mayores se acomodan por partición de bloques y acumulación de resultados (§§III–IV, pp. 4–8, y §VI, p. 12).
- **Aritmética e integración.** PE con multiplicador y sumador. Formato numérico del prototipo, recuantización, punto cero, core, bus, DMA y runtime: No reportado en el PDF.
- **Evaluación.** Compara WS, RS y TrIM sobre fórmulas de accesos, throughput por PE y profundidad de registros para diferentes geometrías (§V, pp. 9–12). Las comparaciones se aplican al almacenamiento y movimiento modelados bajo sus hipótesis. Potencia/energía primaria en placa y baseline SW RISC-V: No reportado en el PDF.
- **Reproducibilidad y decisión.** RTL público: No reportado en el PDF. Tratar TrIM como opción de reuso de ventanas después de medir el costo de un feeder/RS compacto. Convertir los bancos de SRB a buffers de línea solo tras comprobar el ancho de banda interno y la latencia de llenado.

### Zong, Ma, Ren, Cao, Li y Liu, Sensors 2026

*Architecture Design of a Convolutional Neural Network Accelerator for Heterogeneous Computing Based on a Fused Systolic Array*. Artículo revisado por pares. DOI 10.3390/s26020628. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Zong_et_al_2026_Fused_Systolic_Array.pdf)

- **Plataforma.** La §4.1, p. 10, indica Nexys Video, escribe `XCA7A35T` y da reloj de 100 MHz. Las tablas 4–5, pp. 11–12, rotulan Artix-7 200T y reportan 10.975 LUT, 6.670 FF, 269,50 BRAM y 123 DSP. La discrepancia exige conservar la identificación tal como aparece en la tabla y bloquear una atribución a XC7A35T. Fmax: No reportado en el PDF.
- **Microarquitectura y aritmética.** Arreglo sistólico fusionado para convolución y bloques CBS/POOL con memoria dedicada. Fusión de operadores del YOLOv5n y FP32 (pp. 4–9 y p. 12, tabla 5). Recuantización TFLM y política de tiling equivalente a XLR8ML: No reportado en el PDF.
- **Integración y evaluación.** SoC con CPU RISC-V, DTCM e interfaces ICB/AXI (p. 9, fig. 6). PC para entrenamiento y verificación (§4.1). Tabla 5 da 20,6 GOP/s y 10,46 GOP/s/W para FP32, con comparadores de plataformas y precisiones heterogéneos. Desglose de ciclos host/cómputo, evaluación bit-exact y porcentaje de actividad SAIF: No reportado en el PDF.
- **Decisión.** La fusión puede disminuir materializaciones intermedias. La ocupación de memoria de este diseño y su FP32 hacen necesario reevaluar el método con el contrato de XLR8ML. RTL público y cambio de toolchain: No reportado en el PDF.

## Tutoriales y criterios de evaluación

### Sze, Chen, Yang y Emer, tutorial y survey 2017

La copia es arXiv:1703.09039v2. El PDF local identifica una versión de autor y presenta la síntesis de literatura. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Tutorial_procesamiento_eficiente_DNN_2017.pdf)

- **Arquitectura y plataforma.** Taxonomía de arreglos espaciales, reuse de pesos/activaciones/psums, RF–GLB–DRAM, WS/OS/RS/NLR y comparación de plataformas (pp. 12–19, §VI). Cuantización y sparsity en §VII, pp. 19–26.
- **Integración, aritmética y evaluación.** Resume múltiples aceleradores, precisiones y bancos de prueba. Plataforma propia, Fmax, recursos, host, bus, runtime, energía de un diseño propio y RTL: No reportado en el PDF.
- **Decisión.** Definir la jerarquía física antes de elegir paralelismo y comparar métricas con la guía de §VIII, pp. 26–28.

### Emer, Sze y Chen, tutorial ISCA 2019

Diapositivas docentes. La revisión por pares de un resultado experimental propio no consta. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Tutorial-on-DNN-05-DNN-Accelerator-Architectures.pdf)

- **Arquitectura y uso.** Describe topologías, el costo de la jerarquía de memoria, casos ShiDianNao y Eyeriss, y cómo tiling y asignación espacial cambian el reuso (diapositivas pp. 13–17, 39–64).
- **Evaluación e integración.** Cita plataformas y resultados publicados. Aritmética, bus, runtime, Fmax, ocupación, comparación bit-exact y repositorio de un diseño propio de estas diapositivas: No reportado en el PDF.
- **Decisión.** Usar los diagramas para fijar vocabulario, y citar el paper de origen al respaldar una cifra.

### Sze, Chen, Yang y Emer, IEEE Solid-State Circuits Magazine 2020

*How to Evaluate Deep Neural Network Processors: TOPS/W (Alone) Considered Harmful*. Artículo técnico de revista. DOI 10.1109/MSSC.2020.3002140. [PDF](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Metricas_procesadores_DNN_TOPS_W.pdf)

- **Arquitectura, aritmética e integración.** Interpreta un procesador DNN típico por PEs, jerarquía de almacenamiento y dependencias del modelo y la precisión. Hardware FPGA propio, utilizaciones, Fmax, bus, runtime o RTL: No reportado en el PDF.
- **Evaluación.** Separa pico, throughput efectivo, latencia y energía inferencial, y muestra cómo el *batch*, la utilización, el alcance de potencia y el modelo cambian las comparaciones (pp. 4–12). No presenta una inferencia RISC-V de referencia ni un experimento de placa propio.
- **Decisión.** Reportar ciclos/capa y ciclos/inferencia con lote, alcance y referencia SW explícitos, y distinguir potencia del acelerador frente a sistema.
