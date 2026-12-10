# Índice y clasificación de documentos

> Documento histórico. Conserva el estado de su redacción original. Para retomar el trabajo, consulta la [guía de referencia](../../../00_Proyecto_y_Guias/00_Empezar_aqui.md) y el [índice del historial](../README.md).

La biblioteca está agrupada por tema. En cada ficha, **Explora** resume la pregunta o problema, **Hace** describe el método o la arquitectura y **Logra** registra el aporte o resultado informado por el documento. Las descripciones son cualitativas: para citar cifras hay que comprobar en el PDF el modelo, la plataforma, la precisión y las condiciones de medición.

## Biblioteca actual

El [índice maestro](../../../00_Proyecto_y_Guias/01_Catalogo_de_lecturas.md) reúne las categorías vigentes. Las secciones siguientes conservan la clasificación previa y enlazan a los archivos en su ubicación actual.

## 01 · Fundamentos y dataflow

| Documento | Explora | Hace | Logra / aporta |
|---|---|---|---|
| [Eyeriss 2016: row-stationary](<../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2016_Dataflow_row_stationary.pdf>) | El costo energético del movimiento de datos en CNN. | Propone el dataflow row-stationary y distribuye datos entre PE y memorias. | Muestra cómo la reutilización local puede reducir el movimiento de datos frente a otros mapeos. |
| [Eyeriss 2017: acelerador reconfigurable](<../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2017_Acelerador_reconfigurable.pdf>) | Cómo ejecutar CNN de formas distintas con eficiencia energética. | Implementa un acelerador espacial reconfigurable con 168 PE y row-stationary. | Valida el diseño en silicio e incluye el costo de DRAM en la evaluación. |
| [Row-stationary mejorado](<../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Row_stationary_mejorado_acelerador_CNN_2024.pdf>) | Reutilización, ancho de banda y utilización de un acelerador CNN. | Implementa RS y propone TRS en FPGA. | Publica una implementación RTL y reporta mejor utilización con TRS en varias cargas. |
| [GeMM con im2col en línea](<../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/GeMM_im2col_en_linea_2023.pdf>) | El tráfico extra que genera transformar convoluciones a matrices. | Genera im2col en línea con un alimentador de datos dentro del acelerador. | Reduce transacciones de memoria y requisitos de ancho de banda frente a la expansión explícita. |
| [TrIM: movimiento triangular](<../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/TrIM_movimiento_triangular_CNN_2025.pdf>) | Cómo reducir el movimiento de entradas en arrays sistólicos. | Propone TrIM y un modelo analítico para mapear convoluciones. | Aporta un dataflow alternativo y una forma de estimar su comportamiento. |
| [Tutorial de procesamiento eficiente de DNN](<../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Tutorial_procesamiento_eficiente_DNN_2017.pdf>) | Qué técnicas reducen costo de cómputo, memoria y energía en DNN. | Revisa plataformas, dataflow, compresión, precisión y co-diseño. | Proporciona el mapa conceptual; es una revisión, no un acelerador nuevo. |
| [Dataflow y eficiencia energética](<../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Dataflow_eficiencia_energetica_DNN_2017.pdf>) | Cómo afecta el dataflow al consumo de energía de aceleradores DNN. | Compara dataflows con un modelo de movimiento y reutilización de datos. | Explica por qué la elección del mapeo puede cambiar el costo energético. |
| [Dataflow FPGA para señales en el edge](<../../../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/Dataflow_FPGA_senales_edge.pdf>) | Inferencia de señales con recursos de borde limitados. | Usa diseño basado en modelos y síntesis de alto nivel para un acelerador dataflow. | Presenta una implementación FPGA como opción para procesamiento de señales en el edge. |

## 02 · Sparsity y precisión

| Documento | Explora | Hace | Logra / aporta |
|---|---|---|---|
| [Sparse Periodic Systolic Dataflow](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Sparse_Periodic_Systolic_Dataflow_2022.pdf>) | Cómo aprovechar pesos dispersos en aceleradores CNN. | Introduce un dataflow sistólico periódico para datos sparse. | Busca bajar latencia y potencia evitando operaciones y almacenamiento innecesarios. |
| [RAMAN](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/RAMAN_acelerador_sparse_TinyML_2024.pdf>) | Sparsity de pesos y activaciones en TinyML de borde. | Integra cómputo sparse, reconfiguración y distintos dataflows. | Presenta una arquitectura orientada a inferencia TinyML con ahorro de recursos y energía. |
| [HMSA: precisión mixta en FPGA](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/HMSA_precision_mixta_FPGA_2025.pdf>) | El efecto del ancho de bits en arrays sistólicos CNN. | Combina unidades heterogéneas y empaqueta operaciones de precisión mixta en FPGA. | Aumenta el cómputo por recurso FPGA al adaptar las operaciones a la precisión. |
| [Precisión mixta TinyML en FPGA pequeña](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Precision_mixta_TinyML_FPGA_2024.pdf>) | Cómo mantener exactitud con recursos y latencia limitados. | Usa cuantización mixta y unidades bit-serial para TinyML. | Presenta un equilibrio entre exactitud, latencia y uso de recursos FPGA. |
| [Aceleradores CNN aproximados](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/CNN_aproximadas_ASIC_2025.pdf>) | El intercambio entre error numérico y costo de hardware. | Evalúa unidades aritméticas aproximadas para CNN en dispositivos limitados. | Caracteriza ahorros potenciales junto con el efecto sobre la exactitud. |
| [HWSA: sparsity alta de pesos](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/HWSA_sparsity_pesos_CNN_2025.pdf>) | Cómo acelerar CNN con alta proporción de pesos cero. | Propone una arquitectura sparse para procesar pesos podados. | Busca mantener eficiencia de cómputo al elevar la sparsity. |
| [Transformers: precisión mixta basada en Hessian](<../../../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Transformers_precision_mixta_Hessian_FPGA_2025.pdf>) | Desplegar Transformers cuando la memoria FPGA es limitada. | Combina cuantización Hessian por filas, activaciones Query-Key y hardware configurable por bits. | Reduce la presión de memoria y el costo de hardware manteniendo un balance de precisión. |

## 03 · RISC-V y co-diseño

| Documento | Explora | Hace | Logra / aporta |
|---|---|---|---|
| [Acelerador RISC-V para convolución depthwise](<../../../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf>) | El costo de convoluciones separables en TinyML. | Integra una unidad funcional personalizada y fusiona etapas de cómputo. | Reduce trabajo ejecutado por el procesador y reporta aceleración en la plataforma evaluada. |
| [DARKSIDE](<../../../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/DARKSIDE_cluster_RISC-V_edge_DNN_2022.pdf>) | Inferencia y entrenamiento DNN en el extremo del edge. | Combina cores RISC-V y aceleradores especializados en un clúster heterogéneo. | Demuestra una organización de sistema que reparte tareas entre software y hardware dedicado. |
| [Extensiones RISC-V para DNN sparse](<../../../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Extension_RISC-V_DNN_sparse_FPGA_2024.pdf>) | Cómo convertir sparsity en operaciones acelerables desde el procesador. | Co-diseña extensiones de ISA, CFU y software para FPGA. | Muestra que instrucciones especializadas pueden acelerar kernels sparse. |
| [Inferencia de precisión mixta en RISC-V](<../../../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Inference_precision_mixta_RISC-V_2025.pdf>) | Inferencia flexible con DNN cuantizadas a distintas precisiones. | Añade operaciones personalizadas a un core RISC-V. | Combina flexibilidad de software con ejecución especializada de baja precisión. |
| [Extensiones RISC-V aceleradas en FPGA](<../../../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Extensiones_RISC-V_FPGA_inferencia_edge_2025.pdf>) | Inferencia de redes en dispositivos edge. | Lleva extensiones de ISA y soporte de aceleración a FPGA. | Ofrece un caso de integración física RISC-V/FPGA y evalúa su efecto en inferencia. |
| [TensorFlow Lite en RISC-V](<../../../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/TensorFlow_Lite_en_RISC-V_extensiones_DNN_2019.pdf>) | El costo de ejecutar redes en procesadores RISC-V de bajo consumo. | Diseña extensiones e infraestructura de software para operaciones DNN. | Compara instrucciones y ciclos con implementaciones base y muestra el costo del software y la comunicación. |

## 04 · Metodología, herramientas y evaluación

| Documento | Explora | Hace | Logra / aporta |
|---|---|---|---|
| [TinyForge](<../../../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/TinyForge_exploracion_diseno_TinyML.pdf>) | Trade-offs de área y energía para cómputo TinyML. | Explora diseños con arreglos de latches y modelos de costo. | Identifica alternativas de diseño y puntos de compromiso en el espacio área-energía. |
| [Acelerador para TensorFlow Lite Micro](<../../../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/Acelerador_hardware_TFLM.pdf>) | Integrar aceleración de inferencia con el runtime TFLM. | Implementa hardware personalizado y su ruta de ejecución desde el runtime. | Evalúa los beneficios y costos de acelerar operadores dentro de una aplicación TinyML. |
| [NN2FPGA](<../../../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/NN2FPGA_optimizacion_CNN_FPGA_2025.pdf>) | Cómo elegir una implementación CNN que quepa y rinda en FPGA. | Usa programación entera binaria para optimizar el mapeo. | Automatiza decisiones de diseño considerando rendimiento y recursos disponibles. |
| [Exploración de Gemmini](<../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Gemmini_exploracion_configuracion_2023.pdf>) | Cómo la configuración del acelerador cambia rendimiento y recursos. | Barre parámetros de array, memoria y dataflow en Gemmini. | Cuantifica trade-offs entre configuraciones para orientar decisiones de arquitectura. |
| [Roofline para explorar dataflow](<../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf>) | Si las capas CNN están limitadas por cómputo o ancho de banda. | Aplica un modelo Roofline a la exploración de dataflows. | Permite estimar límites de rendimiento y comparar opciones antes de implementar hardware. |
| [Revisión de dataflow y tiling para FPGA edge](<../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Revision_dataflow_tiling_FPGA_EdgeAI_2025.pdf>) | Qué estrategias de dataflow y tiling se usan en FPGA para edge AI. | Organiza y compara la literatura y las herramientas de diseño. | Resume tendencias y preguntas abiertas; no presenta un acelerador propio. |
| [Métricas para procesadores DNN](<../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Metricas_procesadores_DNN_TOPS_W.pdf>) | Por qué TOPS/W puede dar una imagen incompleta de un procesador. | Examina métricas, condiciones de medición y comparabilidad. | Propone evaluar con workloads y condiciones explícitas, no con una sola cifra. |
| [Co-diseño HW/SW automatizado para Edge AI](<../../../../../TG_Lectures/00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Revision_codiseno_HW_SW_EdgeAI.pdf>) | Estado, retos y herramientas del co-diseño para Edge AI. | Revisa enfoques y organiza desafíos de la disciplina. | Ofrece una agenda de investigación; no es una comparación experimental homogénea. |
| [CFU Playground](<../../../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/CFU_Playground_marco_TinyML_FPGA.pdf>) | Cómo acelerar ciclos de diseño y evaluación de TinyML en FPGA. | Presenta un flujo abierto de co-diseño, perfilado y optimización automática. | Distingue aceleración de operadores y de inferencia completa en sus estudios de caso. |

Los enlaces relacionados están en [Enlaces](../../../03_RISCV_Integracion_y_Runtimes/Enlaces/).

## 05 · Arquitecturas flexibles

| Documento | Explora | Hace | Logra / aporta |
|---|---|---|---|
| [CMSA: array sistólico multidireccional](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/CMSA_array_sistolico_multidireccional_CNN.pdf>) | La baja utilización de arrays convencionales en algunas convoluciones. | Configura la dirección del movimiento de datos y los modos de los PE. | Mejora la adaptación del array a capas pequeñas y convoluciones depthwise. |
| [R2T-Tiny](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/R2T_TinyML_aceleracion_reconfigurable_FPGA_SoC.pdf>) | Inferencia TinyML híbrida con necesidades distintas entre capas. | Reconfigura recursos del acelerador durante la ejecución en un FPGA SoC. | Orienta la arquitectura a throughput y a diferentes etapas de inferencia. |
| [Dataflow heterogéneo para múltiples DNN](<../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Dataflow_heterogeneo_multi_DNN.pdf>) | Ejecutar cargas de varios modelos DNN en un sistema compartido. | Combina aceleradores o dataflows según la carga. | Estudia cómo adaptar la asignación para mejorar la ejecución de cargas concurrentes. |

## 06 · TinyML, modelos y aplicaciones

| Documento | Explora | Hace | Logra / aporta |
|---|---|---|---|
| [Revisión del estado y perspectivas de TinyML](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Revision_estado_y_perspectivas_TinyML_2022.pdf>) | Aplicaciones, herramientas y límites de TinyML. | Revisa plataformas, marcos de trabajo y retos. | Resume el estado del campo y propone líneas futuras. |
| [Revisión de aceleración de inferencia edge](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Revision_aceleracion_inferencia_edge.pdf>) | Técnicas para ejecutar inferencia con recursos edge limitados. | Compara herramientas, hardware y optimizaciones de software. | Proporciona una taxonomía de opciones para acelerar inferencia. |
| [Revisión de CNN a Transformers para tumores cerebrales](<../../../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Revision_CNN_transformers_tumor_cerebral.pdf>) | La evolución de modelos para clasificar tumores cerebrales. | Revisa CNN, Transformers y aplicaciones de clasificación. | Resume métodos y resultados del área; su enfoque es médico, no hardware. |
| [MobileNets](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/MobileNets_CNN_moviles_eficientes.pdf>) | Visión móvil con presupuesto limitado de cómputo. | Propone convoluciones separables y parámetros para cambiar tamaño y costo del modelo. | Obtiene modelos más compactos y permite intercambiar latencia por exactitud. |
| [Modelos ligeros para fibrilación auricular](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Deteccion_fibrilacion_atrial_modelos_ligeros_2025.pdf>) | Detectar fibrilación auricular en dispositivos portátiles. | Compara modelos de aprendizaje profundo livianos. | Identifica opciones de clasificación con restricciones de dispositivo wearable. |
| [TinyML: avances y futuro](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/TinyML_avances_y_futuro_2023.pdf>) | Progreso y desafíos de desplegar ML en microcontroladores. | Revisa modelos, hardware, optimización y aplicaciones. | Sintetiza el campo y señala oportunidades de investigación. |
| [Clasificación ECG con TinyML](<../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Clasificacion_TinyML_ECG_embebido_2023.pdf>) | Clasificar ECG localmente para evitar transmisión continua de datos. | Implementa clasificación en un sistema embebido con TinyML. | Demuestra una ruta de análisis local para monitorización ECG. |
| [Acelerador FPGA para redes spiking](<../../../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Acelerador_FPGA_redes_spiking.pdf>) | Ejecución eficiente de redes neuronales de impulsos. | Implementa un acelerador FPGA para DNN spiking. | Evalúa una alternativa de aceleración para cargas con actividad dispersa. |

## 07 · Arquitecturas y sistemas complementarios

| Documento | Explora | Hace | Logra / aporta |
|---|---|---|---|
| [iMCU: cómputo digital en memoria para TinyML](<../../../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/iMCU_computo_en_memoria_TinyML_2024.pdf>) | Reducir el costo de mover datos en una unidad microcontroladora. | Integra cómputo digital en memoria en un MCU de 28 nm. | Presenta un sistema TinyML que acerca el cómputo a los datos y mide su eficiencia. |
| [Redwood](<../../../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/04_Otras_Arquitecturas_y_Modelos/Redwood_diseno_acelerador_AI.pdf>) | Diseñar y llevar a ejecución un acelerador de IA en poco tiempo. | Describe un flujo de diseño, verificación y software asistido por IA. | Reporta bring-up de sistema y ejecución de inferencia Qwen en las plataformas descritas. |
| [Consideraciones DNN para procesamiento en memoria](<../../../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/Consideraciones_DNN_procesamiento_en_memoria.pdf>) | Cómo las propiedades de redes afectan aceleradores PIM. | Analiza redes y parámetros como tamaño de array y mapeo. | Deriva criterios de diseño para reducir latencia y aprovechar PIM. |

## 08 · Diseño digital y timing

| Documento | Explora | Hace | Logra / aporta |
|---|---|---|---|
| [Flujo físico digital con SOC Encounter](<../../../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/03_RTL_Temporizacion_y_Flujo_Fisico/Flujo_fisico_digital_SOC_Encounter_presentacion.pdf>) | Etapas de implementación y verificación física de un circuito. | Presenta un flujo de diseño con herramientas SOC Encounter. | Sirve como material de consulta del flujo físico; no es un estudio de aceleradores. |
| [Cierre temporal en FPGA y ASIC](<../../../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/03_RTL_Temporizacion_y_Flujo_Fisico/Cierre_temporal_FPGA_ASIC.pdf>) | Retos que impiden cumplir frecuencia y restricciones temporales. | Revisa métodos y casos de cierre temporal. | Resume diferencias de flujo y compromisos entre FPGA y ASIC. |
| [IEEE 1364-2005: Verilog](<../../../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/03_RTL_Temporizacion_y_Flujo_Fisico/IEEE_1364-2005_estandar_Verilog.pdf>) | Sintaxis y semántica del lenguaje Verilog. | Especifica el estándar IEEE 1364-2005. | Es una referencia normativa, no un trabajo experimental. |

## 09 · Educación digital en la UIS

| Documento | Explora | Hace | Logra / aporta |
|---|---|---|---|
| [Artículo UIS, inglés](<../../../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/01_Educacion_UIS_y_RVfpga/UIS_educacion_sistemas_digitales_English.pdf>) | La evolución de la enseñanza de sistemas digitales en la UIS. | Describe el paso de protoboards a HDL, FPGA y RISC-V/RVfpga. | Documenta estrategias, resultados educativos y lecciones para modernizar currículos. |
| [Artículo UIS, español](<../../../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/01_Educacion_UIS_y_RVfpga/UIS_educacion_sistemas_digitales_Espanol.pdf>) | El mismo caso de educación en sistemas digitales en la UIS. | Presenta la versión en español del artículo. | Conserva la versión traducida; las conclusiones cualitativas tienen límites de generalización señalados por los autores. |

## 10 · Seguridad y SoC

| Documento | Explora | Hace | Logra / aporta |
|---|---|---|---|
| [De FPGA a eASIC ofuscado](<../../../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/02_Seguridad_y_SoC/FPGA_a_eASICs_ofuscacion_tradeoffs.pdf>) | El compromiso entre ofuscación, seguridad, área y rendimiento. | Explora diseños eASIC con lógica reconfigurable y analiza ataques. | Cuantifica trade-offs físicos y señala cuánta lógica debe permanecer reconfigurable para ocultar la función. |
| [Presentación TrustSoC](<../../../../../TG_Lectures/99_Archivo_Fuera_de_Alcance/02_Seguridad_y_SoC/TrustSoC_presentacion_SoC_heterogeneo_seguro.pdf>) | Seguridad y aislamiento en SoC heterogéneos. | Presenta una arquitectura TrustSoC y trabajos relacionados. | Material de presentación para contextualizar seguridad de sistema, no aceleración TinyML. |

## Guías de proyecto

- [Estado del arte](<Estado_del_arte.md>)
- [Clasificación extensa de literatura](<Clasificacion_estado_del_arte.md>)
- [Plan de lectura XLR8ML](<Plan_de_lectura_XLR8ML.md>)
