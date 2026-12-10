# Decisión arquitectónica, réplica y exploración de XLR8ML

> Documento histórico. Conserva el estado de su redacción original. Para retomar el trabajo, consulta la [guía de referencia](../../../00_Proyecto_y_Guias/00_Empezar_aqui.md) y el [índice del historial](../README.md).

> Propuesta anterior. La [guía vigente](../../../00_Proyecto_y_Guias/00_Empezar_aqui.md) define el aporte de arquitectura y el orden de evaluación con el Plan TG disponible. Este documento conserva el detalle técnico del prototipo y la instrumentación como material de consulta.

La línea base propuesta es un acelerador periférico de convolución densa **INT8 con acumulación INT32**, con arreglo *output-stationary* y bancos BRAM locales, integrado con **NEORV32** en la Nexys A7-100T. El primer experimento mide por separado el cálculo RTL y el costo de invocarlo desde RISC-V. La comparación principal enfrenta dos ejecuciones del mismo modelo cuantizado y la misma semántica numérica, en la misma placa y sobre el mismo núcleo.

## 1. Decisión arquitectónica

| Decisión | Evidencia y criterio |
|---|---|
| NEORV32 como host inicial con XBUS/Wishbone | Sainz-Estebanez caracteriza XBUS, Stream, CFS y CFU y prueba la integración en Arty A7. Fijar revisión del SoC y del compilador. Sintetizar la referencia software y el periférico en la Nexys A7-100T sin cambios en el pipeline ni en la ISA base. PULPissimo puede alojar motores HWPE y requeriría caracterizar su topología de integración por separado. [Sainz-Estebanez, §§II–IV](../../../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf) · [NEORV32](https://github.com/stnolting/neorv32/blob/main/docs/datasheet/soc.adoc) · [PULPissimo](https://github.com/pulp-platform/pulpissimo) |
| MMIO para control, DMA o maestro para bloques | Kalagi combina control AXI4-Lite y transferencias AXI. Su §6.2 estima el tiempo DMA por un modelo y §9.1 desglosa la tesela. Comparar una variante sólo MMIO y otra con DMA sobre el mismo datapath para aislar el efecto de transporte. El DMA debe poder direccionar de forma efectiva la memoria que contiene los tensores. [Kalagi, §§5.2, 6.2, 7 y 9.1](../../../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf) |
| OS con BRAM bancaria | Retener sumas parciales reduce su tráfico. Park aporta el marco Roofline y Lesniak el comparador RS/TRS con memoria compartida. Medir tráfico por nivel y ocupación de PE antes de decidir tamaño de tesela y número de bancos. [Park, §§III–V](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf) · [Lesniak, §§3–4](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Row_stationary_mejorado_acelerador_CNN_2024.pdf) |
| INT8/INT32 con requantización de referencia | Shanker y Teo aportan co-simulación y comprobaciones de tensores intermedios. Su contrato simétrico contempla tolerancias en parte de la evaluación. ZTA-Q tabula variantes de cuantización exacta y aproximada en su propio flujo y publica diferencias frente a TFLite. XLR8ML debe congelar el kernel y comprobar igualdad byte a byte, incluyendo padding, sesgo, multiplicador, redondeo, punto cero y saturación. [Shanker y Teo, §§2.4.3, 3.3, 3.7 y 3.9](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Shanker_Teo_2026_Integer_Intelligence.pdf) · [ZTA-Q, §III y tabla IV](../../../../../TG_Lectures/03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf) |

### Objeciones de diseño

- **¿Por qué no una CFU?** Una CFU reduce el costo de despacho en operaciones cortas. Sainz evalúa invocaciones sintéticas y Yıldırım demuestra una fusión *depthwise-separable* en XC7A100T. La tesis debe medir cómo se comporta un acelerador autónomo que recibe teselas por bus estándar y se activa desde C sin instrucciones personalizadas. Un comparador CFU requeriría controlar núcleo, operador y operandos. [Sainz-Estebanez, tabla II](../../../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf) · [Yıldırım y Öztürk, §§IV–V](../../../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf)
- **¿Por qué no HLS integral?** El experimento requiere controlar el calendario de inyección, los límites de los intervalos medidos y la semántica de redondeo. Un datapath RTL deja esos puntos explícitos y admite reutilizar IP para el bus. HLS puede servir para un subsistema o comparador con igual contrato y criterios de medición. [NN2FPGA, §§III–IV](../../../../../TG_Lectures/05_Referencia_ASIC_y_FPGA_Gama_Alta/NN2FPGA_optimizacion_CNN_FPGA_2025.pdf)
- **¿Por qué empezar denso?** La línea base densa permite medir el techo de alimentación sin índices, descompresión ni desbalance. La variante sparse se justifica si mantiene la calidad acordada y ahorra tráfico o ciclos después de incluir los costos de formato, preparación y control. [RAMAN](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/RAMAN_acelerador_sparse_TinyML_2024.pdf) · [HWSA](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/HWSA_sparsity_pesos_CNN_2025.pdf)

## 2. Plano de réplica

### 2.1 Artefacto de referencia y adaptación

Recrear el principio de Kalagi con una matriz microarquitectónica de **4 × 4 PE**, carga de operandos de ocho bits, acumulación local y control periférico. El artículo usa RV32IM propio en Basys 3, acumuladores de 64 bits y una estimación analítica para parte del tiempo de transferencia. NEORV32, la nueva placa, el contrato INT32 y la medición empírica del tráfico son adaptaciones de XLR8ML. Si el RTL de los autores no está disponible, describir el resultado como reimplementación de la topología publicada y documentar diferencias de integración. [Kalagi, §§5–7 y 9](../../../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf)

| Bloque | Especificación inicial propuesta |
|---|---|
| SoC | NEORV32 con multiplicación hardware habilitada, revisión y configuración registradas. Mismo SoC para las dos ejecuciones. Empezar con BRAM para código, datos y prueba. Evaluar DDR2 como configuración aparte si lo requiere el modelo. |
| Frontera C/RTL | Inicialización, preparación de tensores, disparo, espera o interrupción y lectura de contadores. Una tesela por comando. El hardware toma posesión de los buffers al aceptar start. El software recupera su uso cuando se completan las escrituras y se publica done. |
| MMIO | Elegir dirección base según el mapa del SoC fijado. Propuesta de offsets en bytes a palabra, `0x00 CTRL`, `0x04 STATUS`, `0x08–0x18` direcciones A, W, salida, sesgos y parámetros, `0x1C–0x28` M, N, K y flags de inicio/final de K, `0x2C–0x3C` contadores de cómputo, bytes y espera. Documentar W1C, reset, alineamiento, byte enables y códigos de error. |
| Transporte | Modo A con MMIO a ventanas locales. Modo B con DMA o maestro autónomo, direcciones físicas y control por registros. Especificar endianness y último carril de cada palabra. Aplicar barreras o mantenimiento de caché según la revisión. Sólo habilitar ráfagas en el canal que las implemente. |
| PE OS | Cada PE retiene la suma parcial de una salida. Inyectar hasta cuatro activaciones y cuatro pesos por ciclo desde almacenes separados. Alinear las ondas por fila/columna. Valid/ready y máscaras de borde aseguran que los stalls y carriles inválidos no modifiquen el resultado. |
| Mapeo Conv2D | M recorre posiciones de salida y batch, N canales de salida, K posiciones del kernel por canales de entrada. Mantener la suma parcial a través de todos los bloques K y postprocesar una sola vez. Materializar el *lowering* para la primera prueba funcional y medir su preparación. Sustituirlo después por ventanas en línea. |
| BRAM | Separar activaciones, pesos, parámetros y salida. Incluir código, arena, sumas parciales y fragmentación por ancho/profundidad. Comprobar puertos de carga y lectura activos a la vez. Reservar la opción de ping-pong para la ablación de solapamiento. |
| Postproceso | Sesgo INT32, multiplicador y desplazamiento por canal según el modelo, punto cero y clamp. Una variante diagnóstica puede volcar sumas INT32. La variante de rendimiento almacena INT8. |

### 2.2 Contrato numérico

Para Conv2D/DepthwiseConv2D INT8 de TFLite, fijar activaciones con punto cero por tensor, pesos simétricos con punto cero cero y escala por eje según el operador, y sesgo INT32 a escala de entrada por escala del peso. El resultado tiene su propia escala y punto cero. Fijar la revisión de TFLM, la ruta del kernel entero y los flags de redondeo. Exportar al RTL los multiplicadores y desplazamientos calculados por la referencia de preparación. [Especificación TFLite INT8](https://android.googlesource.com/platform/external/tensorflow/%2B/main/tensorflow/lite/g3doc/performance/quantization_spec.md) · [Conv2D entero de referencia](https://github.com/tensorflow/tensorflow/blob/master/tensorflow/lite/kernels/internal/reference/integer_ops/conv.h)

$$
u_c = b_c+\sum_{i=0}^{K-1}(a_i-z_a)w_{ic},\qquad
y_c = \operatorname{clamp}_{q_{\min},q_{\max}}
\bigl(z_y + \operatorname{MulQuantRef}(u_c,m_c,s_c)\bigr).
$$

La resta $a_i-z_a$ puede exceder el rango de ocho bits con signo. Usar ancho suficiente y comprobar en ancho expandido un límite de acumulación por canal, por ejemplo $|b_c|+255\sum_i|w_{ic}|$, que incluye todos los prefijos de la reducción. Si ese límite impide aceptar una capa, usar un límite más ajustado o ejecutarla en software. En padding, cero real se representa con $z_a$. La opción de precalcular $-z_a\sum w_{ic}$ exige tener en cuenta los pesos efectivamente incluidos en cada bloque K y salida.

Contrastar el oráculo de host, el kernel puro en RISC-V y RTL. Verificar salidas, puntos de saturación, sumas intermedias, sesgo y redondeo. Cubrir empates de signo opuesto, puntos cero asimétricos, escalas por canal, strides, padding, tiles incompletos, múltiples bloques K y stalls de transporte. Exigir igualdad exacta del tensor, también cuando dos resultados distintos conservan la misma clase predicha.

### 2.3 Implementación, medición y reproducción

| Hito | Prueba de aceptación | Artefacto |
|---|---|---|
| 0 · Referencia | NEORV32 arranca y ejecuta C/TFLM. El perfil de capa es reproducible. | Commit del SoC, toolchain, flags, XDC, mapa de memoria, binario y vectores/manifest con hash. |
| 1 · Microkernel OS | Pruebas de bordes y bloques K. Salida INT32 e INT8 idéntica al oráculo. | RTL, testbench, trazas y calendario. |
| 2 · Periférico MMIO | Handshake y estados correctos en simulación y placa. Comparación emparejada contra kernel C optimizado con idéntica aritmética. | API C, bitstream, ciclos y utilización por jerarquía. |
| 3 · DMA | Traslado autónomo para los mismos buffers y teselas. Comparación de MMIO y DMA con reloj y datapath fijos. | Contadores de bytes, espera y ciclos de CPU y hardware. |
| 4 · Modelo completo | Paridad HW/SW en el modelo cuantizado. Operadores restantes ejecutados por la misma implementación SW. | Ciclos por capa e inferencia, exactitud de tensores y reportes posimplementación de timing y potencia. |

Capturar **mcycle** justo antes de comenzar el trabajo y tras observar los resultados en su destino. En RV32 leer `mcycleh`, `mcycle` y `mcycleh`, repitiendo si cambió la parte alta. Habilitar el contador, fijar el modo de privilegio y calibrar el costo de lectura con un ensayo vacío. Medir preparación, programación, entrada, cálculo, salida y sincronización. Usar la misma referencia temporal para eventos de DMA y datapath o declarar las conversiones entre relojes. Si existen intervalos solapados, reportarlos junto con el tiempo de pared. [Especificación privilegiada RISC-V](https://docs.riscv.org/reference/isa/priv/machine.html)

Ejecutar versiones emparejadas con mismos datos, frecuencia, memoria, cachés, núcleo, toolchain y criterio de lectura. Usar C optimizado con aritmética equivalente en la prueba de capa y TFLM/C puro en la inferencia completa. Incluir preparación de tensores dentro de la ventana cuando sea parte de la ejecución normal. Guardar trazas y muestra de latencias con estadísticos y tamaño de muestra declarados.

En Vivado extraer LUT, FF, BRAM18/36, DSP48E1 y WNS/TNS por SoC y acelerador. Obtener $F_{\max}$ mediante barrido de restricciones post-route y reportar el criterio. Si sólo se cerró timing a un objetivo, reportar esa frecuencia. Simular el netlist posimplementación con estímulos representativos, generar `.saif`, anotar jerarquía con `read_saif` y guardar cobertura y `report_power`. Declarar reloj, actividad por defecto de señales sin SAIF, condiciones y ventana. Calcular energía por inferencia con potencia media y tiempo correspondientes a la misma ventana. Conservar potencia estática/dinámica separada y, si existe, medición de placa con rail y método identificados. [AMD UG907, análisis basado en SAIF](https://docs.amd.com/r/2025.1-English/ug907-vivado-power-analysis-optimization/Vector-SAIF-Based-Power-Analysis?contentId=9iEcBP4VK6C~KZwFgT6GXA)

### 2.4 Comparación con Yıldırım y Öztürk

Tomar las formas de bloque MobileNetV2 en las tablas III–IV del preprint. Reproducir tamaños y, si se consiguen, los pesos y escalas. Medir expansión–depthwise–proyección completo, incluyendo transferencia y postproceso. Si faltan pesos o detalles de implementación, reportar la réplica controlada dentro de XLR8ML y el comparador bibliográfico con sus propias fronteras. VexRiscv con CFU, alcance de recursos distinto entre tablas II y VII y cambios de runtime impiden atribuir la diferencia a un único mecanismo. [Yıldırım y Öztürk, §§IV–VI](../../../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf)

Publicar tiempos de kernel y de sistema, recursos de SoC e incremento del acelerador, MAC útiles por segundo y por DSP ocupado, y tráfico por inferencia junto con BRAM36 equivalente cuando se conoce la unidad. Obtener el punto de comparación de XLR8ML en el mismo reloj y carga antes de comparar con resultados externos.

## 3. Ruta de exploración y criterios de publicación

| Eje | Hipótesis y control | Evidencia requerida |
|---|---|---|
| A · Transporte y solapamiento | El ancho efectivo y el reuso local pueden reducir la comunicación. En Kalagi, el 65,6 % mencionado en el encargo se deriva de sumar DMA y control para una tesela. | Comparar MMIO y DMA al mismo reloj y presupuesto DSP. Medir transferencia sin empaquetado y con cuatro INT8 por palabra, ping-pong y barrido de teselas. Presentar tiempo DMA, cómputo, sincronización, solapamiento, ancho de banda sostenido y capacidad/puertos BRAM. [Kalagi, §9.1](../../../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf) |
| B · Dataflow y fusión | RS/TRS adaptado y ventanas en línea pueden reducir bytes frente a OS con *lowering* materializado. Fusionar separables puede eliminar una ida y vuelta de resultados intermedios. | Comparar variantes al mismo límite de recursos y probar conv densa, depthwise, pointwise y CNN 1D. Retener puntos de requantización de cada operador en la ruta fusionada. Reportar utilización de PE y memoria. [Lesniak](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/Row_stationary_mejorado_acelerador_CNN_2024.pdf) · [Fornt](../../../../../TG_Lectures/02_Fundamentos_Dataflow_y_Roofline/GeMM_im2col_en_linea_2023.pdf) |
| C · Inferencia TinyML | La fracción de tiempo acelerable fija el techo de mejora de sistema. | Evaluar CNN4 de Fajardo si se obtienen artefactos y un modelo INT8 reproducible, y/o una carga MLPerf Tiny. Fijar preprocesamiento, ventanas y particiones por paciente para ECG. Reportar calidad del modelo cuantizado, paridad HW/SW y ciclos totales como resultados independientes. [Fajardo et al., tablas 2–3](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/Deteccion_fibrilacion_atrial_modelos_ligeros_2025.pdf) · [Borras et al., pendiente PDF local](https://arxiv.org/abs/2206.11791) |
| D · Trabajo posterior | Sparsity estructurada, precisión mixta y un comparador CFU podrían ofrecer mejoras en cargas específicas. | Medir tráfico de índices, balance PE, área del decodificador y tiempo de preparación. Demostrar acarreo, carriles de guarda y signedness antes de medir empaquetado INT4/INT8 en DSP48E1. Controlar modelo, plataforma y toolchain en comparación CFU/MMIO. [HMSA](../../../../../TG_Lectures/04_Optimizaciones_TinyML_y_Modelos/HMSA_precision_mixta_FPGA_2025.pdf) · [AMD UG479](https://docs.amd.com/api/khub/documents/gu4oRPFEh_Pm2uaAlfY6Kg/content) |

La condición para reclamar una mejora de sistema es demostrar **paridad byte a byte, presupuesto de recursos y mejora reproducible en ciclos por inferencia**. El paquete de publicación debe incluir ablaciones controladas, distribuciones de ciclos, tráfico real por nivel y artefactos para reconstruir el bitstream y repetir las mediciones.
