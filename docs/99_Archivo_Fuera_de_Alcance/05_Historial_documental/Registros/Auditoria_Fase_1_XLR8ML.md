# Auditoría del inventario y propuesta de movimientos de XLR8ML

> Registro histórico de la Fase 1. Las cifras y los estados de esta auditoría corresponden al inventario anterior al movimiento. Los enlaces llevan a la ubicación vigente. Consulta el [log de reorganización](00_Log_reorganizacion.md) y el [índice maestro](../../../00_Proyecto_y_Guias/01_Catalogo_de_lecturas.md) para el estado actual.

El inventario contiene **70 PDFs, 5 Markdown, 1 CSV y 2 accesos directos**. Los PDFs tienen **64 hashes SHA-256 distintos**. El cruce con Consensus confirma **9 de 21 trabajos con PDF local** y **12 pendientes**. De los nueve trabajos prioritarios del encargo, ocho están disponibles y falta el PDF de Shanker y Teo. Las 78 rutas propuestas corresponden a archivos que ya existen. Todos los movimientos siguen pendientes de aprobación para la Fase 2.

## Cobertura y fuentes del inventario

| Fuente solicitada | Hallazgo |
|---|---|
| `Plan TG-26-ii (1).pdf` | [PENDIENTE PDF — solo metadatos]. El nombre y el total de 25 referencias provienen del encargo. El archivo no apareció en el inventario recursivo ni se identificó bajo otro nombre por portada. La bitácora vincula a Sainz-Estebanez con la referencia [15] (línea 144). El cotejo de las 25 referencias y de las secciones 6.1–6.6 requiere el plan oficial. |
| Bitácora y guía técnica | El contenido está en [Estudio.md](<../Notas_y_analisis/Bitacora_y_Guia_Estado_del_Arte_XLR8ML.md>). El encabezado la identifica como la bitácora de XLR8ML y fundamenta el nombre propuesto. |
| Índice documental previo | [00_Indice_y_clasificacion.md](<../Notas_y_analisis/00_Indice_y_clasificacion.md>) enlaza a 51 PDFs, 12 carpetas y 3 Markdown. Resuelven los 66 enlaces relativos. Quedan fuera del índice los cuatro PDFs de la raíz y los quince de la carpeta de Consensus. |
| Clasificación y listas de lectura | [Clasificacion_estado_del_arte.md](<../Notas_y_analisis/Clasificacion_estado_del_arte.md>) tiene 26 entradas técnicas y 25 con PDF local. La tabla de [Plan_de_lectura_XLR8ML.md](<../Notas_y_analisis/Plan_de_lectura_XLR8ML.md>) tiene 23 entradas y 22 con PDF local. En ambos casos falta Shang et al. El documento [Estado_del_arte.md](<../Notas_y_analisis/Estado_del_arte.md>) también registra el artículo opcional de Kalay y Öztürk. |
| Exportación y reporte de Consensus | [Papers.csv](<../../../00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Papers.csv>) tiene 21 filas de datos y coincide por DOI con las 21 referencias del [reporte de Consensus](<../../../00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Consensus_Constraint_Matched_RISCV_TinyML_FPGA_Papers.pdf>), pp. 4–5. La mención a SPEED en la p. 3 se registra por separado. |

La identificación local usa la portada y, donde corresponde, el DOI, el identificador de arXiv o la institución editora. Los duplicados se determinaron por SHA-256 de los archivos completos. La extracción de texto funcionó en las 1.732 páginas correspondientes a los 64 archivos distintos. Se revisaron las cinco páginas del reporte de Consensus y pasajes puntuales de los PDFs prioritarios. La identificación por portada es una confirmación bibliográfica. Las fichas de lectura completa corresponden a la Fase 3.

### Los nueve trabajos prioritarios

| Trabajo | Evidencia local o enlace de obtención | Alcance comprobado para XLR8ML |
|---|---|---|
| Kalagi et al. (2026) | [PDF local](<../../../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf>) | p. 1 y §5.2, p. 8. Referencia del arreglo output-stationary y del SoC con AXI/DMA en Basys 3. El diseño usa acumuladores de 64 bits y requiere una adaptación explícita al contrato INT32 del proyecto. §6.2, pp. 11–12, presenta la estimación analítica de transferencia DMA. |
| Sainz-Estebanez et al. (2024) | [PDF local](<../../../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf>) | §§II–IV, pp. 2–4. Caracterización de XBUS, Stream, CFS y CFU en NEORV32. La p. 3 identifica pruebas en Arty A7 35T y 100T. |
| Yıldırım y Öztürk (2025) | [PDF local](<../../../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf>) | §§IV–V, pp. 5 y 8–9. Comparador para Nexys A7-100T con VexRiscv y CFU. Las tablas II y VI, pp. 9 y 12, muestran valores distintos de BRAM para v3. La comparación posterior debe conservar el alcance de cada tabla. |
| Shanker y Teo (2026) | **[PENDIENTE PDF — solo metadatos]** · [PDF editorial](https://www.mdpi.com/2079-9292/15/5/1117/pdf) | Referencia de implementación fija reproducible según la fila 21 del CSV. |
| Lesniak et al. (2024) | [PDF local](<../../../02_Fundamentos_Dataflow_y_Roofline/Row_stationary_mejorado_acelerador_CNN_2024.pdf>) | p. 1 para título y DOI, p. 4 para FPGA ZCU104. Fundamento de *row-stationary* adaptado a FPGA. |
| Manor y Greenberg (2022) | [PDF local](<../../../03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf>) | §III, p. 4, y §IV, p. 7. Precedente TFLM con NPU desacoplada, MicroBlaze en Ultra96 y activaciones uint8. |
| ZTA-Q (2026) | [PDF local](<../../../03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf>) | arXiv v1, §III, pp. 3–4. Referencia de cuantización equivalente a TFLite con aproximaciones evaluadas por separado. La exactitud de clasificación y la igualdad bit a bit son verificaciones distintas. |
| SynapticCore-X (2025) | [PDF local](<../../../01_Anclas_de_Replicacion_FPGA_RISCV/SynapticCore-X_arXiv_2511.12616v1.pdf>) | arXiv v1, pp. 1 y 5–8. PYNQ-Z2, interfaz PCPI y validación de hardware a nivel de registros. La inferencia completa figura como trabajo pendiente. |
| Park et al. (2020) | [PDF local](<../../../02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf>) | Portada, DOI 10.1109/ACCESS.2020.3025550. Referencia de Roofline y exploración de *dataflows*. |

## Cruce con las 21 filas de Consensus

Los números corresponden al orden de las filas de datos en `Papers.csv`, sin contar el encabezado. El cruce considera el mismo trabajo aunque la edición local sea un preprint o acta con fecha distinta de la ficha en línea.

### Trabajos con PDF local

| Fila | Trabajo | PDF local elegido para el índice | Edición o copia | DOI de la fila |
|---:|---|---|---|---|
| 1 | Hardware coprocessor integration with NEORV32: characterization for efficient implementation of RISC-V-based AI SoCs | [Hardware_coprocessor_integration_with_NEORV32_characterization_for_efficient_implementation_of_RISC-V-based_AI_SoCs.pdf](<../../../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf>) | Estudio NEORV32, DCIS | [10.1109/dcis62603.2024.10769177](https://doi.org/10.1109/dcis62603.2024.10769177) |
| 2 | FPGA validated RISC V system on chip with a custom systolic array accelerator for edge AI inference | [s44163-026-02003-7.pdf](<../../../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf>) | Artículo editorial y tres copias idénticas adicionales | [10.1007/s44163-026-02003-7](https://doi.org/10.1007/s44163-026-02003-7) |
| 3 | Custom Hardware Inference Accelerator for TensorFlow Lite for Microcontrollers | [Acelerador_hardware_TFLM.pdf](<../../../03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf>) | Artículo editorial y una copia idéntica adicional | [10.1109/access.2022.3189776](https://doi.org/10.1109/access.2022.3189776) |
| 4 | RISC-V Based TinyML Accelerator for Depthwise Separable Convolutions in Edge AI | [Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf](<../../../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf>) | arXiv v1 y una copia idéntica adicional | [10.48550/arxiv.2511.21232](https://doi.org/10.48550/arxiv.2511.21232) |
| 5 | ProCon-V: A Programmable Tightly Coupled Convolution Accelerator Based on RISC-V Custom Instructions for Edge Devices | [ProCon-V_A_Programmable_Tightly_Coupled_Convolution_Accelerator_Based_on_RISC-V_Custom_Instructions_for_Edge_Devices.pdf](<../../../05_Referencia_ASIC_y_FPGA_Gama_Alta/Kamaleldin_et_al_2026_ProCon-V.pdf>) | Artículo editorial y una copia idéntica adicional | [10.1109/tc.2026.3663365](https://doi.org/10.1109/tc.2026.3663365) |
| 9 | ZTA-Q: an Open-source RISC-V Platform for Accurate Quantized CNN Inference | [2610.01867v1.pdf](<../../../03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf>) | arXiv v1 | [10.48550/arxiv.2610.01867](https://doi.org/10.48550/arxiv.2610.01867) |
| 11 | CFU Playground: Full-Stack Open-Source Framework for Tiny Machine Learning (TinyML) Acceleration on FPGAs | [CFU_Playground_marco_TinyML_FPGA.pdf](<../../../03_RISCV_Integracion_y_Runtimes/CFU_Playground_marco_TinyML_FPGA.pdf>) | arXiv:2201.01863v3, versión pública del trabajo de ISPASS | [10.1109/ispass57527.2023.00024](https://doi.org/10.1109/ispass57527.2023.00024) |
| 13 | Design and implementation of a compact RISC-V based Machine Learning accelerator on Low End FPGA | [28_CircuitsSystems_EDGE_2023_Design-and-implementation-of-a-compact-RISC-V-based-Machine-Learning-accelerator-on-Low-End-FPGA.pdf](<../../../01_Anclas_de_Replicacion_FPGA_RISCV/Galetakis_et_al_Compact_RISCV_Low_End_FPGA_EDGE2023.pdf>) | Actas EDGE 2023, ficha en línea de 2026 | [10.63438/gsra5108](https://doi.org/10.63438/gsra5108) |
| 14 | SynapticCore-X: A Modular Neural Processing Architecture for Low-Cost FPGA Acceleration | [2511.12616v1.pdf](<../../../01_Anclas_de_Replicacion_FPGA_RISCV/SynapticCore-X_arXiv_2511.12616v1.pdf>) | arXiv v1 | [10.48550/arxiv.2511.12616](https://doi.org/10.48550/arxiv.2511.12616) |

### Descargas pendientes por prioridad

Cada entrada de esta tabla tiene estado **[PENDIENTE PDF — solo metadatos]**. La prioridad refleja su aporte a la réplica en Nexys A7-100T, el acoplamiento sin modificar el núcleo, la verificación INT8/INT32 o la evaluación de inferencia completa. Los enlaces distinguen la cita del CSV de las versiones de acceso abierto cuando se localizaron.

| Fila | Prioridad | Trabajo | Motivo | DOI o fuente |
|---:|---|---|---|---|
| 21 | Alta | Integer Intelligence: A Reproducible Path from Training to FPGA (Shanker y Teo, 2026) | Cuantización fija y flujo de verificación reproducible | [10.3390/electronics15051117](https://doi.org/10.3390/electronics15051117) · [MDPI](https://www.mdpi.com/2079-9292/15/5/1117) · [PDF editorial](https://www.mdpi.com/2079-9292/15/5/1117/pdf) |
| 8 | Alta | RVCar: An FPGA-Based Simple and Open-Source Mini Motor Car System with a RISC-V Soft Processor (Takuto Kanamori et al., 2022) | Comparador RISC-V y CNN en Nexys A7 | [10.1587/transinf.2022pap0004](https://doi.org/10.1587/transinf.2022pap0004) · [IEICE en J-STAGE, PDF abierto](https://www.jstage.jst.go.jp/article/transinf/E105.D/12/E105.D_2022PAP0004/_article) |
| 15 | Alta | Bare-Metal Reconfigurable Accelerators for PicoRV32 RISC-V SoC via AXI-Lite Interface on Zynq-7000 (P. Anuradha et al., 2026) | Integración bare-metal por AXI-Lite en PicoRV32. El CSV describe un benchmark de periféricos | [10.1109/icssit69151.2026.11656490](https://doi.org/10.1109/icssit69151.2026.11656490) · DOI del CSV y Consensus, ficha IEEE sin verificar |
| 12 | Alta | Open-source FPGA-ML codesign for the MLPerf Tiny Benchmark (Hendrik Borras et al., 2022) | Metodología de evaluación MLPerf Tiny sobre FPGA | [10.48550/arxiv.2206.11791](https://doi.org/10.48550/arxiv.2206.11791) · [Preprint arXiv](https://arxiv.org/abs/2206.11791) |
| 10 | Media | Tiny Neuron Network System based on RISC-V Processor: A Decentralized Approach for IoT Applications (Ngo-Doanh Nguyen et al., 2022) | Otro SoC RISC-V para inferencia sobre Artix-7 según el resumen del CSV | [10.1109/atc55345.2022.9942990](https://doi.org/10.1109/atc55345.2022.9942990) · [Ficha de la universidad de los autores](https://scholar.vnu.edu.vn/entities/publication/9312756c-3425-45ed-b778-42d3d2d60b30) |
| 6 | Media | A Configurable RISC-V Co-Processor with Instruction-Controlled Stream-Based Accelerators (Rohan Krishna Vijayaraghavan et al., 2026) | Contraste de integración por instrucciones y aceleradores de streaming | [10.1145/3816253](https://doi.org/10.1145/3816253) · [ACM](https://dl.acm.org/doi/10.1145/3816253) |
| 7 | Media | BARVINN: Arbitrary Precision DNN Accelerator Controlled by a RISC-V CPU (MohammadHossein AskariHemmat et al., 2023) | Contraste de precisión arbitraria controlada por RISC-V | [10.1145/3566097.3567872](https://doi.org/10.1145/3566097.3567872) · [Preprint arXiv](https://arxiv.org/abs/2301.00290) |
| 16 | Baja | A Precision-Scalable RISC-V DNN Processor with On-Device Learning Capability at the Extreme Edge (Longwei Huang et al., 2024) | Precisión escalable y aprendizaje en dispositivo | [10.1109/asp-dac58780.2024.10473817](https://doi.org/10.1109/asp-dac58780.2024.10473817) · [Preprint arXiv](https://arxiv.org/abs/2309.08186) |
| 17 | Baja | Agile Hardware and Software Co-Design for RISC-V-Based Multi-Precision Deep Learning Microprocessor (Zicheng He et al., 2023) | Codiseño RISC-V de precisión mixta | [10.1145/3566097.3567871](https://doi.org/10.1145/3566097.3567871) · [Publicaciones de SUSTech](https://www.sustech.edu.cn/en/faculties/yuhao.html) |
| 18 | Baja | FlexViT: A Flexible FPGA-Based Accelerator for Edge Vision Transformers (Dymarkowski et al., 2026) | Aceleración FPGA para Vision Transformers | [10.23919/fplcps00026.2026.00026](https://doi.org/10.23919/fplcps00026.2026.00026) · [Preprint arXiv](https://arxiv.org/abs/2606.31938) |
| 19 | Baja | cgra4ml: A Hardware/Software Framework to Implement Neural Networks for Scientific Edge Computing (G Abarajithan et al., 2026) | Framework de codiseño para edge científico | [10.1145/3801097](https://doi.org/10.1145/3801097) · [PDF de los autores, UC San Diego](https://kastner.ucsd.edu/wp-content/uploads/2026/03/admin/trets26-cgra4ml.pdf) |
| 20 | Baja | Bare-Metal RISC-V + NVDLA SoC for Efficient Deep Learning Inference (Vineet Kumar et al., 2025) | Contraste de un SoC que integra RISC-V y NVDLA | [10.1109/socc66126.2025.11235344](https://doi.org/10.1109/socc66126.2025.11235344) · [Preprint arXiv](https://arxiv.org/abs/2508.16095) |

### Brechas adicionales de las guías y el reporte

| Prioridad | Trabajo | Evidencia y enlace |
|---|---|---|
| Media | **[PENDIENTE PDF — solo metadatos]** Shang et al. (2024), *An algorithm/hardware co-optimized method to accelerate CNNs with compressed convolutional weights on FPGA* | La clasificación, el plan de lectura y la lista previa lo incluyen por compresión de pesos. [Wiley · DOI 10.1002/cpe.8011](https://onlinelibrary.wiley.com/doi/10.1002/cpe.8011) |
| Baja | **[PENDIENTE PDF — solo metadatos]** Kalay y Öztürk (2026), *Dataflow-Reconfigurable CNN Accelerator Design* | Lectura opcional en `Estado_del_arte.md` y el plan de lectura. [Ficha de Sabancı University · DOI 10.1109/MM.2026.3671071](https://research.sabanciuniv.edu/id/eprint/53850/) |
| Baja | **[PENDIENTE PDF — solo metadatos]** *SPEED: A Scalable RISC-V Vector Processor Enabling Efficient Multi-Precision DNN Inference* | Mención por nombre en Consensus, p. 3, sin entrada independiente en la lista de 21. El preprint se identificó por el nombre SPEED. [arXiv:2409.14017](https://arxiv.org/abs/2409.14017) |

## Copias idénticas y correcciones bibliográficas

| Trabajo | Cantidad de copias | SHA-256 compartido | Ruta canónica actual |
|---|---:|---|---|
| Kalagi | 4 | `ef5530a0342aea1f49a06cffc0214a3afe1e3e9dc23a85a83e429f76218fc06a` | `Consesus_organizar y leer/s44163-026-02003-7.pdf` |
| ProCon-V | 2 | `bf58e4a0fe8a0da6b7ab6f5fefc157452589e3f9485f25be4c76256142cd7edb` | `Consesus_organizar y leer/ProCon-V_A_Programmable_Tightly_Coupled_Convolution_Accelerator_Based_on_RISC-V_Custom_Instructions_for_Edge_Devices.pdf` |
| Yıldırım y Öztürk | 2 | `305b89a19a4dc26483488d90c370c990be0f890419aa6836e07d40b24bd2f80e` | `03_RISC-V_y_codiseno/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf` |
| Manor y Greenberg | 2 | `ab6c799e8abbf6a848b860ba99e54130ee3377327895b936b0aaa350cdc973d7` | `04_Metodologia_y_evaluacion/Acelerador_hardware_TFLM.pdf` |

Las seis copias adicionales se conservan con su nombre original. Los dos PDFs de educación UIS son versiones en idiomas distintos y se conservan como documentos separados. Eyeriss ISCA 2016 y JSSC 2017 son dos publicaciones diferentes. La portada de ISCA muestra `10.1109/ISCA.2016.40`. Las guías usan `10.1145/3007787.3001177` para el mismo trabajo.

- La lista previa marca ausentes el tutorial de **Sze et al.** y **HWSA**. Ambos están en el inventario, en `01_Fundamentos_y_dataflow/Tutorial_procesamiento_eficiente_DNN_2017.pdf` y `02_Sparsity_y_precision/HWSA_sparsity_pesos_CNN_2025.pdf`. El identificador de Sze es `1703.09039`. La última cifra sobrante aparece también en el plan de lectura. [Registro arXiv de Sze](https://arxiv.org/abs/1703.09039)
- **Galetakis et al.** coincide por título y autores. La portada del PDF local indica actas EDGE 2023 y el organizador fecha el registro en línea en 2026 con DOI `10.63438/GSRA5108`. El nombre propuesto identifica las actas locales. [Ficha del organizador](https://conference.hetia.org/publications/design-and-implementation-of-a-compact-risc-v-based-machine-learning-accelerator-on-low-end-fpga/)
- **CFU Playground** está disponible como arXiv:2201.01863v3. El registro vincula el trabajo de ISPASS con DOI `10.1109/ISPASS57527.2023.00024`. [Registro arXiv](https://arxiv.org/abs/2201.01863)
- **NN2FPGA** figura como 2024 en el nombre de archivo y en el DOI. La portada corresponde al número de mayo de 2025, año usado en el nombre propuesto. La clasificación previa fecha **DARKSIDE** en 2023 y su portada indica 2022.
- **Lesniak** figura como ASIC en la clasificación anterior. Su PDF documenta FPGA. `CNN_aproximadas_FPGA_2025.pdf` reporta síntesis ASIC con Cadence Genus y una biblioteca TSMC en la p. 8. El nombre propuesto corrige la plataforma.
- El PDF raíz `FPGA systolic array accelerator for edge AI .pdf` es una copia de Kalagi. El archivo `Accelerator for Heterogeneous Computing Based on a Fused.pdf` corresponde a Zong et al., DOI `10.3390/s26020628`, p. 1. Se proponen nombres que identifican ambas obras.
- La guía de lectura menciona el nombre obsoleto `Estado_arte.md`. Su ruta real actual termina en `Estado_del_arte.md`. El DOI que aparece en el PDF de **Louis et al.** tiene formato de plantilla editorial. Para identificar el trabajo puede usarse el PDF del taller. [CARRV 2019](https://carrv.github.io/2019/papers/carrv2019_paper_7.pdf)

## Propuesta exacta para la Fase 2

Todas las rutas son relativas a `docs/`. Para aprobar la propuesta, cada fila se puede revisar como una operación independiente de origen a destino. Las siete carpetas de destino se crean al ejecutar la Fase 2. `00_Proyecto_y_Guias/Plan TG-26-ii (1).pdf` es el destino previsto cuando se incorpore el plan oficial y queda fuera de los 78 movimientos.

| Carpeta propuesta | Archivos | Criterio de ubicación |
|---|---:|---|
| `00_Proyecto_y_Guias/` | 8 | Plan de lectura, bitácora, índices, búsqueda de Consensus y revisión general de codiseño. |
| `01_Anclas_de_Replicacion_FPGA_RISCV/` | 6 | Kalagi y NEORV32 como referencias de integración. Yıldırım y el trabajo de ICDSINC como comparadores en XC7A100T. Galetakis aporta un caso Artix-7 pequeño y SynapticCore-X un caso PCPI en Zynq-7000. |
| `02_Fundamentos_Dataflow_y_Roofline/` | 14 | Fundamentos y medición del movimiento de datos. Eyeriss, Fornt y Lesniak se ubican aquí por el mecanismo que documentan. Zong usa un Artix-7 200T en Nexys Video y aporta un caso de arreglo fusionado. |
| `03_RISCV_Integracion_y_Runtimes/` | 13 | Runtimes y acoplamiento. DARKSIDE aporta el contexto RISC-V/PULP y debe citarse también en el análisis ASIC. Manor aporta el caso TFLM y ZTA-Q la fidelidad de cuantización. Se conservan los dos accesos directos de CFU Playground. |
| `04_Optimizaciones_TinyML_y_Modelos/` | 13 | Cuantización, sparsity, precisión mixta y modelos. HMSA y HWSA se ubican aquí por sus mecanismos de optimización y deben citarse también en la comparación tecnológica. Fajardo y el otro documento ECG se conservan como cargas candidatas. |
| `05_Referencia_ASIC_y_FPGA_Gama_Alta/` | 7 | Referencias de ASIC y FPGA de gama alta, incluidos RAMAN, iMCU, TinyForge y ProCon-V. |
| `99_Archivo_Fuera_de_Alcance/` | 17 | Material fuera del corpus técnico inmediato y seis copias idénticas preservadas bajo `Copias_SHA256/`. |
| **Total** | **78** | **70 PDFs, 5 Markdown, 1 CSV y 2 accesos directos** |

### 00 · Proyecto y Guias

| Ruta actual | Ruta propuesta |
|---|---|
| `00_Guia_del_proyecto/Clasificacion_estado_del_arte.md` | `00_Proyecto_y_Guias/Clasificacion_estado_del_arte.md` |
| `00_Guia_del_proyecto/Estado_del_arte.md` | `00_Proyecto_y_Guias/Estado_del_arte.md` |
| `00_Guia_del_proyecto/Plan_de_lectura_XLR8ML.md` | `00_Proyecto_y_Guias/Plan_de_lectura_XLR8ML.md` |
| `00_Indice_y_clasificacion.md` | `00_Proyecto_y_Guias/00_Indice_y_clasificacion.md` |
| `04_Metodologia_y_evaluacion/Revision_codiseno_HW_SW_EdgeAI.pdf` | `00_Proyecto_y_Guias/Revision_codiseno_HW_SW_EdgeAI.pdf` |
| `Consesus_organizar y leer/I_am_looking_for_recent_reproducible_peer-reviewe.pdf` | `00_Proyecto_y_Guias/Consensus_Constraint_Matched_RISCV_TinyML_FPGA_Papers.pdf` |
| `Consesus_organizar y leer/Papers.csv` | `00_Proyecto_y_Guias/Papers.csv` |
| `Estudio.md` | `00_Proyecto_y_Guias/Bitacora_y_Guia_Estado_del_Arte_XLR8ML.md` |

### 01 · Anclas de Replicacion FPGA RISCV

| Ruta actual | Ruta propuesta |
|---|---|
| `03_RISC-V_y_codiseno/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf` | `01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf` |
| `Consesus_organizar y leer/2511.12616v1.pdf` | `01_Anclas_de_Replicacion_FPGA_RISCV/SynapticCore-X_arXiv_2511.12616v1.pdf` |
| `Consesus_organizar y leer/28_CircuitsSystems_EDGE_2023_Design-and-implementation-of-a-compact-RISC-V-based-Machine-Learning-accelerator-on-Low-End-FPGA.pdf` | `01_Anclas_de_Replicacion_FPGA_RISCV/Galetakis_et_al_Compact_RISCV_Low_End_FPGA_EDGE2023.pdf` |
| `Consesus_organizar y leer/Design_and_FPGA_Implementation_of_CNN_Accelerator_with_RISC-V_for_System-on-Chip.pdf` | `01_Anclas_de_Replicacion_FPGA_RISCV/Design_and_FPGA_Implementation_of_CNN_Accelerator_with_RISC-V_for_System-on-Chip.pdf` |
| `Consesus_organizar y leer/Hardware_coprocessor_integration_with_NEORV32_characterization_for_efficient_implementation_of_RISC-V-based_AI_SoCs.pdf` | `01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf` |
| `Consesus_organizar y leer/s44163-026-02003-7.pdf` | `01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf` |

### 02 · Fundamentos Dataflow y Roofline

| Ruta actual | Ruta propuesta |
|---|---|
| `01_Fundamentos_y_dataflow/Dataflow_eficiencia_energetica_DNN_2017.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Dataflow_eficiencia_energetica_DNN_2017.pdf` |
| `01_Fundamentos_y_dataflow/Eyeriss_2016_Dataflow_row_stationary.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2016_Dataflow_row_stationary.pdf` |
| `01_Fundamentos_y_dataflow/Eyeriss_2017_Acelerador_reconfigurable.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2017_Acelerador_reconfigurable.pdf` |
| `01_Fundamentos_y_dataflow/GeMM_im2col_en_linea_2023.pdf` | `02_Fundamentos_Dataflow_y_Roofline/GeMM_im2col_en_linea_2023.pdf` |
| `01_Fundamentos_y_dataflow/Row_stationary_mejorado_acelerador_CNN_2024.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Row_stationary_mejorado_acelerador_CNN_2024.pdf` |
| `01_Fundamentos_y_dataflow/TrIM_movimiento_triangular_CNN_2025.pdf` | `02_Fundamentos_Dataflow_y_Roofline/TrIM_movimiento_triangular_CNN_2025.pdf` |
| `01_Fundamentos_y_dataflow/Tutorial_procesamiento_eficiente_DNN_2017.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Tutorial_procesamiento_eficiente_DNN_2017.pdf` |
| `04_Metodologia_y_evaluacion/Gemmini_exploracion_configuracion_2023.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Gemmini_exploracion_configuracion_2023.pdf` |
| `04_Metodologia_y_evaluacion/Metricas_procesadores_DNN_TOPS_W.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Metricas_procesadores_DNN_TOPS_W.pdf` |
| `04_Metodologia_y_evaluacion/Revision_dataflow_tiling_FPGA_EdgeAI_2025.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Revision_dataflow_tiling_FPGA_EdgeAI_2025.pdf` |
| `04_Metodologia_y_evaluacion/Roofline_exploracion_dataflow_CNN_2020.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf` |
| `05_Arquitecturas_flexibles/Dataflow_heterogeneo_multi_DNN.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Dataflow_heterogeneo_multi_DNN.pdf` |
| `Accelerator for Heterogeneous Computing Based on a Fused.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Zong_et_al_2026_Fused_Systolic_Array.pdf` |
| `Tutorial-on-DNN-05-DNN-Accelerator-Architectures.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Tutorial-on-DNN-05-DNN-Accelerator-Architectures.pdf` |

### 03 · RISCV Integracion y Runtimes

| Ruta actual | Ruta propuesta |
|---|---|
| `03_RISC-V_y_codiseno/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf` | `03_RISCV_Integracion_y_Runtimes/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf` |
| `03_RISC-V_y_codiseno/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf` | `03_RISCV_Integracion_y_Runtimes/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf` |
| `03_RISC-V_y_codiseno/Extensiones_RISC-V_FPGA_inferencia_edge_2025.pdf` | `03_RISCV_Integracion_y_Runtimes/Extensiones_RISC-V_FPGA_inferencia_edge_2025.pdf` |
| `03_RISC-V_y_codiseno/Inference_precision_mixta_RISC-V_2025.pdf` | `03_RISCV_Integracion_y_Runtimes/Inference_precision_mixta_RISC-V_2025.pdf` |
| `03_RISC-V_y_codiseno/TensorFlow_Lite_en_RISC-V_extensiones_DNN_2019.pdf` | `03_RISCV_Integracion_y_Runtimes/TensorFlow_Lite_en_RISC-V_extensiones_DNN_2019.pdf` |
| `04_Metodologia_y_evaluacion/Acelerador_hardware_TFLM.pdf` | `03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf` |
| `04_Metodologia_y_evaluacion/CFU_Playground_marco_TinyML_FPGA.pdf` | `03_RISCV_Integracion_y_Runtimes/CFU_Playground_marco_TinyML_FPGA.pdf` |
| `04_Metodologia_y_evaluacion/Enlaces/CFU_Playground_TinyML_Talk.url` | `03_RISCV_Integracion_y_Runtimes/Enlaces/CFU_Playground_TinyML_Talk.url` |
| `04_Metodologia_y_evaluacion/Enlaces/CFU_Playground_video.url` | `03_RISCV_Integracion_y_Runtimes/Enlaces/CFU_Playground_video.url` |
| `Consesus_organizar y leer/2610.01867v1.pdf` | `03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf` |
| `Consesus_organizar y leer/Design of a neural network inference engine based on RISC-V architecture.pdf` | `03_RISCV_Integracion_y_Runtimes/Wang_RINE_RISCV_2026.pdf` |
| `Consesus_organizar y leer/information-14-00064-v2.pdf` | `03_RISCV_Integracion_y_Runtimes/Kalapothas_et_al_2023_Survey_RISCV_ML_Ecosystem.pdf` |
| `Pulp-NN-accelerating.pdf` | `03_RISCV_Integracion_y_Runtimes/PULP_NN_Garofalo_et_al.pdf` |

### 04 · Optimizaciones TinyML y Modelos

| Ruta actual | Ruta propuesta |
|---|---|
| `02_Sparsity_y_precision/CNN_aproximadas_FPGA_2025.pdf` | `04_Optimizaciones_TinyML_y_Modelos/CNN_aproximadas_ASIC_2025.pdf` |
| `02_Sparsity_y_precision/HMSA_precision_mixta_FPGA_2025.pdf` | `04_Optimizaciones_TinyML_y_Modelos/HMSA_precision_mixta_FPGA_2025.pdf` |
| `02_Sparsity_y_precision/HWSA_sparsity_pesos_CNN_2025.pdf` | `04_Optimizaciones_TinyML_y_Modelos/HWSA_sparsity_pesos_CNN_2025.pdf` |
| `02_Sparsity_y_precision/Precision_mixta_TinyML_FPGA_2024.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Precision_mixta_TinyML_FPGA_2024.pdf` |
| `02_Sparsity_y_precision/Sparse_Periodic_Systolic_Dataflow_2022.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Sparse_Periodic_Systolic_Dataflow_2022.pdf` |
| `05_Arquitecturas_flexibles/CMSA_array_sistolico_multidireccional_CNN.pdf` | `04_Optimizaciones_TinyML_y_Modelos/CMSA_array_sistolico_multidireccional_CNN.pdf` |
| `05_Arquitecturas_flexibles/R2T_TinyML_aceleracion_reconfigurable_FPGA_SoC.pdf` | `04_Optimizaciones_TinyML_y_Modelos/R2T_TinyML_aceleracion_reconfigurable_FPGA_SoC.pdf` |
| `06_TinyML_y_modelos/Clasificacion_TinyML_ECG_embebido_2023.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Clasificacion_TinyML_ECG_embebido_2023.pdf` |
| `06_TinyML_y_modelos/Deteccion_fibrilacion_atrial_modelos_ligeros_2025.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Deteccion_fibrilacion_atrial_modelos_ligeros_2025.pdf` |
| `06_TinyML_y_modelos/MobileNets_CNN_moviles_eficientes.pdf` | `04_Optimizaciones_TinyML_y_Modelos/MobileNets_CNN_moviles_eficientes.pdf` |
| `06_TinyML_y_modelos/Revision_aceleracion_inferencia_edge.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Revision_aceleracion_inferencia_edge.pdf` |
| `06_TinyML_y_modelos/Revision_estado_y_perspectivas_TinyML_2022.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Revision_estado_y_perspectivas_TinyML_2022.pdf` |
| `06_TinyML_y_modelos/TinyML_avances_y_futuro_2023.pdf` | `04_Optimizaciones_TinyML_y_Modelos/TinyML_avances_y_futuro_2023.pdf` |

### 05 · Referencia ASIC y FPGA Gama Alta

| Ruta actual | Ruta propuesta |
|---|---|
| `01_Fundamentos_y_dataflow/Dataflow_FPGA_senales_edge.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/Dataflow_FPGA_senales_edge.pdf` |
| `02_Sparsity_y_precision/RAMAN_acelerador_sparse_TinyML_2024.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/RAMAN_acelerador_sparse_TinyML_2024.pdf` |
| `04_Metodologia_y_evaluacion/NN2FPGA_optimizacion_CNN_FPGA_2024.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/NN2FPGA_optimizacion_CNN_FPGA_2025.pdf` |
| `04_Metodologia_y_evaluacion/TinyForge_exploracion_diseno_TinyML.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/TinyForge_exploracion_diseno_TinyML.pdf` |
| `07_Arquitecturas_y_sistemas/Consideraciones_DNN_procesamiento_en_memoria.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/Consideraciones_DNN_procesamiento_en_memoria.pdf` |
| `07_Arquitecturas_y_sistemas/iMCU_computo_en_memoria_TinyML_2024.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/iMCU_computo_en_memoria_TinyML_2024.pdf` |
| `Consesus_organizar y leer/ProCon-V_A_Programmable_Tightly_Coupled_Convolution_Accelerator_Based_on_RISC-V_Custom_Instructions_for_Edge_Devices.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/Kamaleldin_et_al_2026_ProCon-V.pdf` |

### 99 · Archivo Fuera de Alcance

| Ruta actual | Ruta propuesta |
|---|---|
| `02_Sparsity_y_precision/Transformers_precision_mixta_Hessian_FPGA_2025.pdf` | `99_Archivo_Fuera_de_Alcance/Transformers_precision_mixta_Hessian_FPGA_2025.pdf` |
| `06_TinyML_y_modelos/Acelerador_FPGA_redes_spiking.pdf` | `99_Archivo_Fuera_de_Alcance/Acelerador_FPGA_redes_spiking.pdf` |
| `06_TinyML_y_modelos/Revision_CNN_transformers_tumor_cerebral.pdf` | `99_Archivo_Fuera_de_Alcance/Revision_CNN_transformers_tumor_cerebral.pdf` |
| `07_Arquitecturas_y_sistemas/Redwood_diseno_acelerador_AI.pdf` | `99_Archivo_Fuera_de_Alcance/Redwood_diseno_acelerador_AI.pdf` |
| `08_Diseno_digital_y_timing/Cierre_temporal_FPGA_ASIC.pdf` | `99_Archivo_Fuera_de_Alcance/Cierre_temporal_FPGA_ASIC.pdf` |
| `08_Diseno_digital_y_timing/Flujo_fisico_digital_SOC_Encounter_presentacion.pdf` | `99_Archivo_Fuera_de_Alcance/Flujo_fisico_digital_SOC_Encounter_presentacion.pdf` |
| `08_Diseno_digital_y_timing/IEEE_1364-2005_estandar_Verilog.pdf` | `99_Archivo_Fuera_de_Alcance/IEEE_1364-2005_estandar_Verilog.pdf` |
| `09_Educacion_digital_UIS/UIS_educacion_sistemas_digitales_English.pdf` | `99_Archivo_Fuera_de_Alcance/UIS_educacion_sistemas_digitales_English.pdf` |
| `09_Educacion_digital_UIS/UIS_educacion_sistemas_digitales_Espanol.pdf` | `99_Archivo_Fuera_de_Alcance/UIS_educacion_sistemas_digitales_Espanol.pdf` |
| `10_Seguridad_y_SoC/FPGA_a_eASICs_ofuscacion_tradeoffs.pdf` | `99_Archivo_Fuera_de_Alcance/FPGA_a_eASICs_ofuscacion_tradeoffs.pdf` |
| `10_Seguridad_y_SoC/TrustSoC_presentacion_SoC_heterogeneo_seguro.pdf` | `99_Archivo_Fuera_de_Alcance/TrustSoC_presentacion_SoC_heterogeneo_seguro.pdf` |
| `Consesus_organizar y leer/2511.21232v1.pdf` | `99_Archivo_Fuera_de_Alcance/Copias_SHA256/2511.21232v1.pdf` |
| `Consesus_organizar y leer/Custom_Hardware_Inference_Accelerator_for_TensorFlow_Lite_for_Microcontrollers.pdf` | `99_Archivo_Fuera_de_Alcance/Copias_SHA256/Custom_Hardware_Inference_Accelerator_for_TensorFlow_Lite_for_Microcontrollers.pdf` |
| `Consesus_organizar y leer/ProCon-V_A_Programmable_Tightly_Coupled_Convolution_Accelerator_Based_on_RISC-V_Custom_Instructions_for_Edge_Devices (1).pdf` | `99_Archivo_Fuera_de_Alcance/Copias_SHA256/ProCon-V_A_Programmable_Tightly_Coupled_Convolution_Accelerator_Based_on_RISC-V_Custom_Instructions_for_Edge_Devices (1).pdf` |
| `Consesus_organizar y leer/s44163-026-02003-7 (1).pdf` | `99_Archivo_Fuera_de_Alcance/Copias_SHA256/s44163-026-02003-7 (1).pdf` |
| `Consesus_organizar y leer/s44163-026-02003-7 (2).pdf` | `99_Archivo_Fuera_de_Alcance/Copias_SHA256/s44163-026-02003-7 (2).pdf` |
| `FPGA systolic array accelerator for edge AI .pdf` | `99_Archivo_Fuera_de_Alcance/Copias_SHA256/FPGA systolic array accelerator for edge AI .pdf` |

### Verificación de la reorganización

Antes de mover archivos, comprobar que cada origen existe y que ninguna ruta de destino está ocupada. Tras cada movimiento literal, verificar el SHA-256 para los PDFs y registrar la ruta anterior y la nueva en `00_Log_reorganizacion.md`. Conservar una sola ruta canónica por grupo de copias en los índices y mantener todas las copias en las rutas propuestas.

El índice previo requiere recalcular sus enlaces a archivos desde `00_Proyecto_y_Guias/` y rehacer su tabla de carpetas porque varios grupos se reparten entre nuevos destinos. La Fase 2 debe actualizar las referencias a la bitácora y a `Estado_del_arte.md`, integrar los PDFs antes omitidos y comprobar que las rutas relativas del índice resuelvan con la nueva estructura.
