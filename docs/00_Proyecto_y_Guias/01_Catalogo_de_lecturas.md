# Catálogo de lecturas de XLR8ML

Los enlaces a PDFs abren la biblioteca hermana `TG_Lectures`. Consulta la [disposición local](../README.md#abrir-la-biblioteca-local) y el [inventario](../BIBLIOTECA_PDFS.md).

La [guía de inicio](00_Empezar_aqui.md) contiene el mapa de carpetas, el orden de estudio y la propuesta experimental. Este catálogo sirve para localizar las fuentes y sus fichas. La biblioteca contiene **74 PDFs físicos, 68 archivos PDF distintos por SHA-256 y 54 PDFs técnicos con ficha**.

## Documentos del proyecto

- [Plan TG oficial](<../../../TG_Lectures/00_Proyecto_y_Guias/Plan%20TG-26-ii%20%281%29.pdf>). Objetivos, restricciones y metodología.
- [Fichas técnicas](02_Fichas_tecnicas.md). Las fichas y la lista de descargas del corpus de trabajo están en un solo documento.
- [Consensus](../../../TG_Lectures/00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Consensus_Constraint_Matched_RISCV_TinyML_FPGA_Papers.pdf) y [Papers.csv](Material_de_consulta/Busqueda_y_contexto/Papers.csv). Reporte y selección bibliográfica.
- [Lecturas complementarias](../99_Archivo_Fuera_de_Alcance/05_Historial_documental/README.md). Amplían las fichas por grupo y las notas sobre literatura y decisiones arquitectónicas.

## Biblioteca técnica

**PDF LEÍDO** indica que una ficha documenta arquitectura, fuentes y alcance de resultados.

### 01 · Anclas de Replicacion FPGA RISCV

SoC, acoplamiento y comparadores de la Nexys A7. [Carpeta](../01_Anclas_de_Replicacion_FPGA_RISCV/) · [Fichas](02_Fichas_tecnicas.md#anclas-de-replicación)

- [Yıldırım y Öztürk · TinyML con convoluciones separables](<../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf>) — **PDF LEÍDO**.
- [SynapticCore-X: A Modular Neural Processing Architecture for Low-Cost FPGA Acceleration](<../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/SynapticCore-X_arXiv_2511.12616v1.pdf>) — **PDF LEÍDO**.
- [Galetakis et al. · Acelerador compacto en Artix-7](<../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Galetakis_et_al_Compact_RISCV_Low_End_FPGA_EDGE2023.pdf>) — **PDF LEÍDO**.
- [Design and FPGA Implementation of CNN Accelerator with RISC-V for System-on-Chip](<../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Design_and_FPGA_Implementation_of_CNN_Accelerator_with_RISC-V_for_System-on-Chip.pdf>) — **PDF LEÍDO**.
- [Hardware coprocessor integration with NEORV32: characterization for efficient implementation of RISC-V-based AI SoCs](<../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf>) — **PDF LEÍDO**.
- [Kalagi et al. · SoC RISC-V con arreglo sistólico y DMA](<../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf>) — **PDF LEÍDO**.

### 02 · Fundamentos Dataflow y Roofline

Dataflow, intensidad operacional, SRAM/BRAM, tiling y movimiento de datos. [Carpeta](../02_Fundamentos_Dataflow_y_Roofline/) · [Fichas](02_Fichas_tecnicas.md#dataflow-y-roofline)

- [Using Dataflow to Optimize Energy Efficiency of Deep Neural Network Accelerators](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Dataflow_eficiencia_energetica_DNN_2017.pdf>) — **PDF LEÍDO**.
- [Eyeriss: A Spatial Architecture for Energy-Efficient Dataflow for Convolutional Neural Networks](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2016_Dataflow_row_stationary.pdf>) — **PDF LEÍDO**.
- [Eyeriss · ASIC reconfigurable](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2017_Acelerador_reconfigurable.pdf>) — **PDF LEÍDO**.
- [An Energy-Efficient GeMM-Based Convolution Accelerator With On-the-Fly im2col](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/GeMM_im2col_en_linea_2023.pdf>) — **PDF LEÍDO**.
- [Enhanced Accelerator Design for Efficient CNN Processing with Improved Row-Stationary Dataflow](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Row_stationary_mejorado_acelerador_CNN_2024.pdf>) — **PDF LEÍDO**.
- [TrIM, Triangular Input Movement Systolic Array for Convolutional Neural Networks: Dataflow and Analytical Modelling](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/TrIM_movimiento_triangular_CNN_2025.pdf>) — **PDF LEÍDO**.
- [Sze et al. · Tutorial y survey de procesamiento DNN](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Tutorial_procesamiento_eficiente_DNN_2017.pdf>) — **PDF LEÍDO**.
- [Deep Learning Accelerators’ Configuration Space Exploration Effect on Performance and Resource Utilization: A Gemmini Case Study](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Gemmini_exploracion_configuracion_2023.pdf>) — **PDF LEÍDO**.
- [How to Evaluate Deep Neural Network Processors: TOPS/W (Alone) Considered Harmful](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Metricas_procesadores_DNN_TOPS_W.pdf>) — **PDF LEÍDO**.
- [Dataflow & Tiling Strategies in Edge-AI FPGA Accelerators: A Comprehensive Literature Review](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Revision_dataflow_tiling_FPGA_EdgeAI_2025.pdf>) — **PDF LEÍDO**.
- [Park et al. · Roofline y exploración de dataflow](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf>) — **PDF LEÍDO**.
- [Sabatini et al. · Punto de cruce CPU–FPGA](../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Sabatini_et_al_2026_Offloading_Boundaries_CPU_FPGA.pdf) — **PDF LEÍDO**. Método para medir la delegación y validar un modelo de costo. [Ficha](02_Fichas_tecnicas.md#sabatini-et-al-2026)
- [Heterogeneous Dataflow Accelerators for Multi-DNN Workloads](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Dataflow_heterogeneo_multi_DNN.pdf>) — **PDF LEÍDO**.
- [Architecture Design of a Convolutional Neural Network Accelerator for Heterogeneous Computing Based on a Fused Systolic Array](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Zong_et_al_2026_Fused_Systolic_Array.pdf>) — **PDF LEÍDO**.
- [Tutorial ISCA · Arquitecturas de aceleradores DNN](<../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Tutorial-on-DNN-05-DNN-Accelerator-Architectures.pdf>) — **PDF LEÍDO**.

### 03 · RISCV Integracion y Runtimes

Core y runtimes, instrucciones personalizadas y alternativas de integración. [Carpeta](../03_RISCV_Integracion_y_Runtimes/) · [Fichas](02_Fichas_tecnicas.md#integración-y-runtimes)

- [DARKSIDE: A Heterogeneous RISC-V Compute Cluster for Extreme-Edge On-Chip DNN Inference and Training](<../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf>) — **PDF LEÍDO**.
- [Hardware/Software Co-Design of RISC-V Extensions for Accelerating Sparse DNNs on FPGAs](<../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf>) — **PDF LEÍDO**.
- [Parameshwara y Mokashi · Extensiones ISA para inferencia](<../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Extensiones_RISC-V_FPGA_inferencia_edge_2025.pdf>) — **PDF LEÍDO**.
- [Inference precision mixta RISC-V 2025](<../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Inference_precision_mixta_RISC-V_2025.pdf>) — **PDF LEÍDO**.
- [Louis et al. · TensorFlow Lite en RISC-V](<../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/TensorFlow_Lite_en_RISC-V_extensiones_DNN_2019.pdf>) — **PDF LEÍDO**.
- [Custom Hardware Inference Accelerator for TensorFlow Lite for Microcontrollers](<../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf>) — **PDF LEÍDO**.
- [CFU Playground](<../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/CFU_Playground_marco_TinyML_FPGA.pdf>) — **PDF LEÍDO**.
- [ZTA-Q: an Open-source RISC-V Platform for Accurate Quantized CNN Inference](<../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf>) — **PDF LEÍDO**.
- [Design of a neural network inference engine based on RISC-V architecture](<../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Wang_RINE_RISCV_2026.pdf>) — **PDF LEÍDO**.
- [A Survey on RISC-V-Based Machine Learning Ecosystem](<../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Kalapothas_et_al_2023_Survey_RISCV_ML_Ecosystem.pdf>) — **PDF LEÍDO**.
- [Garofalo et al. · PULP-NN](<../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/PULP_NN_Garofalo_et_al.pdf>) — **PDF LEÍDO**.
- [Colombo et al. · Matching Architecture to Workload: Comparing RISC-V Parallel Accelerators for Energy-Efficient Embedded Computing](<../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Colombo_et_al_2026_Matching_Architecture_to_Workload_arXiv_2611.25947v1.pdf>) — **PDF LEÍDO**.

### 04 · Optimizaciones TinyML y Modelos

Cuantización, sparsity, fusión y cargas de inferencia. [Carpeta](../04_Optimizaciones_TinyML_y_Modelos/) · [Fichas](02_Fichas_tecnicas.md#optimizaciones-y-modelos)

- [Approximate CNN Hardware Accelerators for Resource Constrained Devices](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/CNN_aproximadas_ASIC_2025.pdf>) — **PDF LEÍDO**.
- [HMSA · Precisión mixta](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/HMSA_precision_mixta_FPGA_2025.pdf>) — **PDF LEÍDO**.
- [HWSA: A High-Ratio Weight Sparse Accelerator for Efficient CNN Inference](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/HWSA_sparsity_pesos_CNN_2025.pdf>) — **PDF LEÍDO**.
- [High Accuracy and Low Latency Mixed Precision Neural Network Acceleration for TinyML Applications on Resource-Constrained FPGAs](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Precision_mixta_TinyML_FPGA_2024.pdf>) — **PDF LEÍDO**.
- [Sparse Periodic Systolic Dataflow for Lowering Latency and Power Dissipation of Convolutional Neural Network Accelerators](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Sparse_Periodic_Systolic_Dataflow_2022.pdf>) — **PDF LEÍDO**.
- [CMSA · Array sistólico multidireccional](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/CMSA_array_sistolico_multidireccional_CNN.pdf>) — **PDF LEÍDO**.
- [R²T-Tiny: Runtime-Reconfigurable Throughput-Optimized TinyML for Hybrid Inference Acceleration on FPGA SoCs](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/R2T_TinyML_aceleracion_reconfigurable_FPGA_SoC.pdf>) — **PDF LEÍDO**.
- [Kim et al. · Clasificación TinyML de ECG embebido](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Clasificacion_TinyML_ECG_embebido_2023.pdf>) — **PDF LEÍDO**.
- [Fajardo et al. · Detección de fibrilación auricular](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Deteccion_fibrilacion_atrial_modelos_ligeros_2025.pdf>) — **PDF LEÍDO**.
- [Howard et al. · MobileNets](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/MobileNets_CNN_moviles_eficientes.pdf>) — **PDF LEÍDO**.
- [Efficient Acceleration of Deep Learning Inference on Resource-Constrained Edge Devices: A Review](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Revision_aceleracion_inferencia_edge.pdf>) — **PDF LEÍDO**.
- [Ray · Revisión y perspectivas de TinyML](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Revision_estado_y_perspectivas_TinyML_2022.pdf>) — **PDF LEÍDO**.
- [Tiny Machine Learning: Progress and Futures [Feature]](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/TinyML_avances_y_futuro_2023.pdf>) — **PDF LEÍDO**.
- [RAMAN: A Reconfigurable and Sparse tinyML Accelerator for Inference on Edge](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/RAMAN_acelerador_sparse_TinyML_2024.pdf>) — **PDF LEÍDO** · [Ficha comparativa](02_Fichas_tecnicas.md#asic-y-fpga-de-referencia).
- [Shanker y Teo · Integer Intelligence](<../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Shanker_Teo_2026_Integer_Intelligence.pdf>) — **PDF LEÍDO**.

### 05 · Referencia ASIC y FPGA Gama Alta

ASIC, FPGA de gama alta y trabajos cuya escala orienta la comparación. [Carpeta](../05_Referencia_ASIC_y_FPGA_Gama_Alta/) · [Fichas](02_Fichas_tecnicas.md#asic-y-fpga-de-referencia)

- [FPGA-Based Dataflow Neural Network Accelerators for Intelligent Edge Signal Processing](<../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/Dataflow_FPGA_senales_edge.pdf>) — **PDF LEÍDO**.
- [NN2FPGA: Optimizing CNN Inference on FPGAs With Binary Integer Programming](<../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/NN2FPGA_optimizacion_CNN_FPGA_2025.pdf>) — **PDF LEÍDO**.
- [TinyForge](<../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/TinyForge_exploracion_diseno_TinyML.pdf>) — **PDF LEÍDO**.
- [22.1 Design Considerations for Efficient Deep Neural Networks on Processing-in-Memory Accelerators (Invited)](<../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/Consideraciones_DNN_procesamiento_en_memoria.pdf>) — **PDF LEÍDO**.
- [iMCU: A 28-nm Digital In-Memory Computing-Based Microcontroller Unit for TinyML](<../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/iMCU_computo_en_memoria_TinyML_2024.pdf>) — **PDF LEÍDO**.
- [ProCon-V](<../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/Kamaleldin_et_al_2026_ProCon-V.pdf>) — **PDF LEÍDO**.

## Archivo complementario

### Educación UIS y RVfpga

Antecedente institucional [22] del Plan TG. Útil para entender la infraestructura y formación RISC-V en la UIS.

- [Educación UIS · versión en español](../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/01_Educacion_UIS_y_RVfpga/UIS_educacion_sistemas_digitales_Espanol.pdf)
- [Educación UIS · versión en inglés](../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/01_Educacion_UIS_y_RVfpga/UIS_educacion_sistemas_digitales_English.pdf)

### Seguridad y SoC

Contexto de aislamiento, ofuscación y compromisos de implementación.

- [Presentación TrustSoC](../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/02_Seguridad_y_SoC/TrustSoC_presentacion_SoC_heterogeneo_seguro.pdf)
- [FPGA y eASIC ofuscado](../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/02_Seguridad_y_SoC/FPGA_a_eASICs_ofuscacion_tradeoffs.pdf)

### RTL, temporización y flujo físico

Material transversal para consultar HDL, cierre de timing y etapas del flujo de implementación.

- [Estándar Verilog IEEE 1364-2005](../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/03_RTL_Temporizacion_y_Flujo_Fisico/IEEE_1364-2005_estandar_Verilog.pdf)
- [Cierre temporal en FPGA y ASIC](../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/03_RTL_Temporizacion_y_Flujo_Fisico/Cierre_temporal_FPGA_ASIC.pdf)
- [Flujo físico con SOC Encounter](../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/03_RTL_Temporizacion_y_Flujo_Fisico/Flujo_fisico_digital_SOC_Encounter_presentacion.pdf)

### Otras arquitecturas y modelos

Literatura periférica sobre otras clases de redes, precisión mixta, aplicaciones o flujos de aceleración.

- [Acelerador FPGA para redes spiking](../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Acelerador_FPGA_redes_spiking.pdf)
- [Redwood · flujo de diseño para un acelerador de IA](../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Redwood_diseno_acelerador_AI.pdf)
- [Transformers con precisión mixta Hessian](../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Transformers_precision_mixta_Hessian_FPGA_2025.pdf)
- [Revisión CNN y Transformers en clasificación de tumores](../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Revision_CNN_transformers_tumor_cerebral.pdf)

### Copias idénticas

Verificación por SHA-256. Los seis archivos de [Copias_SHA256](../99_Archivo_Fuera_de_Alcance/Copias_SHA256/) coinciden byte a byte con un ejemplar de la biblioteca técnica.

| Copias archivadas | Ejemplar principal |
|---:|---|
| 3 | [Kalagi · SoC RISC-V y arreglo sistólico](../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf) |
| 1 | [Yıldırım y Öztürk · convoluciones separables](../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf) |
| 1 | [Manor y Greenberg · acelerador TFLM](../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf) |
| 1 | [ProCon-V](../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/Kamaleldin_et_al_2026_ProCon-V.pdf) |

## Cotejo de la bibliografía del Plan TG

De las 25 referencias en las pp. 17–19, **17 tienen un PDF local y 8 quedan pendientes**. El cotejo se hizo por título y autoría. En seis casos se registra una discrepancia de DOI entre el Plan TG y la portada o referencia editorial. [Bibliografía del Plan TG](<../../../TG_Lectures/00_Proyecto_y_Guias/Plan%20TG-26-ii%20%281%29.pdf#page=17>)

| Ref. | Estado | Trabajo y fuente | Nota |
|---:|---|---|---|
| 1 | **PDF LOCAL** | [Shuvo et al. · revisión de inferencia en el borde](../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Revision_aceleracion_inferencia_edge.pdf) | Coincide por título y autoría. |
| 2 | **PDF LOCAL** | [Lin et al. · TinyML, avances y perspectivas](../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/TinyML_avances_y_futuro_2023.pdf) | Coincide por título y autoría. |
| 3 | **[PENDIENTE PDF — solo metadatos]** | [Yahyati et al. · aplicaciones TinyML en salud, educación y transporte](https://doi.org/10.1109/ACCESS.2025.3633575) | Contexto de aplicaciones. |
| 4 | **[PENDIENTE PDF — solo metadatos]** | [Ali et al. · TinyML para lesiones cutáneas](https://doi.org/10.1109/IRASET68627.2026.11538854) | DOI consignado en el plan, ficha editorial por confirmar. |
| 5 | **[PENDIENTE PDF — solo metadatos]** | [Reis · nodo sensor con inferencia local](https://doi.org/10.3390/s26020703) | Contexto de aplicación. |
| 6 | **[PENDIENTE PDF — solo metadatos]** | [Vahdatpour y Zhang · codiseño desde TinyML a LLM](https://arxiv.org/abs/2603.23668) | Contexto de codiseño. |
| 7 | **PDF LOCAL** | [Chen, Emer y Sze · dataflow y eficiencia energética](../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Dataflow_eficiencia_energetica_DNN_2017.pdf) | Coincide por título y autoría. |
| 8 | **PDF LOCAL** | [Sze et al. · tutorial y revisión DNN](../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Tutorial_procesamiento_eficiente_DNN_2017.pdf) | Edición local arXiv:1703.09039v2. El plan cita la publicación de la revista. |
| 9 | **PDF LOCAL** | [Park et al. · Roofline y dataflow](../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf) | DOI de portada 10.1109/ACCESS.2020.3025550. Plan 10.1109/ACCESS.2020.3025041. |
| 10 | **PDF LOCAL** | [Chen, Emer y Sze · Eyeriss ISCA 2016](../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2016_Dataflow_row_stationary.pdf) | Coincide por título y autoría. |
| 11 | **[PENDIENTE PDF — solo metadatos]** | [RISC-V International · informe anual 2025](https://riscv.org/about/annual-report/) | Contexto institucional. |
| 12 | **PDF LOCAL** | [Bringmann et al. · codiseño automatizado Edge AI](../../../TG_Lectures/00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Revision_codiseno_HW_SW_EdgeAI.pdf) | Documento de contexto. |
| 13 | **PDF LOCAL** | [Sabih et al. · RISC-V y DNN dispersas](../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf) | DOI de portada 10.1109/ICFPT64416.2024.11113397. Plan 10.1109/ICFPT62863.2024.10862961. |
| 14 | **PDF LOCAL** | [Garofalo et al. · DARKSIDE](../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf) | Coincide por título y autoría. |
| 15 | **PDF LOCAL** | [Sainz-Estebanez et al. · integración NEORV32](../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf) | DOI de portada 10.1109/DCIS62603.2024.10769177. Plan 10.1109/DCIS62603.2024.10769184. |
| 16 | **PDF LOCAL** | [Giordano et al. · TinyForge](../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/TinyForge_exploracion_diseno_TinyML.pdf) | Coincide por título y autoría. |
| 17 | **PDF LOCAL** | [Yıldırım y Öztürk · convolución separable en RISC-V](../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf) | arXiv:2511.21232v1. |
| 18 | **PDF LOCAL** | [Krishna et al. · RAMAN](../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/RAMAN_acelerador_sparse_TinyML_2024.pdf) | DOI de portada 10.1109/JIOT.2024.3386832. Plan 10.1109/JIOT.2024.3386839. |
| 19 | **PDF LOCAL** | [Fajardo et al. · modelos ligeros para fibrilación auricular](../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Deteccion_fibrilacion_atrial_modelos_ligeros_2025.pdf) | Coincide por título y autoría. |
| 20 | **[PENDIENTE PDF — solo metadatos]** | [González, Villamizar y Fajardo · acelerador CNN UIS](https://revistas.umng.edu.co/index.php/rcin/article/view/4194) | Prioridad como antecedente UIS. DOI editorial 10.18359/rcin.4194. Plan 10.18359/rcin.4170. |
| 21 | **[PENDIENTE PDF — solo metadatos]** | [Duran et al. · microcontrolador RISC-V para sensado](https://ieeexplore.ieee.org/document/9075877) | Antecedente RISC-V/ASIC. DOI 10.1109/CICC48029.2020.9075877. Plan 10.1109/CICC48029.2020.9075902. |
| 22 | **PDF LOCAL** | [Abreo, Espinoza y Fajardo · educación UIS y RVfpga](../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/01_Educacion_UIS_y_RVfpga/UIS_educacion_sistemas_digitales_Espanol.pdf) | Versión española citada por el plan. También hay versión inglesa. |
| 23 | **PDF LOCAL** | [Li · revisión de dataflow y tiling para FPGA](../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Revision_dataflow_tiling_FPGA_EdgeAI_2025.pdf) | arXiv:2505.08992v3. |
| 24 | **[PENDIENTE PDF — solo metadatos]** | [Mordor Intelligence · mercado RISC-V](https://www.mordorintelligence.com/industry-reports/risc-v-tech-market) | Contexto de mercado. |
| 25 | **PDF LOCAL** | [Kalagi et al. · SoC RISC-V con arreglo sistólico](../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf) | La portada también acredita a V. Kiran. |

## Descargas de Consensus y otras guías

La [lista de metadatos pendientes](02_Fichas_tecnicas.md#referencias-pendientes-de-consensus-y-otras-guías) incluye **11 trabajos de Consensus y 3 referencias de las guías y el reporte**. Para el experimento de arquitectura destacan RVCar como comparación en Nexys y Anuradha et al. como caso de integración por AXI-Lite. Borras et al. es una referencia para la validación con cargas TinyML. Estas 14 entradas son adicionales a las 8 del Plan TG.
