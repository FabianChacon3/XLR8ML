# Log de reorganización de XLR8ML

La Fase 2 trasladó **79 archivos**, incluidos 71 PDFs, 5 Markdown, 1 CSV y 2 accesos directos. Todos los PDFs dieron el mismo SHA-256 antes y después del movimiento. Las seis copias idénticas se conservaron con su nombre original en el archivo de copias. El CSV se trasladó tras liberarse el bloqueo que impedía moverlo. Su SHA-256 coincidió con el de origen. Las carpetas anteriores se retiraron cuando quedaron vacías.

La propuesta de [Fase 1](Auditoria_Fase_1_XLR8ML.md) recibió dos ajustes. Shanker y Teo se incorporó tras verificar la portada y DOI del PDF nuevo. RAMAN pasó por el destino 05 inicialmente propuesto y quedó en 04 al confirmar que su evaluación es en la FPGA Efinix Ti60, con énfasis en sparsity. El registro conserva el destino intermedio. Los Markdown de contexto se actualizaron después de trasladarlos para reubicar enlaces y corregir identificadores. El Plan TG oficial sigue pendiente.

## Origen y destino de los archivos

Rutas relativas a la raíz del espacio de trabajo. La tercera columna contiene el SHA-256 verificado para PDFs y el enlace vigente para los demás archivos.

| Ruta anterior | Ruta nueva | SHA-256 del PDF o enlace |
|---|---|---|
| `00_Guia_del_proyecto/Clasificacion_estado_del_arte.md` | `00_Proyecto_y_Guias/Clasificacion_estado_del_arte.md` | [Clasificacion_estado_del_arte.md](<../Notas_y_analisis/Clasificacion_estado_del_arte.md>) |
| `00_Guia_del_proyecto/Estado_del_arte.md` | `00_Proyecto_y_Guias/Estado_del_arte.md` | [Estado_del_arte.md](<../Notas_y_analisis/Estado_del_arte.md>) |
| `00_Guia_del_proyecto/Plan_de_lectura_XLR8ML.md` | `00_Proyecto_y_Guias/Plan_de_lectura_XLR8ML.md` | [Plan_de_lectura_XLR8ML.md](<../Notas_y_analisis/Plan_de_lectura_XLR8ML.md>) |
| `00_Indice_y_clasificacion.md` | `00_Proyecto_y_Guias/00_Indice_y_clasificacion.md` | [00_Indice_y_clasificacion.md](<../Notas_y_analisis/00_Indice_y_clasificacion.md>) |
| `04_Metodologia_y_evaluacion/Revision_codiseno_HW_SW_EdgeAI.pdf` | `00_Proyecto_y_Guias/Revision_codiseno_HW_SW_EdgeAI.pdf` | `7925502d2597a8b43b66b2c36b9258c61424e704d846ae8c3fdd6f7031a3df9a` |
| `Consesus_organizar y leer/I_am_looking_for_recent_reproducible_peer-reviewe.pdf` | `00_Proyecto_y_Guias/Consensus_Constraint_Matched_RISCV_TinyML_FPGA_Papers.pdf` | `cd14546830156bd40ae72f0d5886d3d9979627b2413b65e549f42b7192bbc0e2` |
| `Consesus_organizar y leer/Papers.csv` | `00_Proyecto_y_Guias/Papers.csv` | [Papers.csv](<../../../00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Papers.csv>) |
| `Estudio.md` | `00_Proyecto_y_Guias/Bitacora_y_Guia_Estado_del_Arte_XLR8ML.md` | [Bitacora_y_Guia_Estado_del_Arte_XLR8ML.md](<../Notas_y_analisis/Bitacora_y_Guia_Estado_del_Arte_XLR8ML.md>) |
| `03_RISC-V_y_codiseno/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf` | `01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf` | `305b89a19a4dc26483488d90c370c990be0f890419aa6836e07d40b24bd2f80e` |
| `Consesus_organizar y leer/2511.12616v1.pdf` | `01_Anclas_de_Replicacion_FPGA_RISCV/SynapticCore-X_arXiv_2511.12616v1.pdf` | `8982560495a74bf23cd41eb6deeafed38778b9a62495c4dd422cda9fcda7587a` |
| `Consesus_organizar y leer/28_CircuitsSystems_EDGE_2023_Design-and-implementation-of-a-compact-RISC-V-based-Machine-Learning-accelerator-on-Low-End-FPGA.pdf` | `01_Anclas_de_Replicacion_FPGA_RISCV/Galetakis_et_al_Compact_RISCV_Low_End_FPGA_EDGE2023.pdf` | `a15ab42967a5a8336aadee8e786da9b8a804ed1c52a1cd16b39def6500947eea` |
| `Consesus_organizar y leer/Design_and_FPGA_Implementation_of_CNN_Accelerator_with_RISC-V_for_System-on-Chip.pdf` | `01_Anclas_de_Replicacion_FPGA_RISCV/Design_and_FPGA_Implementation_of_CNN_Accelerator_with_RISC-V_for_System-on-Chip.pdf` | `413075fbbdd5d37a7554d1a1da80e22610b69eacf5b0b0642fe2821e0c2758b0` |
| `Consesus_organizar y leer/Hardware_coprocessor_integration_with_NEORV32_characterization_for_efficient_implementation_of_RISC-V-based_AI_SoCs.pdf` | `01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf` | `a540e118d81450a5a3c628be7975bcd66c09f3875b16f4d8ce6e313dc2319a96` |
| `Consesus_organizar y leer/s44163-026-02003-7.pdf` | `01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf` | `ef5530a0342aea1f49a06cffc0214a3afe1e3e9dc23a85a83e429f76218fc06a` |
| `01_Fundamentos_y_dataflow/Dataflow_eficiencia_energetica_DNN_2017.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Dataflow_eficiencia_energetica_DNN_2017.pdf` | `c69864da1f774bedcba403da20b25fef65e49d8de35936b59f7ddc055e8d7cfa` |
| `01_Fundamentos_y_dataflow/Eyeriss_2016_Dataflow_row_stationary.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2016_Dataflow_row_stationary.pdf` | `6e7c2699c779f6c3ea7c7c7f32aba5c525aeea25508b7a170b1aeee4a44439b0` |
| `01_Fundamentos_y_dataflow/Eyeriss_2017_Acelerador_reconfigurable.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2017_Acelerador_reconfigurable.pdf` | `352a1358b6dfd001cb1201320020df970992063298c5f9c81a7762bf31275b9d` |
| `01_Fundamentos_y_dataflow/GeMM_im2col_en_linea_2023.pdf` | `02_Fundamentos_Dataflow_y_Roofline/GeMM_im2col_en_linea_2023.pdf` | `8a9592ffc9bf0580606c63387610cbd12633f5384120fd28ffe55a2643459354` |
| `01_Fundamentos_y_dataflow/Row_stationary_mejorado_acelerador_CNN_2024.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Row_stationary_mejorado_acelerador_CNN_2024.pdf` | `3e2a453003e7645c26dab4ea30ecdbb053259961867b1e2d7eb74965fdfb0693` |
| `01_Fundamentos_y_dataflow/TrIM_movimiento_triangular_CNN_2025.pdf` | `02_Fundamentos_Dataflow_y_Roofline/TrIM_movimiento_triangular_CNN_2025.pdf` | `29c8bd5dc5e546337cbf856d21643335cf475566e23102425918d88d085cdcdd` |
| `01_Fundamentos_y_dataflow/Tutorial_procesamiento_eficiente_DNN_2017.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Tutorial_procesamiento_eficiente_DNN_2017.pdf` | `7fec5fbc2f1064f51b5bfdaf6adb6973ae25ac908e2282e69925ad8b87a170be` |
| `04_Metodologia_y_evaluacion/Gemmini_exploracion_configuracion_2023.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Gemmini_exploracion_configuracion_2023.pdf` | `06e2a50860ce4d8b6d4a88654af9da3b63e07b047a512762c9af0cdf3778149d` |
| `04_Metodologia_y_evaluacion/Metricas_procesadores_DNN_TOPS_W.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Metricas_procesadores_DNN_TOPS_W.pdf` | `955f95ff152c82868f95a4aee997e244c92ad17c525399dbd57e0b29f4fd39ed` |
| `04_Metodologia_y_evaluacion/Revision_dataflow_tiling_FPGA_EdgeAI_2025.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Revision_dataflow_tiling_FPGA_EdgeAI_2025.pdf` | `2c7fd877e9381c2615b4828957cb907a5767f85ad7efae516b4046fd14adabc7` |
| `04_Metodologia_y_evaluacion/Roofline_exploracion_dataflow_CNN_2020.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf` | `98554e471cdc0238d80b6d43de81cba7c03c163b881985a2f49526905995824e` |
| `05_Arquitecturas_flexibles/Dataflow_heterogeneo_multi_DNN.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Dataflow_heterogeneo_multi_DNN.pdf` | `a185556ab7532147088565cf5c092405567309173fd9f95443c21e2ccbddf72a` |
| `Accelerator for Heterogeneous Computing Based on a Fused.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Zong_et_al_2026_Fused_Systolic_Array.pdf` | `a993d0b252169ecb725d605bfd4f8a2af0e54b99e37fbbda2f52c8c46bee9fa0` |
| `Tutorial-on-DNN-05-DNN-Accelerator-Architectures.pdf` | `02_Fundamentos_Dataflow_y_Roofline/Tutorial-on-DNN-05-DNN-Accelerator-Architectures.pdf` | `59c0ab4e56c33f54266f0868e5d40e1dcbb63fe64ffc869983f1c0a691a573d6` |
| `03_RISC-V_y_codiseno/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf` | `03_RISCV_Integracion_y_Runtimes/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf` | `76d3487d9375dadb6831a4cb647c1d9f83585fc57f7a421939d190e20b606b76` |
| `03_RISC-V_y_codiseno/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf` | `03_RISCV_Integracion_y_Runtimes/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf` | `1276870cbfdd73ddb7732c9a583fda3fddf397046d8fac3345e3d5f2f1aac90c` |
| `03_RISC-V_y_codiseno/Extensiones_RISC-V_FPGA_inferencia_edge_2025.pdf` | `03_RISCV_Integracion_y_Runtimes/Extensiones_RISC-V_FPGA_inferencia_edge_2025.pdf` | `15d90775b85f07777c65aaed42981680ea895ddf9928487b64e2baf485b032b2` |
| `03_RISC-V_y_codiseno/Inference_precision_mixta_RISC-V_2025.pdf` | `03_RISCV_Integracion_y_Runtimes/Inference_precision_mixta_RISC-V_2025.pdf` | `595cc011d4937adc8b32331b850ef664319b2837bb7b7c768918a384f42d0193` |
| `03_RISC-V_y_codiseno/TensorFlow_Lite_en_RISC-V_extensiones_DNN_2019.pdf` | `03_RISCV_Integracion_y_Runtimes/TensorFlow_Lite_en_RISC-V_extensiones_DNN_2019.pdf` | `9120555a168f65673a96a7bd55d1aea550e899b8cc88003a72e0e8ea82a05e69` |
| `04_Metodologia_y_evaluacion/Acelerador_hardware_TFLM.pdf` | `03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf` | `ab6c799e8abbf6a848b860ba99e54130ee3377327895b936b0aaa350cdc973d7` |
| `04_Metodologia_y_evaluacion/CFU_Playground_marco_TinyML_FPGA.pdf` | `03_RISCV_Integracion_y_Runtimes/CFU_Playground_marco_TinyML_FPGA.pdf` | `0fe49504b0956acec8a2c8819016d87a79e1dac3e9c163830dc340b4a205a39e` |
| `04_Metodologia_y_evaluacion/Enlaces/CFU_Playground_TinyML_Talk.url` | `03_RISCV_Integracion_y_Runtimes/Enlaces/CFU_Playground_TinyML_Talk.url` | [CFU_Playground_TinyML_Talk.url](<../../../03_RISCV_Integracion_y_Runtimes/Enlaces/CFU_Playground_TinyML_Talk.url>) |
| `04_Metodologia_y_evaluacion/Enlaces/CFU_Playground_video.url` | `03_RISCV_Integracion_y_Runtimes/Enlaces/CFU_Playground_video.url` | [CFU_Playground_video.url](<../../../03_RISCV_Integracion_y_Runtimes/Enlaces/CFU_Playground_video.url>) |
| `Consesus_organizar y leer/2610.01867v1.pdf` | `03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf` | `124bae70af06bbe95887fef36c0af980c72ea6f2e995a9c69fc6b6e9a985b0a8` |
| `Consesus_organizar y leer/Design of a neural network inference engine based on RISC-V architecture.pdf` | `03_RISCV_Integracion_y_Runtimes/Wang_RINE_RISCV_2026.pdf` | `af0fb9c34b6fcf586247baebe6426f2f4bd05ed402cf013a9d28673ff09c80af` |
| `Consesus_organizar y leer/information-14-00064-v2.pdf` | `03_RISCV_Integracion_y_Runtimes/Kalapothas_et_al_2023_Survey_RISCV_ML_Ecosystem.pdf` | `6569fffaf3c17233135689596c746d1389949fd7ce4b203f54632db222b90488` |
| `Pulp-NN-accelerating.pdf` | `03_RISCV_Integracion_y_Runtimes/PULP_NN_Garofalo_et_al.pdf` | `fadfdb16f0c47dfda985e3e43b9eb78db12b6cf0011679179403929b2854c84f` |
| `02_Sparsity_y_precision/CNN_aproximadas_FPGA_2025.pdf` | `04_Optimizaciones_TinyML_y_Modelos/CNN_aproximadas_ASIC_2025.pdf` | `22632f2972fbee1b3c4bb6a56058d26315eb42a1dc311c37a25670bb983da32a` |
| `02_Sparsity_y_precision/HMSA_precision_mixta_FPGA_2025.pdf` | `04_Optimizaciones_TinyML_y_Modelos/HMSA_precision_mixta_FPGA_2025.pdf` | `9d4729e9229786d64b61b5dba68fa482ab4a7c624febf052a7f221384bd2e76e` |
| `02_Sparsity_y_precision/HWSA_sparsity_pesos_CNN_2025.pdf` | `04_Optimizaciones_TinyML_y_Modelos/HWSA_sparsity_pesos_CNN_2025.pdf` | `d263ea7100b5348c8ad74b495d815f35b35b33d2d23cd6b881fd7954105ed8ff` |
| `02_Sparsity_y_precision/Precision_mixta_TinyML_FPGA_2024.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Precision_mixta_TinyML_FPGA_2024.pdf` | `6757b75a73381291079f3e62fef2314a467e49fc9c52401d77808ee3088180fd` |
| `02_Sparsity_y_precision/Sparse_Periodic_Systolic_Dataflow_2022.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Sparse_Periodic_Systolic_Dataflow_2022.pdf` | `7f3964a44cfd172902de69a4ea535a99ac762d02f4faa4bd03d06f736f54fdca` |
| `05_Arquitecturas_flexibles/CMSA_array_sistolico_multidireccional_CNN.pdf` | `04_Optimizaciones_TinyML_y_Modelos/CMSA_array_sistolico_multidireccional_CNN.pdf` | `866b9ffe3e77e8d4581b3ae821616668d6fe5117f7b276818c21c50b9796a2bf` |
| `05_Arquitecturas_flexibles/R2T_TinyML_aceleracion_reconfigurable_FPGA_SoC.pdf` | `04_Optimizaciones_TinyML_y_Modelos/R2T_TinyML_aceleracion_reconfigurable_FPGA_SoC.pdf` | `7f049ebce9ae0c4731a4107d0b0fc8991966c3945401bdb1e282cf29e7800a84` |
| `06_TinyML_y_modelos/Clasificacion_TinyML_ECG_embebido_2023.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Clasificacion_TinyML_ECG_embebido_2023.pdf` | `b6726c617c196d270275c89c68a0acd782255fe056ad1bd7e601a26d36701056` |
| `06_TinyML_y_modelos/Deteccion_fibrilacion_atrial_modelos_ligeros_2025.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Deteccion_fibrilacion_atrial_modelos_ligeros_2025.pdf` | `0cfdaf1f27d397c126a2303aa4005d43cc683f813954809c3f2f3f83fe5599be` |
| `06_TinyML_y_modelos/MobileNets_CNN_moviles_eficientes.pdf` | `04_Optimizaciones_TinyML_y_Modelos/MobileNets_CNN_moviles_eficientes.pdf` | `9fd87b02ecc96c1ecf2b8c2166faf969a2acb187ab3e1e9333b26d226387ff55` |
| `06_TinyML_y_modelos/Revision_aceleracion_inferencia_edge.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Revision_aceleracion_inferencia_edge.pdf` | `621cac44a8997b02bab0ce586b2148da914304b136937bead8f2f4cd80cc02af` |
| `06_TinyML_y_modelos/Revision_estado_y_perspectivas_TinyML_2022.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Revision_estado_y_perspectivas_TinyML_2022.pdf` | `3294dab0fa91d3f078f662d85c6b823c394db413114d3feeee69627193e5b9d3` |
| `06_TinyML_y_modelos/TinyML_avances_y_futuro_2023.pdf` | `04_Optimizaciones_TinyML_y_Modelos/TinyML_avances_y_futuro_2023.pdf` | `719e9af8a16a6e4c8a216304e0f3ebb7627c27103090f6d06144a17f5d47788d` |
| `01_Fundamentos_y_dataflow/Dataflow_FPGA_senales_edge.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/Dataflow_FPGA_senales_edge.pdf` | `e34ec68bd4df20d4f35879c1a12371b8dea1ffe9f7d8bef5169608380556a64c` |
| `02_Sparsity_y_precision/RAMAN_acelerador_sparse_TinyML_2024.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/RAMAN_acelerador_sparse_TinyML_2024.pdf` → `04_Optimizaciones_TinyML_y_Modelos/RAMAN_acelerador_sparse_TinyML_2024.pdf` | `a84730d57891c87accef239737e9b4b2360f8b551d298b875e15c5acd4423af9` |
| `04_Metodologia_y_evaluacion/NN2FPGA_optimizacion_CNN_FPGA_2024.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/NN2FPGA_optimizacion_CNN_FPGA_2025.pdf` | `750e192d243ed80c823e3ff8bee036ee6e730d32d144f6c9f9ac52c2f177f642` |
| `04_Metodologia_y_evaluacion/TinyForge_exploracion_diseno_TinyML.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/TinyForge_exploracion_diseno_TinyML.pdf` | `3c312749ca4548d90a651f8484f0555de02340ebf3b61be6243751dd356a6a61` |
| `07_Arquitecturas_y_sistemas/Consideraciones_DNN_procesamiento_en_memoria.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/Consideraciones_DNN_procesamiento_en_memoria.pdf` | `9d4175b3278b37f3a6b4efb409515ca49132048f8947514924ec03192b69543f` |
| `07_Arquitecturas_y_sistemas/iMCU_computo_en_memoria_TinyML_2024.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/iMCU_computo_en_memoria_TinyML_2024.pdf` | `55d46f7c6c064404d1723730d2947fe939456bfd1a45ca70be6b559176ad8de7` |
| `Consesus_organizar y leer/ProCon-V_A_Programmable_Tightly_Coupled_Convolution_Accelerator_Based_on_RISC-V_Custom_Instructions_for_Edge_Devices.pdf` | `05_Referencia_ASIC_y_FPGA_Gama_Alta/Kamaleldin_et_al_2026_ProCon-V.pdf` | `bf58e4a0fe8a0da6b7ab6f5fefc157452589e3f9485f25be4c76256142cd7edb` |
| `02_Sparsity_y_precision/Transformers_precision_mixta_Hessian_FPGA_2025.pdf` | `99_Archivo_Fuera_de_Alcance/Transformers_precision_mixta_Hessian_FPGA_2025.pdf` | `c7fe8dd4a64bd25b61191690c79f5649fe4df7b82dc0dfad8dde36af50eac0dd` |
| `06_TinyML_y_modelos/Acelerador_FPGA_redes_spiking.pdf` | `99_Archivo_Fuera_de_Alcance/Acelerador_FPGA_redes_spiking.pdf` | `ed950ee371837942d2fdaaa974f7494baaad88dd62f0ddee816774cefd322883` |
| `06_TinyML_y_modelos/Revision_CNN_transformers_tumor_cerebral.pdf` | `99_Archivo_Fuera_de_Alcance/Revision_CNN_transformers_tumor_cerebral.pdf` | `5883777e12a854ae1871f71aecb418c6777582322201e5908d72739b656997e3` |
| `07_Arquitecturas_y_sistemas/Redwood_diseno_acelerador_AI.pdf` | `99_Archivo_Fuera_de_Alcance/Redwood_diseno_acelerador_AI.pdf` | `d9d9be02920d81418320c1aac4b26e51bfa5d3da7b6c71c42b216e20be2810ed` |
| `08_Diseno_digital_y_timing/Cierre_temporal_FPGA_ASIC.pdf` | `99_Archivo_Fuera_de_Alcance/Cierre_temporal_FPGA_ASIC.pdf` | `c0091667fc7e5793aa50a134f3c6451e57872a81ded919acad52fabb82d5642a` |
| `08_Diseno_digital_y_timing/Flujo_fisico_digital_SOC_Encounter_presentacion.pdf` | `99_Archivo_Fuera_de_Alcance/Flujo_fisico_digital_SOC_Encounter_presentacion.pdf` | `9f5b6c5ff1c6c05da35fae88bd4129fadd3636bc28b7602954df001f2d7d34ab` |
| `08_Diseno_digital_y_timing/IEEE_1364-2005_estandar_Verilog.pdf` | `99_Archivo_Fuera_de_Alcance/IEEE_1364-2005_estandar_Verilog.pdf` | `59e1e566936aa4b6596855fa1cb1fc474bba47b836313b2464a3b77c07832867` |
| `09_Educacion_digital_UIS/UIS_educacion_sistemas_digitales_English.pdf` | `99_Archivo_Fuera_de_Alcance/UIS_educacion_sistemas_digitales_English.pdf` | `1114c5e4ed794cd17c575f1247e32c1657a6545d94a2d516858290b595016feb` |
| `09_Educacion_digital_UIS/UIS_educacion_sistemas_digitales_Espanol.pdf` | `99_Archivo_Fuera_de_Alcance/UIS_educacion_sistemas_digitales_Espanol.pdf` | `23aaa518bf0e0a404a2c45ca3dfc536276dc758e152eb60e273688250cb083be` |
| `10_Seguridad_y_SoC/FPGA_a_eASICs_ofuscacion_tradeoffs.pdf` | `99_Archivo_Fuera_de_Alcance/FPGA_a_eASICs_ofuscacion_tradeoffs.pdf` | `3b93726443044294ef4be86155f85e74d1bae94a369a8065f94ffd142af4d4ab` |
| `10_Seguridad_y_SoC/TrustSoC_presentacion_SoC_heterogeneo_seguro.pdf` | `99_Archivo_Fuera_de_Alcance/TrustSoC_presentacion_SoC_heterogeneo_seguro.pdf` | `64eb4ca32b3aeaf0751bd717766f22763ecb62a7cc9dde777fe1c4704098b6d6` |
| `Consesus_organizar y leer/2511.21232v1.pdf` | `99_Archivo_Fuera_de_Alcance/Copias_SHA256/2511.21232v1.pdf` | `305b89a19a4dc26483488d90c370c990be0f890419aa6836e07d40b24bd2f80e` |
| `Consesus_organizar y leer/Custom_Hardware_Inference_Accelerator_for_TensorFlow_Lite_for_Microcontrollers.pdf` | `99_Archivo_Fuera_de_Alcance/Copias_SHA256/Custom_Hardware_Inference_Accelerator_for_TensorFlow_Lite_for_Microcontrollers.pdf` | `ab6c799e8abbf6a848b860ba99e54130ee3377327895b936b0aaa350cdc973d7` |
| `Consesus_organizar y leer/ProCon-V_A_Programmable_Tightly_Coupled_Convolution_Accelerator_Based_on_RISC-V_Custom_Instructions_for_Edge_Devices (1).pdf` | `99_Archivo_Fuera_de_Alcance/Copias_SHA256/ProCon-V_A_Programmable_Tightly_Coupled_Convolution_Accelerator_Based_on_RISC-V_Custom_Instructions_for_Edge_Devices (1).pdf` | `bf58e4a0fe8a0da6b7ab6f5fefc157452589e3f9485f25be4c76256142cd7edb` |
| `Consesus_organizar y leer/s44163-026-02003-7 (1).pdf` | `99_Archivo_Fuera_de_Alcance/Copias_SHA256/s44163-026-02003-7 (1).pdf` | `ef5530a0342aea1f49a06cffc0214a3afe1e3e9dc23a85a83e429f76218fc06a` |
| `Consesus_organizar y leer/s44163-026-02003-7 (2).pdf` | `99_Archivo_Fuera_de_Alcance/Copias_SHA256/s44163-026-02003-7 (2).pdf` | `ef5530a0342aea1f49a06cffc0214a3afe1e3e9dc23a85a83e429f76218fc06a` |
| `FPGA systolic array accelerator for edge AI .pdf` | `99_Archivo_Fuera_de_Alcance/Copias_SHA256/FPGA systolic array accelerator for edge AI .pdf` | `ef5530a0342aea1f49a06cffc0214a3afe1e3e9dc23a85a83e429f76218fc06a` |
| `Consesus_organizar y leer/electronics-15-01117-v2.pdf` | `04_Optimizaciones_TinyML_y_Modelos/Shanker_Teo_2026_Integer_Intelligence.pdf` | `8493c6c558f5998e22fa7e4d4a1c93246934914980e1c710a8330b2ae3dba9de` |

## PDFs pendientes por descargar

Cada entrada tiene estado **[PENDIENTE PDF — solo metadatos]**. Los números corresponden a las filas de datos de `Papers.csv`. La relación de fuentes complementarias viene de las guías de lectura y del reporte. [Fichas bibliográficas](../Fichas_por_paper/00_Referencias_pendientes.md)

| Fila | Prioridad | Trabajo | Motivo | DOI o fuente |
|---:|---|---|---|---|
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

| Prioridad | Trabajo | Evidencia y enlace |
|---|---|---|
| Media | **[PENDIENTE PDF — solo metadatos]** Shang et al. (2024), *An algorithm/hardware co-optimized method to accelerate CNNs with compressed convolutional weights on FPGA* | La clasificación, el plan de lectura y la lista previa lo incluyen por compresión de pesos. [Wiley · DOI 10.1002/cpe.8011](https://onlinelibrary.wiley.com/doi/10.1002/cpe.8011) |
| Baja | **[PENDIENTE PDF — solo metadatos]** Kalay y Öztürk (2026), *Dataflow-Reconfigurable CNN Accelerator Design* | Lectura opcional en `Estado_del_arte.md` y el plan de lectura. [Ficha de Sabancı University · DOI 10.1109/MM.2026.3671071](https://research.sabanciuniv.edu/id/eprint/53850/) |
| Baja | **[PENDIENTE PDF — solo metadatos]** *SPEED: A Scalable RISC-V Vector Processor Enabling Efficient Multi-Precision DNN Inference* | Mención por nombre en Consensus, p. 3, sin entrada independiente en la lista de 21. El preprint se identificó por el nombre SPEED. [arXiv:2409.14017](https://arxiv.org/abs/2409.14017) |

**Plan oficial de XLR8ML.** `Plan TG-26-ii (1).pdf` no se identificó en la biblioteca. Su destino previsto es `00_Proyecto_y_Guias/Plan TG-26-ii (1).pdf`. La bibliografía y las secciones 6.1–6.6 quedan por cotejar en cuanto se incorpore el original.

## Organización para lectura y ejecución

El [Plan TG oficial](<../../../00_Proyecto_y_Guias/Plan TG-26-ii (1).pdf>) se incorporó después de la Fase 2. El [catálogo](../../../00_Proyecto_y_Guias/01_Catalogo_de_lecturas.md) recoge el cotejo vigente de sus 25 referencias. Los conteos de la Fase 2 arriba describen ese momento de la biblioteca.

| Ruta anterior | Ruta actual |
|---|---|
| `Plan TG-26-ii (1).pdf` | `00_Proyecto_y_Guias/Plan TG-26-ii (1).pdf` |
| `00_Proyecto_y_Guias/00_Indice_maestro.md` | `00_Proyecto_y_Guias/01_Catalogo_de_lecturas.md` |
| `Auditoria_Fase_1_XLR8ML.md` | `00_Proyecto_y_Guias/Material_de_consulta/Registros/Auditoria_Fase_1_XLR8ML.md` |
| `00_Proyecto_y_Guias/00_Log_reorganizacion.md` | `00_Proyecto_y_Guias/Material_de_consulta/Registros/00_Log_reorganizacion.md` |
| `00_Proyecto_y_Guias/00_Indice_y_clasificacion.md` | `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/00_Indice_y_clasificacion.md` |
| `00_Proyecto_y_Guias/01_Super_Resumen_Arquitecturas_XLR8ML.md` | `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/01_Super_Resumen_Arquitecturas_XLR8ML.md` |
| `00_Proyecto_y_Guias/02_Decision_Replicacion_y_Exploracion_XLR8ML.md` | `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/02_Decision_Replicacion_y_Exploracion_XLR8ML.md` |
| `00_Proyecto_y_Guias/Bitacora_y_Guia_Estado_del_Arte_XLR8ML.md` | `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/Bitacora_y_Guia_Estado_del_Arte_XLR8ML.md` |
| `00_Proyecto_y_Guias/Clasificacion_estado_del_arte.md` | `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/Clasificacion_estado_del_arte.md` |
| `00_Proyecto_y_Guias/Estado_del_arte.md` | `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/Estado_del_arte.md` |
| `00_Proyecto_y_Guias/Plan_de_lectura_XLR8ML.md` | `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/Plan_de_lectura_XLR8ML.md` |
| `docs/fichas/00_Referencias_pendientes.md` | `00_Proyecto_y_Guias/Material_de_consulta/Fichas_por_paper/00_Referencias_pendientes.md` |
| `docs/fichas/01_Anclas_FPGA_RISCV.md` | `00_Proyecto_y_Guias/Material_de_consulta/Fichas_por_paper/01_Anclas_FPGA_RISCV.md` |
| `docs/fichas/02_Dataflow_y_Roofline.md` | `00_Proyecto_y_Guias/Material_de_consulta/Fichas_por_paper/02_Dataflow_y_Roofline.md` |
| `docs/fichas/03_Integracion_RISCV_y_Runtimes.md` | `00_Proyecto_y_Guias/Material_de_consulta/Fichas_por_paper/03_Integracion_RISCV_y_Runtimes.md` |
| `docs/fichas/04_Optimizaciones_TinyML_y_Modelos.md` | `00_Proyecto_y_Guias/Material_de_consulta/Fichas_por_paper/04_Optimizaciones_TinyML_y_Modelos.md` |
| `docs/fichas/05_ASIC_y_FPGA_Gama_Alta.md` | `00_Proyecto_y_Guias/Material_de_consulta/Fichas_por_paper/05_ASIC_y_FPGA_Gama_Alta.md` |
| `00_Proyecto_y_Guias/Papers.csv` | `00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Papers.csv` |
| `00_Proyecto_y_Guias/Consensus_Constraint_Matched_RISCV_TinyML_FPGA_Papers.pdf` | `00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Consensus_Constraint_Matched_RISCV_TinyML_FPGA_Papers.pdf` |
| `00_Proyecto_y_Guias/Revision_codiseno_HW_SW_EdgeAI.pdf` | `00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Revision_codiseno_HW_SW_EdgeAI.pdf` |
| `99_Archivo_Fuera_de_Alcance/UIS_educacion_sistemas_digitales_Espanol.pdf` | `99_Archivo_Fuera_de_Alcance/01_Educacion_UIS_y_RVfpga/UIS_educacion_sistemas_digitales_Espanol.pdf` |
| `99_Archivo_Fuera_de_Alcance/UIS_educacion_sistemas_digitales_English.pdf` | `99_Archivo_Fuera_de_Alcance/01_Educacion_UIS_y_RVfpga/UIS_educacion_sistemas_digitales_English.pdf` |
| `99_Archivo_Fuera_de_Alcance/TrustSoC_presentacion_SoC_heterogeneo_seguro.pdf` | `99_Archivo_Fuera_de_Alcance/02_Seguridad_y_SoC/TrustSoC_presentacion_SoC_heterogeneo_seguro.pdf` |
| `99_Archivo_Fuera_de_Alcance/FPGA_a_eASICs_ofuscacion_tradeoffs.pdf` | `99_Archivo_Fuera_de_Alcance/02_Seguridad_y_SoC/FPGA_a_eASICs_ofuscacion_tradeoffs.pdf` |
| `99_Archivo_Fuera_de_Alcance/IEEE_1364-2005_estandar_Verilog.pdf` | `99_Archivo_Fuera_de_Alcance/03_RTL_Temporizacion_y_Flujo_Fisico/IEEE_1364-2005_estandar_Verilog.pdf` |
| `99_Archivo_Fuera_de_Alcance/Cierre_temporal_FPGA_ASIC.pdf` | `99_Archivo_Fuera_de_Alcance/03_RTL_Temporizacion_y_Flujo_Fisico/Cierre_temporal_FPGA_ASIC.pdf` |
| `99_Archivo_Fuera_de_Alcance/Flujo_fisico_digital_SOC_Encounter_presentacion.pdf` | `99_Archivo_Fuera_de_Alcance/03_RTL_Temporizacion_y_Flujo_Fisico/Flujo_fisico_digital_SOC_Encounter_presentacion.pdf` |
| `99_Archivo_Fuera_de_Alcance/Acelerador_FPGA_redes_spiking.pdf` | `99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Acelerador_FPGA_redes_spiking.pdf` |
| `99_Archivo_Fuera_de_Alcance/Redwood_diseno_acelerador_AI.pdf` | `99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Redwood_diseno_acelerador_AI.pdf` |
| `99_Archivo_Fuera_de_Alcance/Transformers_precision_mixta_Hessian_FPGA_2025.pdf` | `99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Transformers_precision_mixta_Hessian_FPGA_2025.pdf` |
| `99_Archivo_Fuera_de_Alcance/Revision_CNN_transformers_tumor_cerebral.pdf` | `99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Revision_CNN_transformers_tumor_cerebral.pdf` |

## Consolidación de Markdown

Las fichas de trabajo se reunieron en un [documento de consulta](../../../00_Proyecto_y_Guias/02_Fichas_tecnicas.md). Las versiones de origen, las notas previas y los registros se trasladaron al historial documental.

| Ruta anterior | Ruta actual |
|---|---|
| `00_Proyecto_y_Guias/Material_de_consulta/Fichas_por_paper/00_Referencias_pendientes.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Fichas_por_paper/00_Referencias_pendientes.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Fichas_por_paper/01_Anclas_FPGA_RISCV.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Fichas_por_paper/01_Anclas_FPGA_RISCV.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Fichas_por_paper/02_Dataflow_y_Roofline.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Fichas_por_paper/02_Dataflow_y_Roofline.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Fichas_por_paper/03_Integracion_RISCV_y_Runtimes.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Fichas_por_paper/03_Integracion_RISCV_y_Runtimes.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Fichas_por_paper/04_Optimizaciones_TinyML_y_Modelos.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Fichas_por_paper/04_Optimizaciones_TinyML_y_Modelos.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Fichas_por_paper/05_ASIC_y_FPGA_Gama_Alta.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Fichas_por_paper/05_ASIC_y_FPGA_Gama_Alta.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/00_Indice_y_clasificacion.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Notas_y_analisis/00_Indice_y_clasificacion.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/01_Super_Resumen_Arquitecturas_XLR8ML.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Notas_y_analisis/01_Super_Resumen_Arquitecturas_XLR8ML.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/02_Decision_Replicacion_y_Exploracion_XLR8ML.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Notas_y_analisis/02_Decision_Replicacion_y_Exploracion_XLR8ML.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/Bitacora_y_Guia_Estado_del_Arte_XLR8ML.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Notas_y_analisis/Bitacora_y_Guia_Estado_del_Arte_XLR8ML.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/Clasificacion_estado_del_arte.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Notas_y_analisis/Clasificacion_estado_del_arte.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/Estado_del_arte.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Notas_y_analisis/Estado_del_arte.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Notas_y_analisis/Plan_de_lectura_XLR8ML.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Notas_y_analisis/Plan_de_lectura_XLR8ML.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Registros/00_Log_reorganizacion.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Registros/00_Log_reorganizacion.md` |
| `00_Proyecto_y_Guias/Material_de_consulta/Registros/Auditoria_Fase_1_XLR8ML.md` | `99_Archivo_Fuera_de_Alcance/05_Historial_documental/Registros/Auditoria_Fase_1_XLR8ML.md` |

## Incorporación del artículo de Sabatini

El PDF se movió de `shi-01-00012.pdf` a `02_Fundamentos_Dataflow_y_Roofline/Sabatini_et_al_2026_Offloading_Boundaries_CPU_FPGA.pdf`. El SHA-256 antes y después del movimiento es `3256d96342a40e47f13424e821a546071e00eba0f85cdd6421d5e87eaeca8a7f`. La ubicación refleja su papel como referencia metodológica para medir el costo de delegación.
