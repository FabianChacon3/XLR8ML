# Inventario de PDFs no versionados

La biblioteca original de `TG_Lectures` contiene **74 PDFs** que suman aproximadamente **192 MB** (`191,98 MiB`); **68** son distintos por SHA-256. No se versionan por tamaño y derechos de autor.

Los documentos de `docs/` conservan enlaces relativos a estas rutas. Para abrirlos, adjunta la biblioteca local con `.\tools\attach-pdf-library.ps1 -Source ..\TG_Lectures` desde la raíz del repositorio. El script no modifica Git y `.gitignore` excluye `docs/**/*.pdf`.

Las carpetas `01_` a `05_` contienen únicamente PDFs, por lo que aparecen aquí pero no como carpetas con Markdown.

| Archivo (ruta relativa a `docs/`) | Tamaño (MB) |
| --- | ---: |
| `00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Consensus_Constraint_Matched_RISCV_TinyML_FPGA_Papers.pdf` | 0,2 |
| `00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Revision_codiseno_HW_SW_EdgeAI.pdf` | 0,4 |
| `00_Proyecto_y_Guias/Plan TG-26-ii (1).pdf` | 1,5 |
| `01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf` | 3,0 |
| `01_Anclas_de_Replicacion_FPGA_RISCV/Design_and_FPGA_Implementation_of_CNN_Accelerator_with_RISC-V_for_System-on-Chip.pdf` | 1,1 |
| `01_Anclas_de_Replicacion_FPGA_RISCV/Galetakis_et_al_Compact_RISCV_Low_End_FPGA_EDGE2023.pdf` | 0,4 |
| `01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf` | 3,0 |
| `01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf` | 0,5 |
| `01_Anclas_de_Replicacion_FPGA_RISCV/SynapticCore-X_arXiv_2511.12616v1.pdf` | 4,1 |
| `02_Fundamentos_Dataflow_y_Roofline/Dataflow_eficiencia_energetica_DNN_2017.pdf` | 0,8 |
| `02_Fundamentos_Dataflow_y_Roofline/Dataflow_heterogeneo_multi_DNN.pdf` | 1,2 |
| `02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2016_Dataflow_row_stationary.pdf` | 1,6 |
| `02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2017_Acelerador_reconfigurable.pdf` | 5,2 |
| `02_Fundamentos_Dataflow_y_Roofline/GeMM_im2col_en_linea_2023.pdf` | 4,8 |
| `02_Fundamentos_Dataflow_y_Roofline/Gemmini_exploracion_configuracion_2023.pdf` | 9,6 |
| `02_Fundamentos_Dataflow_y_Roofline/Metricas_procesadores_DNN_TOPS_W.pdf` | 1,7 |
| `02_Fundamentos_Dataflow_y_Roofline/Revision_dataflow_tiling_FPGA_EdgeAI_2025.pdf` | 0,3 |
| `02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf` | 3,6 |
| `02_Fundamentos_Dataflow_y_Roofline/Row_stationary_mejorado_acelerador_CNN_2024.pdf` | 0,5 |
| `02_Fundamentos_Dataflow_y_Roofline/Sabatini_et_al_2026_Offloading_Boundaries_CPU_FPGA.pdf` | 1,7 |
| `02_Fundamentos_Dataflow_y_Roofline/TrIM_movimiento_triangular_CNN_2025.pdf` | 1,8 |
| `02_Fundamentos_Dataflow_y_Roofline/Tutorial_procesamiento_eficiente_DNN_2017.pdf` | 6,8 |
| `02_Fundamentos_Dataflow_y_Roofline/Tutorial-on-DNN-05-DNN-Accelerator-Architectures.pdf` | 8,9 |
| `02_Fundamentos_Dataflow_y_Roofline/Zong_et_al_2026_Fused_Systolic_Array.pdf` | 1,0 |
| `03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf` | 5,4 |
| `03_RISCV_Integracion_y_Runtimes/CFU_Playground_marco_TinyML_FPGA.pdf` | 0,7 |
| `03_RISCV_Integracion_y_Runtimes/Colombo_et_al_2026_Matching_Architecture_to_Workload_arXiv_2611.25947v1.pdf` | 1,8 |
| `03_RISCV_Integracion_y_Runtimes/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf` | 5,7 |
| `03_RISCV_Integracion_y_Runtimes/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf` | 0,8 |
| `03_RISCV_Integracion_y_Runtimes/Extensiones_RISC-V_FPGA_inferencia_edge_2025.pdf` | 0,5 |
| `03_RISCV_Integracion_y_Runtimes/Inference_precision_mixta_RISC-V_2025.pdf` | 3,2 |
| `03_RISCV_Integracion_y_Runtimes/Kalapothas_et_al_2023_Survey_RISCV_ML_Ecosystem.pdf` | 0,6 |
| `03_RISCV_Integracion_y_Runtimes/PULP_NN_Garofalo_et_al.pdf` | 1,3 |
| `03_RISCV_Integracion_y_Runtimes/TensorFlow_Lite_en_RISC-V_extensiones_DNN_2019.pdf` | 0,7 |
| `03_RISCV_Integracion_y_Runtimes/Wang_RINE_RISCV_2026.pdf` | 3,9 |
| `03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf` | 0,8 |
| `04_Optimizaciones_TinyML_y_Modelos/Clasificacion_TinyML_ECG_embebido_2023.pdf` | 3,0 |
| `04_Optimizaciones_TinyML_y_Modelos/CMSA_array_sistolico_multidireccional_CNN.pdf` | 1,9 |
| `04_Optimizaciones_TinyML_y_Modelos/CNN_aproximadas_ASIC_2025.pdf` | 1,6 |
| `04_Optimizaciones_TinyML_y_Modelos/Deteccion_fibrilacion_atrial_modelos_ligeros_2025.pdf` | 0,8 |
| `04_Optimizaciones_TinyML_y_Modelos/HMSA_precision_mixta_FPGA_2025.pdf` | 0,9 |
| `04_Optimizaciones_TinyML_y_Modelos/HWSA_sparsity_pesos_CNN_2025.pdf` | 2,2 |
| `04_Optimizaciones_TinyML_y_Modelos/MobileNets_CNN_moviles_eficientes.pdf` | 0,9 |
| `04_Optimizaciones_TinyML_y_Modelos/Precision_mixta_TinyML_FPGA_2024.pdf` | 0,9 |
| `04_Optimizaciones_TinyML_y_Modelos/R2T_TinyML_aceleracion_reconfigurable_FPGA_SoC.pdf` | 1,2 |
| `04_Optimizaciones_TinyML_y_Modelos/RAMAN_acelerador_sparse_TinyML_2024.pdf` | 2,5 |
| `04_Optimizaciones_TinyML_y_Modelos/Revision_aceleracion_inferencia_edge.pdf` | 7,5 |
| `04_Optimizaciones_TinyML_y_Modelos/Revision_estado_y_perspectivas_TinyML_2022.pdf` | 3,3 |
| `04_Optimizaciones_TinyML_y_Modelos/Shanker_Teo_2026_Integer_Intelligence.pdf` | 1,5 |
| `04_Optimizaciones_TinyML_y_Modelos/Sparse_Periodic_Systolic_Dataflow_2022.pdf` | 0,9 |
| `04_Optimizaciones_TinyML_y_Modelos/TinyML_avances_y_futuro_2023.pdf` | 9,0 |
| `05_Referencia_ASIC_y_FPGA_Gama_Alta/Consideraciones_DNN_procesamiento_en_memoria.pdf` | 0,4 |
| `05_Referencia_ASIC_y_FPGA_Gama_Alta/Dataflow_FPGA_senales_edge.pdf` | 1,8 |
| `05_Referencia_ASIC_y_FPGA_Gama_Alta/iMCU_computo_en_memoria_TinyML_2024.pdf` | 2,0 |
| `05_Referencia_ASIC_y_FPGA_Gama_Alta/Kamaleldin_et_al_2026_ProCon-V.pdf` | 4,1 |
| `05_Referencia_ASIC_y_FPGA_Gama_Alta/NN2FPGA_optimizacion_CNN_FPGA_2025.pdf` | 1,4 |
| `05_Referencia_ASIC_y_FPGA_Gama_Alta/TinyForge_exploracion_diseno_TinyML.pdf` | 6,7 |
| `99_Archivo_Fuera_de_Alcance/01_Educacion_UIS_y_RVfpga/UIS_educacion_sistemas_digitales_English.pdf` | 0,2 |
| `99_Archivo_Fuera_de_Alcance/01_Educacion_UIS_y_RVfpga/UIS_educacion_sistemas_digitales_Espanol.pdf` | 0,1 |
| `99_Archivo_Fuera_de_Alcance/02_Seguridad_y_SoC/FPGA_a_eASICs_ofuscacion_tradeoffs.pdf` | 0,4 |
| `99_Archivo_Fuera_de_Alcance/02_Seguridad_y_SoC/TrustSoC_presentacion_SoC_heterogeneo_seguro.pdf` | 3,1 |
| `99_Archivo_Fuera_de_Alcance/03_RTL_Temporizacion_y_Flujo_Fisico/Cierre_temporal_FPGA_ASIC.pdf` | 0,8 |
| `99_Archivo_Fuera_de_Alcance/03_RTL_Temporizacion_y_Flujo_Fisico/Flujo_fisico_digital_SOC_Encounter_presentacion.pdf` | 1,1 |
| `99_Archivo_Fuera_de_Alcance/03_RTL_Temporizacion_y_Flujo_Fisico/IEEE_1364-2005_estandar_Verilog.pdf` | 6,2 |
| `99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Acelerador_FPGA_redes_spiking.pdf` | 1,4 |
| `99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Redwood_diseno_acelerador_AI.pdf` | 3,7 |
| `99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Revision_CNN_transformers_tumor_cerebral.pdf` | 5,2 |
| `99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Transformers_precision_mixta_Hessian_FPGA_2025.pdf` | 4,5 |
| `99_Archivo_Fuera_de_Alcance/Copias_SHA256/2511.21232v1.pdf` | 3,0 |
| `99_Archivo_Fuera_de_Alcance/Copias_SHA256/Custom_Hardware_Inference_Accelerator_for_TensorFlow_Lite_for_Microcontrollers.pdf` | 5,4 |
| `99_Archivo_Fuera_de_Alcance/Copias_SHA256/FPGA systolic array accelerator for edge AI .pdf` | 3,0 |
| `99_Archivo_Fuera_de_Alcance/Copias_SHA256/ProCon-V_A_Programmable_Tightly_Coupled_Convolution_Accelerator_Based_on_RISC-V_Custom_Instructions_for_Edge_Devices (1).pdf` | 4,1 |
| `99_Archivo_Fuera_de_Alcance/Copias_SHA256/s44163-026-02003-7 (1).pdf` | 3,0 |
| `99_Archivo_Fuera_de_Alcance/Copias_SHA256/s44163-026-02003-7 (2).pdf` | 3,0 |

Las copias de `Copias_SHA256/` repiten trabajos ya listados por su nombre original. El catálogo completo con fichas y localizadores está en [`00_Proyecto_y_Guias/01_Catalogo_de_lecturas.md`](00_Proyecto_y_Guias/01_Catalogo_de_lecturas.md) y [`00_Proyecto_y_Guias/02_Fichas_tecnicas.md`](00_Proyecto_y_Guias/02_Fichas_tecnicas.md).
