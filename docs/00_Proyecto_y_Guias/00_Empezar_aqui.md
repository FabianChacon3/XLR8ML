# XLR8ML · Empezar aquí

## De qué trata el proyecto

**La tesis estudia una arquitectura.** La pregunta es cuándo y por qué conviene delegar operaciones TinyML a un acelerador desacoplado en la Nexys A7-100T (`xc7a100tcsg324-1`, `100 MHz`). Una red de referencia, como pide el Plan TG, sirve para revelar patrones de cómputo y tráfico y para comprobar la solución en contexto. Una batería de operadores y tamaños permite estudiar la arquitectura de forma controlada. Después, otras redes comprueban si los hallazgos se mantienen con distintas proporciones de capas acelerables. [Plan TG, secs. 2–4 y 6.1–6.6](<Plan TG-26-ii (1).pdf#page=6>)

### Nomenclatura única del proyecto

Para evitar ambigüedades entre pruebas de bus, capas de referencia y modelos completos:

| Nombre único | Qué designa exactamente | Carpeta / evidencia principal |
|---|---|---|
| **`NEORV32-SoC`** | SoC RISC-V elegido (`rv32im`, puente XBUS–AXI4 de `32 bits`, `100 MHz`) | [board/neorv32_bringup/](../../board/neorv32_bringup/README.md) |
| **`PULPissimo-Ref`** | SoC alternativo evaluado y **descartado** (`84,78 %` LUT, `WHS −0,276 ns`, XSim en `0 ps`) | [03_Comparacion_NEORV32_PULPissimo.md](03_Comparacion_NEORV32_PULPissimo.md) |
| **`AXI-Echo`** | Prueba de bucle (*loopback*) AXI4 de `4–1.024 B` para medir latencia pura de bus (**no** es ECG) | [axi_echo](../../experiments/axi_echo/README.md) · [soc_echo_common](../../experiments/soc_echo_common/README.md) |
| **`GEMM-4x4`** | Arreglo sistólico OS `4×4` base adaptado de Kalagi et al. (2026) | [kalagi_os4x4](../../experiments/kalagi_os4x4/README.md) · [axi_gemm](../../experiments/axi_gemm/README.md) |
| **`VWW-1x1`** | Solo la capa puntual `1×1` (Op. 2 de MobileNetV1 INT8, `[1,48,48,8]→[1,48,48,16]`) | [vww_axi](../../experiments/vww_axi/README.md) |
| **`VWW-3x3`** | Solo la capa densa `3×3` de entrada (Op. 0 de MobileNetV1 INT8, `18.432` salidas) | [conv_dataflows](../../experiments/conv_dataflows/README.md) |
| **`ECG-AFib`** | Red completa 1D de fibrilación auricular en **ECG** de **Fajardo et al. (2025)** (`CNN1` E2E y `CNN4`) | [afib_1d](../../experiments/afib_1d/README.md) · [design_matrix](../../results/design_matrix/README.md) |
| **`AFib-MinArea` / `Bal` / `MaxEff16` / `MaxEff32`** | Las 4 versiones hermanas de `ECG-AFib` sintetizadas en Nexys (`8×1`, `16×2`, `16×2+Vec`, `32×2+Vec`) | [results/design_matrix/](../../results/design_matrix/README.md) |

| Qué abrir | Para qué |
|---|---|
| **Esta guía** | Entender el proyecto, qué ya se replicó/midió y qué queda pendiente por investigar. |
| [Plan TG oficial](<Plan TG-26-ii (1).pdf>) | Consultar objetivos, restricciones y metodología del proyecto. |
| [Catálogo de lecturas](01_Catalogo_de_lecturas.md) | Encontrar un PDF, comprobar una cita o buscar una ficha de un paper. |
| [Fichas técnicas](02_Fichas_tecnicas.md) | Consultar la evidencia, las cifras y los límites de cada paper. |
| [Comparación NEORV32–PULPissimo](03_Comparacion_NEORV32_PULPissimo.md) | Consultar el descarte de `PULPissimo-Ref` y la prueba común `AXI-Echo` (sec. 6.3). |
| [Matriz de diseños y tradeoffs](../../results/design_matrix/README.md) | Comparar área, `WNS/WHS`, latencia E2E, `inf/s`, potencia SAIF y energía (`mJ/inf`). |
| [Implementación y resultados](../../README.md) | Ir a los bancos, los comandos y la evidencia de cada etapa. |
| [Plan de publicación 2027](../Publicacion_XLR8ML_2027.md) | Revisar sedes, requisitos de envío y fechas para el manuscrito. |

## Cómo está organizada la biblioteca

| Carpeta | Qué encontrarás y para qué sirve |
|---|---|
| [00_Proyecto_y_Guias](./) | Las guías de trabajo, el Plan TG oficial y material de búsqueda. Empieza aquí para entender el proyecto y elegir qué leer. |
| [01_Anclas_de_Replicacion_FPGA_RISCV](../01_Anclas_de_Replicacion_FPGA_RISCV/) | Kalagi para el arreglo y el transporte de referencia, Sainz para integrar el periférico con NEORV32, y Yıldırım y otros comparadores para contrastar decisiones en FPGA. |
| [02_Fundamentos_Dataflow_y_Roofline](../02_Fundamentos_Dataflow_y_Roofline/) | Reutilización de datos, teselas y límites de cómputo y memoria. Eyeriss y Lesniak explican el flujo de datos, Park aporta Roofline y Sabatini muestra cómo medir y modelar el costo de delegar. |
| [03_RISCV_Integracion_y_Runtimes](../03_RISCV_Integracion_y_Runtimes/) | CFU Playground, PULP‑NN, DARKSIDE, TFLM, ZTA‑Q y Colombo et al. Sirve para comparar interfaces, software de control y rutas de cuantización. |
| [04_Optimizaciones_TinyML_y_Modelos](../04_Optimizaciones_TinyML_y_Modelos/) | Cuantización, precisión mixta, sparsity y modelos representativos. Shanker y Teo orientan la verificación aritmética. MobileNets y Fajardo (`ECG-AFib`) aportan cargas de validación. |
| [05_Referencia_ASIC_y_FPGA_Gama_Alta](../05_Referencia_ASIC_y_FPGA_Gama_Alta/) | Arquitecturas de otras escalas, como iMCU, TinyForge, ProCon‑V y NN2FPGA. Úsalas para estudiar memoria, paralelismo y compromisos entre plataformas. |
| [99_Archivo_Fuera_de_Alcance](../99_Archivo_Fuera_de_Alcance/) | Material complementario clasificado en educación UIS y RVfpga, seguridad y SoC, diseño digital, y otras arquitecturas y modelos. También conserva el historial documental y seis copias verificadas por SHA‑256. |

En [Búsqueda y contexto](Material_de_consulta/Busqueda_y_contexto/) están el reporte de Consensus, su CSV y una revisión general de codiseño. El [historial documental](../99_Archivo_Fuera_de_Alcance/05_Historial_documental/) guarda los borradores, las fichas originales y los registros de movimientos.

**Primer recorrido.** Lee la sección 1 de esta guía para ubicar la historia del diseño y el aporte, y luego usa la sección 2 como ruta de estudio. Para diseñar o auditar ensayos en placa, empieza con Sainz para la interfaz, Kalagi para la réplica, Sabatini para separar el costo de transporte del cómputo, Colombo para entender los límites de especialización vs. flujo completo, y Fajardo (`ECG-AFib`) para la evaluación end-to-end. El catálogo te lleva al PDF y la ficha te indica qué página revisar.

## 1. Qué replicar, historia del proyecto y qué queda por hacer

### Por qué se escogieron estos referentes (visión y línea de tiempo)

**Replicar el mecanismo de Kalagi [25].** Todo partió de implementar una primera versión pequeña del arreglo *output-stationary* (OS), con pesos y activaciones en buffers locales, control por registros y separación explícita de transferencia y cómputo. El caso matricial publicado sirve de prueba de integración (`GEMM-4x4`). Su Basys 3, RV32IM propio y acumulador de 64 bits pasan en XLR8ML a **Nexys A7-100T**, un ecosistema abierto seleccionado y un contrato **INT8/INT32** con comprobación bit a bit (`0` errores frente a software). [Kalagi, secs. 3, 5–7 y 9.1](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf)

**Aporte principal propuesto.** Caracterizar en placa el **punto de cruce de la delegación**. Medir desde qué tamaños, reutilización de datos y costo de transporte el periférico reduce los ciclos respecto al mismo operador INT8 en software. Después, cambiar un solo mecanismo de movimiento de datos o *dataflow* por vez y cuantificar cuánto cambia ese umbral, la ocupación de LUT/FF/BRAM/DSP y la energía estimada por SAIF. El resultado que se puede defender es una curva de latencia, recursos y energía con regiones donde cada ruta funciona mejor, más una explicación exacta del tráfico y los ciclos responsables (y cuándo pesa la ley de Amdahl al pasar a redes completas).

**Elección inicial y contraste de SoC (`NEORV32-SoC` vs. `PULPissimo-Ref`).** El candidato inicial a ecosistema fue **NEORV32** porque **Sainz [15]** ofrece evidencia directa sobre XBUS, Stream, CFS y CFU en el mismo entorno. El **Plan TG sec. 6.3** exige contrastarlo con **PULPissimo** (`PULPissimo-Ref`) antes de decidir por ruta de memoria y acople, costo de transferencia en C/C++ (`AXI-Echo` común), toolchain/simulación y ocupación base en la FPGA. CFU Playground queda como herramienta de perfilamiento exploratorio (secs. 5.4 y 6.1). En la ejecución física/simulada en Nexys (variante de `24 KiB`), `PULPissimo-Ref` consumió `84,78 %` de LUT (`53.748`), dejó `WHS −0,276 ns` (`154` violaciones de *hold*) y se detuvo en `0 ps` en XSim, por lo que el trabajo continuó sobre **`NEORV32-SoC`**. [Sainz, secs. II–IV](../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf) · [Plan TG, secs. 5.4 y 6.3](<Plan TG-26-ii (1).pdf#page=13>) · [Comparación NEORV32–PULPissimo](03_Comparacion_NEORV32_PULPissimo.md)

**Línea evolutiva de la tesis (del arreglo aislado al modelo completo `ECG-AFib`).**
1. **Transporte base y contrato aritmético:** **Sainz [15]** + `AXI-Echo` midieron el bus XBUS–AXI4; **Kalagi [25]** fijó `GEMM-4x4`; **Shanker y Teo / ZTA‑Q** fijaron el oráculo bit a bit INT8/INT32 y **Sabatini et al.** el barrido para hallar el punto de cruce.
2. **Dataflows y capas reales de `VWW`:** **Park [9], Chen/Eyeriss, Lesniak y Fornt** guiaron la comparación **OS vs. WS vs. RS**, la generación de ventanas en línea (`im2col`), el producto punto **`dot4`** (`PULP-NN`) en CFU y la requantización INT8 segmentada en hardware (`VWW-1x1` y `VWW-3x3`). Ese hito reveló una tensión clave: `VWW-3x3` acelera la capa aislada (`731.064` ciclos, `11,82×` vs. C), pero consume **`24.713 LUT` (`39,0 %` de la Nexys)** y `MobileNetV1` (`28` capas, con `13` *depthwise* = `10,66 %` de las MACs, dominio de **Yıldırım y Öztürk [17]**) no cabe como evaluación end-to-end ligera en un único diseño compacto de `64 KiB` sin cambiar el enfoque.
3. **Salto end-to-end y fundamento arquitectónico (`ECG-AFib` + Colombo et al., 2026):** Para estudiar una inferencia real completa de principio a fin bajo restricción estricta de área y memoria en `NEORV32-SoC`, se adoptó **`ECG-AFib`** de **Fajardo et al. [19]** (`CNN1` y `CNN4`, `Conv1D K=16`, `IMEM/DMEM 64 KiB`). Al medir `AFib-Bal` (`16×2` deslizante en `1,5` BRAM, `4.400 LUT`), quedó expuesto el límite de **Amdahl**: la `Conv1D` aceleró `31,39×` vs. C (`15,96 %` del total), mientras el **`84,04 %` restante en CPU** (`MaxPool/AvgPool`, `PreAct ReLU`, `Residual Add`, `Dense`) dominaba `T_E2E`. Con base en **Colombo et al. (2026)** —que demuestran en clústeres RISC-V por qué la especialización pura sufre en fases escalares/control si no se desacopla o asiste el flujo completo—, nacieron las versiones hermanas **`AFib-MinArea`**, **`AFib-Bal`**, **`AFib-MaxEff16`** (`+Vec`, `−65,6 %` tiempo no-Conv) y **`AFib-MaxEff32`**.
4. **Próximos referentes por integrar:** Para romper el cuello restante de escritura/lectura MMIO palabra por palabra (`push`/`read`/`vec`), los siguientes referentes naturales son la memoria *scratchpad* dual-port (**SynapticCore-X**, **Vijayaraghavan et al.**) y ráfagas DMA AXI4 dedicadas (**Kalagi [25]**, **cgra4ml**), además de doble reloj si se explora `F_max > 110 MHz` (**ProCon-V**, **DARKSIDE**) y de la validación pendiente de `Dense(1026→3)`, `CNN4` E2E y placa física Nexys A7-100T.

| Referente | Papel en la línea de tiempo de XLR8ML | Estado |
|---|---|---|
| **Kalagi et al. [25] (2026)** | Ancla OS `4×4` y periférico con DMA. Su Basys 3 y acumulador de 64 bits pasan en XLR8ML a Nexys A7-100T, `NEORV32-SoC` y contrato INT8/INT32 bit-exacto. [secs. 5.1–5.3, 6.2, 7.6 y 9.1](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf) | **Replicado** (`GEMM-4x4`, barrido OS hasta `8×8`) |
| **Sainz-Estébanez et al. [15] (2024)** | Comparación de XBUS, Stream, CFS y CFU en NEORV32 mediante cargas de integración. Fijó la línea base del bus para ampliar a `AXI-Echo`. [sec. IV, tabla II](../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf#page=5) | **Replicado** (`sainz_wishbone` + `AXI-Echo`) |
| **Sabatini et al. (2026)** | Antecedente del punto de cruce en Kria KV260. Aportó el protocolo para barrer tamaños e intensidad separando medición de predicción. [Ficha y localizadores](02_Fichas_tecnicas.md#sabatini-et-al-2026) | **Reproducido y adaptado** (`sabatini_kv260` + cruces XLR8ML) |
| **Shanker y Teo (2026) / ZTA-Q (2026)** | Orientan el oráculo, la verificación bit a bit de intermedios INT32 y la requantización exacta INT8 por canal en FPGA. [Shanker y Teo, secs. 3.3, 3.7 y 3.9](../04_Optimizaciones_TinyML_y_Modelos/Shanker_Teo_2026_Integer_Intelligence.pdf) · [ZTA-Q, sec. III](../03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf#page=3) | **Integrado en RTL/oráculo** (falta grafo TFLite completo de ZTA-Q) |
| **Park [9], Chen/Eyeriss, Lesniak y Fornt** | Modelo Roofline (Park), flujo *Row-Stationary* (Eyeriss/Lesniak) y `im2col` en línea (Fornt) para eliminar expansión en CPU. [Park, secs. III–V](../02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf) · [Lesniak, secs. 3–4](../02_Fundamentos_Dataflow_y_Roofline/Row_stationary_mejorado_acelerador_CNN_2024.pdf) · [Fornt, sec. II](../02_Fundamentos_Dataflow_y_Roofline/GeMM_im2col_en_linea_2023.pdf) | **Evaluado** en `VWW-3x3` (OS vs. WS vs. RS y franja compacta) |
| **Garofalo et al. (`PULP-NN` / `PULPissimo-Ref`)** | Primitiva `sdotp4` (base de `dot4` CFU) y plataforma alternativa RISC-V evaluada bajo sec. 6.3. [PULP-NN](../03_RISCV_Integracion_y_Runtimes/PULP_NN_Garofalo_et_al.pdf) · [Comparación](03_Comparacion_NEORV32_PULPissimo.md) | **`dot4` medido; `PULPissimo-Ref` descartado** |
| **Yıldırım y Öztürk [17] (2025)** | Rival bibliográfico en la misma Nexys. Su CFU fusiona convoluciones separables (`−87 %` movimiento de datos sin búfer intermedio). [secs. IV–V, tablas II–IV](../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf#page=8) | **Pendiente de réplica** si se cubren capas *depthwise* de VWW |
| **Fajardo et al. [19] (2025, `ECG-AFib`)** | Carga médica real (`CNN1` y `CNN4`, `Conv1D K=16`) para validar inferencia E2E completa y tradeoff recursos ↔ tiempo ↔ energía en Nexys. [PDF](../04_Optimizaciones_TinyML_y_Modelos/Deteccion_fibrilacion_atrial_modelos_ligeros_2025.pdf) | **`CNN1` E2E completado (4 versiones)**; `CNN4` E2E pendiente |
| **Colombo et al. (2026)** | Compara SIMD/MIMD (`PULP`), *streaming* (`Snitch SSR+FREP`) y vectorial (`Spatz`) en 22 kernels; explica límite von Neumann y sensibilidad al control irregular. [PDF](../03_RISCV_Integracion_y_Runtimes/Colombo_et_al_2026_Matching_Architecture_to_Workload_arXiv_2611.25947v1.pdf#page=1) | **Integrado al marco teórico** (`AFib-MaxEff16/32`) |
| **SynapticCore-X (2025) / Vijayaraghavan / cgra4ml** | Referentes por venir para sustituir copias MMIO palabra a palabra por *scratchpad* BRAM dual-port compartida o maestro DMA AXI4 en ráfagas. [SynapticCore-X](../01_Anclas_de_Replicacion_FPGA_RISCV/SynapticCore-X_arXiv_2511.12616v1.pdf) · [Pendientes](02_Fichas_tecnicas.md#referencias-pendientes-de-consensus-y-otras-guías) | **Próxima línea de arquitectura** |

El [reporte de Consensus](Material_de_consulta/Busqueda_y_contexto/Consensus_Constraint_Matched_RISCV_TinyML_FPGA_Papers.pdf#page=3) permitió preseleccionar trabajos por placa, integración y disponibilidad. Los [PDF y fichas](01_Catalogo_de_lecturas.md) respaldan las decisiones y permiten verificar el alcance de sus cifras.

### Evidencia disponible y decisión que permite tomar

| Paso | Evidencia | Qué aporta a la arquitectura |
|---|---|---|
| Reejecución de los bancos de Sainz | Wishbone y CFU con los bancos de referencia. | Fija una latencia de referencia para invocar y transportar datos. `AXI-Echo` amplía la prueba a `4–1.024 B`. [Reproducciones](../../README.md#reproducciones-de-referencia) · [AXI-Echo](../../experiments/axi_echo/README.md) |
| Reimplementación adaptada de Kalagi | Arreglo `GEMM-4x4` OS, pruebas INT8/INT32 aisladas e integración en `NEORV32-SoC`. | Verifica el costo de cómputo de la tesela y permite medir por separado la ruta completa de despacho. [Arreglo aislado](../../experiments/kalagi_os4x4/README.md) · [GEMM integrado](../../experiments/axi_gemm/README.md) |
| Tamaño del arreglo OS | Se midieron 4×4, 4×8, 8×4 y 8×8 con `K=8`. El 8×8 usa 64 DSP y necesita 23 ciclos para 64 salidas. | El modelo VWW separa cómputo, bytes y costo de área. El 8×4 reduce recargas con 32 DSP. [Barrido y modelo](../../experiments/kalagi_os4x4/README.md#barrido-de-tamaño-del-arreglo) |
| Flujos OS, WS y RS | Tres variantes 8×4 verificadas en XSim con 1.944 acumulados aislados y 384 por AXI desde `NEORV32-SoC`. | Para 3×3, RS reduce 58,3 % las lecturas locales de activaciones. El mejor modo por AXI fue OS con 4,76× frente a C para la franja INT32. [Reporte](../../experiments/conv_dataflows/README.md) |
| Ventanas 3×3 generadas en el periférico OS | Con los mismos pesos residentes y copia por CPU, ambas rutas obtuvieron 128 acumulados exactos. Se comparó expandir las ventanas en CPU frente a enviarlas como franja compacta. | A través de AXI, las activaciones bajaron de 576 a 240 B por franja. Para cuatro franjas, la ruta pasó de 42.639 a 16.855 ciclos, con 73 ciclos de arreglo por franja. [Reproducción y resultados](../../experiments/conv_dataflows/README.md#ventanas-33-generadas-en-el-periférico) |
| Primera 3×3 de VWW, paso 2 | Pesos aprendidos, activaciones sintéticas y cuatro franjas que incluyen el borde. Ambas rutas produjeron 256 acumulados exactos. | La carga de activaciones bajó de 216 a 156 B alineados por tesela. Se midieron 51.104 frente a 24.136 ciclos con preparación y 30.680 frente a 24.080 con los búferes listos. [Resultados y referencia LiteRT](../../experiments/conv_dataflows/README.md#primera-capa-33-de-vww-paso-2) |
| Primera `VWW-3x3` completa | Las tres rutas verificaron 18.432 salidas INT8 exactas frente a LiteRT. Con requantizador HW segmentado (Bloque A), bajó de `8,64 M` (C directo) y `2,41 M` (ventanas) a `731.064` ciclos (`11,82×` vs. C). | Con la generación común incluida antes de hardware-requant, C tomó 11.432.886 ciclos, AXI expandido 8.561.642 y AXI compacto 6.623.402 (54,2 % posproceso). La versión con requantizador HW costó `24.713 LUT` (`39,0 %`), motivando el giro a `ECG-AFib`. [Resultados](../../experiments/conv_dataflows/README.md#primera-capa-33-recorrido-completo) · [Matriz](../../results/design_matrix/README.md) |
| Reproducción del análisis de Sabatini | Barrido de los datos publicados de la Kria KV260. | Establece el método para buscar regiones de ventaja. Las mediciones de XLR8ML usan su propio RISC-V, transporte y carga. [Reproducción](../../results/sabatini_kv260/README.md) |
| Medición propia de `VWW-1x1` | Capa puntual del modelo de referencia, con desglose de fases y 17 corridas de ocupación y residencia en XSim. | La requantización toma el 67,3 % del total instrumentado. Con un bloque y recarga inicial, C gana con un píxel activo y AXI gana desde dos en los casos ensayados. Con 16 bloques completos y una carga de pesos, AXI reduce 13,9 % frente al control que recarga por bloque. [Fases](../../experiments/vww_axi/README.md#desglose-de-16-bloques) · [Barrido](../../experiments/vww_axi/README.md#barrido-de-residencia-de-pesos-y-punto-de-cruce) |
| CFU NEORV32 `dot4` | Con 16 bloques y 1.024 salidas exactas, C tomó 245.931 ciclos, AXI 164.319 y CFU 174.408, incluida la preparación de pesos. | El resultado mide el costo de invocar la instrucción con los mismos datos y el mismo postproceso que las rutas C y AXI. [Comparación de tres rutas](../../experiments/vww_axi/README.md#cfu-con-producto-punto-de-cuatro-pares) |
| Viabilidad de DMA (`AXI-Echo` + DMA) | Bucle `AXI-Echo` desde DMEM hasta AXI y de vuelta usando el DMA de NEORV32 (`neorv32_dma`). | En XSim, copiar por CPU gana hasta 256 B por sentido (`3.346` vs. `3.452` cic). DMA gana a 1.024 B (`12.220` vs. `13.138` cic). Justifica probar DMA al agrupar transferencias del operador. [Prueba DMA](../../experiments/axi_dma_probe/README.md) |
| DMA en la convolución 3×3 OS 8×4 | CPU y DMA usaron los mismos operandos preempaquetados y verificaron 128 acumulados exactos por ruta. | CPU tomó 16.868 ciclos y DMA con dos cargas tomó 18.452. Empaquetar aparte tomó 6.773 ciclos para cuatro franjas. [Medición y reproducción](../../experiments/conv_dataflows/README.md#transporte-serializado-en-la-franja-os-84) |
| DMA de carga y CPU de lectura | Se midió la ruta mixta en la franja 3×3 y en 16 bloques de `VWW-1x1` con pesos residentes. | Con 528 B de carga ganó la ruta mixta por 56 ciclos de franja (1,3 %). Con 32 B por bloque VWW, la ruta mixta añadió 5.840 ciclos (3,5 %). [3×3](../../experiments/conv_dataflows/README.md#dma-de-entrada-y-lectura-por-cpu) · [VWW](../../experiments/vww_axi/README.md#dma-de-activaciones-con-pesos-residentes) |
| Requantización INT8 en el periférico `VWW-1x1` | En 16 bloques, las dos rutas por CPU devolvieron 1.024 salidas INT8 exactas con el oráculo cotejado con LiteRT. | La latencia bajó de 183.407 a 50.768 ciclos incluida la configuración. El retorno útil bajó de 4.096 a 1.024 B. [Medición y reproducción](../../experiments/vww_axi/README.md#requantización-int8-en-el-periférico) |
| Salida INT8 segmentada en la capa `VWW-1x1` completa | 36.864 salidas exactas con la referencia cotejada con LiteRT. La ruta pasó de 5.910.391 a 1.569.168 ciclos y de 147.456 a 36.864 B útiles de retorno. | El margen de setup del periférico aislado pasó de −19,042 ns en el diseño combinacional a +0,775 ns a 100 MHz en el segmentado. Ocupa 2.920 LUT, 3.636 FF y 20 DSP. [Capa completa segmentada](../../experiments/vww_axi/README.md#requantización-segmentada) · [Área y temporización](../../experiments/vww_axi/README.md#área-y-temporización-del-periférico) |
| Salida INT8 segmentada en el SoC para la Nexys (`VWW576`) | XSim verificó 1.024 salidas exactas de 16 bloques. Los ciclos bajaron de 376.015 a 82.097 con copia por CPU en las dos rutas (`105 mW` SAIF). | La implementación cerró a 100 MHz con +0,848 ns de setup y +0,024 ns de hold (`VWW16` en matriz: `4.428 LUT`, `16 DSP`, `WNS +0,909 ns`). El bitstream contiene el firmware de 576 bloques. [Medición](../../board/neorv32_bringup/README.md#salida-int8-segmentada-en-el-soc) · [Tcl reproducible](../../board/neorv32_bringup/README.md#regenerar-el-bitstream-con-el-tcl-y-la-imem-archivada) |
| Costo de la variante residente | Dos implementaciones VWW con el mismo SoC, arreglo e imagen IMEM para aislar el cambio en el destino AXI. | Los cuatro bancos elevan el diseño de 4.199 a 8.312 LUT y ambas variantes cierran a 100 MHz. La primera validación física parte de un banco. [Comparación de implementación](../../experiments/vww_axi/results/resident-b-nexys/README.md) |
| Preparación física y elección del SoC (`sec. 6.3`) | `NEORV32-SoC` con `GEMM-4x4` cerró a 100 MHz. El top pasó pruebas de `AXI-Echo`, `GEMM-4x4` y `VWW-1x1` en XSim. `PULPissimo-Ref` (24 KiB) quedó con violaciones de hold (`−0,276 ns`). | El presupuesto de LUT (`53.748` en `PULPissimo-Ref` vs. ~`4,2–6,4 k` en `NEORV32-SoC`) cerró la elección de SoC. `AXI-Echo` común aporta 15 mediciones exactas en NEORV32; `PULPissimo-Ref` quedó en `0 ps` en XSim. [AXI-Echo común](../../experiments/soc_echo_common/README.md) · [Proyecto de placa](../../board/neorv32_bringup/README.md) · [Comparación de plataformas](03_Comparacion_NEORV32_PULPissimo.md) |
| Familia `ECG-AFib` E2E (`AFib-MinArea`, `Bal`, `MaxEff16`, `MaxEff32`) | Cuatro implementaciones completas de `CNN1` E2E en `NEORV32-SoC` con paridad bit a bit (`0` errores), bitstream, `report_methodology` y potencia SAIF posruteo. | Expone el tradeoff completo: de `3.291 LUT / 16 DSP / 4,43 M cic / 5,36 mJ` (`AFib-MinArea`) a `5.031 LUT / 40 DSP / 1,65 M cic / 2,11 mJ` (`AFib-MaxEff16`, **`12,06 inf/s/kLUT`**, `−65,6 %` tiempo CPU no-Conv) y `6.350 LUT / 72 DSP / 1,56 M cic / 2,07 mJ` (`AFib-MaxEff32`). [Matriz de diseños](../../results/design_matrix/README.md) · [Experimento AFib](../../experiments/afib_1d/README.md) |

### Prioridad experimental de transporte y postproceso (evolución)

1. **Transporte y reutilización entre franjas (`VWW` → `ECG-AFib`).** En `VWW-3x3`, el DMA ganó levemente al cargar 528 B; en `VWW-1x1`, transferencias de 32 B perdieron frente a CPU por el sondeo. En `ECG-AFib`, la ventana deslizante temporal `16×2` en `1,5` BRAM bajó el costo respecto a `VWW-3x3` en `−82,2 %` LUT (`4.400` vs. `24.713` LUT). Al persistir la copia MMIO palabra por palabra, el cuello restante está en la frontera DMEM ↔ acelerador. [Ensayo 3×3](../../experiments/conv_dataflows/README.md#dma-de-entrada-y-lectura-por-cpu) · [Ensayo VWW](../../experiments/vww_axi/README.md#dma-de-activaciones-con-pesos-residentes) · [DORY, sec. IV](https://arxiv.org/html/2008.07127v3#S4)
2. **Postproceso y operadores escalares (Amdahl resuelto parcialmente).** En `VWW-1x1` (`16` bloques), el postproceso INT8 en software consumía `123.439` de `183.407` ciclos (`67,3 %`); moverlo a hardware segmentado (`VWW576`) redujo la latencia SoC a `82.097` ciclos (`−78,2 %`). En `ECG-AFib` (`AFib-Bal`), la `Conv1D` tomaba solo `15,96 %` (`586.478` de `3.674.693` ciclos); `AFib-MaxEff16` aceleró `MaxPool/AvgPool`, `PreAct ReLU` y `Residual Add` con **`+Vec`**, bajando los ciclos no-Conv en **`−65,6 %`** (`3,09 M → 1,06 M`). [Ensayo INT8](../../experiments/vww_axi/README.md#requantización-segmentada) · [Implementación Nexys](../../board/neorv32_bringup/README.md#prototipo-integrado-a-100-mhz) · [ZTA-Q, secs. II-B–II-C](https://arxiv.org/html/2610.01867v1#S2.SS2)
3. **Pendientes inmediatos del sistema.** Validar los bitstreams archivados en la Nexys A7-100T física al detectar JTAG, evaluar BRAM dual-port compartida o maestro DMA AXI4 con ráfagas `INCR` para bajar de `1,56 M` ciclos en `ECG-AFib`, y cerrar `Dense(1026→3)` junto a `CNN4` E2E. [Comparación sec. 6.3](03_Comparacion_NEORV32_PULPissimo.md) · [Procedimiento de placa](../../board/neorv32_bringup/README.md)

### Estado actual en `ECG-AFib` (`CNN1` E2E en `NEORV32-SoC`)

#### Paper ancla de diseño del SoC (Colombo et al., 2026)

*Matching Architecture to Workload: Comparing RISC-V Parallel Accelerators for Energy-Efficient Embedded Computing*. Luca Colombo, Luigi Ghionda, Amirhossein Kiamarzi, Yvan Tortorella, Riccardo Giunti, Niccolò Giuliani, Samuele Colmi, Angelo Garofalo, Giuseppe Tagliavini y Davide Rossi, arXiv:2611.25947v1 (noviembre de 2026). SHA-256 `2e41ec23366a52ff9f2ef02fad50c0c6b153ea306fc520e4d6a7559dffee17b1`.

- **Memoria e interconexión:** Analizan tres clústeres RISC-V abiertos en GlobalFoundries GF12 (`500 MHz` P&R): `PULP Cluster` (8 núcleos RI5CY + red logarítmica, `0,396 mm²`, `810 MHz`), `Snitch Cluster` (8+1 RV32IMAF + 3 SSR + FREP, `0,456 mm²`, `827 MHz`) y `Spatz` (VPU RVV 1.0 + 8 FPUs + VRF compartida, `0,299 mm²`, `846 MHz`), todos con TCDM L1 de `128 KiB` en `16` bancos y buses AXI anchos (`512 bits` DMA vs. `32 bits` core en Snitch/Spatz). Muestran cómo la topología de acceso y la complejidad de interconexión (p. ej. `27 %` del área en Snitch) limitan frecuencia y potencia. [secs. 3, 6.1–6.2, pp. 3–5 y 10–12](../03_RISCV_Integracion_y_Runtimes/Colombo_et_al_2026_Matching_Architecture_to_Workload_arXiv_2611.25947v1.pdf#page=10)
- **Acoplamiento y dataflow:** Sobre 22 kernels (LA, DSP, ML, LLM), ninguno gana en todo: en `Conv3x3` densa, `Snitch` (`2.284` cic, `44,33 %` util.) y `Spatz` (`2.189` cic, `46,25 %` util.) superan ampliamente a `PULP` (`6.302` cic, `16,07 %` util.) porque SSR/FREP y ventana deslizante sacan los `load/store` de la ruta crítica; además `Spatz` consume casi la mitad de potencia (`42 mW` vs. `64 / 77 mW`). Sin embargo, en kernels irregulares o dependientes de control, la utilización de `Spatz` cae hasta `2,08 %`, dando la razón a una arquitectura híbrida en FPGA. [secs. 4, 5.3.2, 6.3, 7–8, pp. 5–9 y 12–15](../03_RISCV_Integracion_y_Runtimes/Colombo_et_al_2026_Matching_Architecture_to_Workload_arXiv_2611.25947v1.pdf#page=8)
- **Cuantización y método:** Su estudio compara en ASIC 12 nm con kernels FP32 de laboratorio (y esfuerzo ASM de hasta `37,28 %` en Spatz), sin cuantización INT8/INT32 ni validación E2E en FPGA de bajo costo. XLR8ML traslada esas lecciones a la **Nexys A7-100T** manteniendo contrato entero bit a bit (`0` errores vs. Python/LiteRT), timing posruteo y potencia SAIF posimplementación sobre **`ECG-AFib`** y `NEORV32-SoC`. [secs. 5.5 y 9, pp. 10 y 15](../03_RISCV_Integracion_y_Runtimes/Colombo_et_al_2026_Matching_Architecture_to_Workload_arXiv_2611.25947v1.pdf#page=10)

#### Resultados ya completados y archivados en `ECG-AFib` (paridad bit a bit `0` errores)

Todas las versiones siguientes tienen bitstream (`xlr8ml-integrated.bit`), potencia SAIF posruteo y simulación E2E `CNN1` (`logits=[46, 1, 1]`, `stage_xor=a8a444b4` vs. `20.639.810` ciclos SW en NEORV32 `-O3`) en [results/design_matrix/](../../results/design_matrix/README.md):

| Versión | Configuración | LUT (%) | DSP | WNS (ns) · `f_max` | Ciclos E2E `CNN1` (`Conv` + `NoConv`) | `inf/s` (`inf/s/kLUT`) | SAIF (`mW`) · Energía (`mJ/inf`) |
|---|---|---|---|---|---|---|---|
| **`AFib-MinArea`** | `8×1`, `PIPE=0`, sin Vec | `3.291` (`5,2 %`) | `16` | `+0,911` · `110,0 MHz` | `4.428.951` (`1,34 M` + `3,09 M`) | `22,58` (`6,86`) | `121 mW` (`36` din) · `5,36 mJ` |
| **`AFib-Bal`** | `16×2`, `PIPE=0`, sin Vec | `4.400` (`6,9 %`) | `40` | `+0,580` · `106,2 MHz` | `3.674.693` (`0,59 M` + `3,09 M`) | `27,21` (`6,18`) | `125 mW` (`40` din) · `4,59 mJ` |
| **`AFib-MaxEff16`** | `16×2`, `PIPE=1`, **`+Vec`** | `5.031` (`7,9 %`) | `40` | `+0,549` · `105,8 MHz` | `1.648.355` (`0,59 M` + `1,06 M`) | `60,67` (**`12,06`**) | `128 mW` (`43` din) · **`2,11 mJ`** |
| **`AFib-MaxEff32`** | `32×2`, `PIPE=1`, **`+Vec`** | `6.350` (`10,0 %`) | `72` | `+0,719` · `107,8 MHz` | **`1.558.746`** (`0,50 M` + `1,06 M`) | **`64,15`** (`10,10`) | `133 mW` (`48` din) · **`2,07 mJ`** |

- **`PULPissimo-Ref` (24 KiB):** `53.748` LUT (`84,78 %`), `WHS −0,276 ns` (`154` violaciones de hold), `AXI-Echo` en `0 ps` en XSim → descartado. [Informes](Material_de_consulta/PULPissimo_v7.0.0_Nexys/l2_24k/utilizacion_enrutada.rpt) · [Comparación](03_Comparacion_NEORV32_PULPissimo.md)

#### Evaluación actualizada de las diez sugerencias y literatura documentada

| Sugerencia | Estado real en XLR8ML | Literatura documentada en `TG_Lectures` con ideas afines | Veredicto actual |
|---|---|---|---|
| **1. Scratchpad compartido / TCDM** | **Prototipo en `experiments/afib_scratchpad`.** `Conv1D` lee las activaciones y escribe la salida en DMEM por un segundo puerto. La CPU despacha las teselas y carga los pesos por MMIO. | **Colombo et al. (2026)** (TCDM de 128 KiB), **SynapticCore-X (Parameshwara, 2025)** (BRAM dual-port) y **AMD UG473** (puertos y colisiones en Artix-7). | **−21,65 % E2E** frente al control MMIO recompilado, paridad en XSim y cierre a 100 MHz. [Contrato y comparación](../../experiments/afib_scratchpad/README.md) |
| **2. Maestro de bus / DMA autónomo** | **Prototipo DDR2.** Maestro AXI4 propio con ráfagas de hasta 32 palabras. El DMA interno de NEORV32 se conserva como control por palabra. | **Kalagi et al. (2026)** (DMA scatter-gather AXI4 en Artix-7), **cgra4ml (2026)** (DMA AXI open-source, sin PDF aún), **Colombo et al. (2026)** (DMA en Snitch/Spatz) y **SynapticCore-X (2025)** (ráfagas DMA configurables). | En XSim, las ráfagas redujeron **1,16 %** el tiempo completo de CNN1 frente a DDR2 por palabra. El control con entrada residente en BRAM fue más rápido. [Área, capacidad y mediciones](../../experiments/ddr2_burst_dma/README.md) |
| **3. Interleaving / multi-banco (`16` lanes)** | **Resuelto sin multi-banco.** `AFib` usa 1 buffer circular BRAM + registro de desplazamiento; 4 bancos en registros LUT (`VWW-1x1`) duplicaron LUTs por `−13,9 %` ciclos. | **Colombo et al. (2026)** (16 bancos TCDM), **Vijayaraghavan et al. (2026)** (hasta 16 bancos) y **Eyeriss / Chen et al. (2017)** (reutilización en registro local). | **Descartado** asignar 1 banco por lane en FPGA. |
| **4. Fusión de capas / retención** | **Parcial.** `Conv1D + Requant INT8 + ReLU` ya están fusionados; falta frontera `Conv1D → Pool/Add` sin volver a DMEM. | **Yıldırım y Öztürk (2025)** (fusión píxel a píxel *zero-buffer* en Nexys, `−87 %` tráfico), **Zong et al. (2026)** (*Fused Systolic Array*) y **FlexViT (2026)**. | **Pendiente después de ventana compartida.** |
| **5. Empaquetado, ancho y bursts** | **Empaquetado 32 bits (`4×INT8`) HECHO** en `VWW576`, `Conv2D` y `ECG-AFib`. Ráfagas AXI4 (`INCR`) y ancho >32 bits **pendientes** por límite de XBUS (`32 bits`). | **Colombo et al. (2026)** (DMA 512 bits en Snitch vs. 32 bits en core), **SynapticCore-X (2025)** (ráfagas DMA), **ZTA-Q (Li et al., 2026)** y **Kalagi et al. (2026)**. | **32 bits empaquetado cerrado.** Bursts AXI4 solo con maestro propio / BRAM ancha. |
| **6. DMA selectivo y doble búfer** | **Cruce DMA/CPU YA MEDIDO** (CPU gana `<= 256 B`, DMA desde `1.024 B`). Doble búfer **pendiente** por falta de transferencia autónoma que solapar. | **Kalagi et al. (2026)** (propone doble búfer de pesos), **Sabatini et al. (2026)** (cruce CPU–FPGA en KV260), **Wang RINE (2026)** (doble búfer por bloques) y **Colombo et al. (2026)**. | **Doble búfer en espera** hasta tener DMA autónomo o BRAM dual-port. |
| **7. Reducir sondeo / setup** | **Parcialmente hecho.** `ECG-AFib` carga pesos 1 vez por capa; IRQ / `done` por DMA sigue pendiente. | **Anuradha et al. (2026)** (FSM AXI4-Lite de 3 estados en PicoRV32, sin PDF), **Kumar et al. (2025)** (RISC-V + NVDLA *bare-metal*, sin PDF) y **Colombo et al. (2026)** (SSR/FREP). | **Suficiente en MMIO actual.** IRQ solo si se añade DMA largo. |
| **8. Pool / ReLU / Add / Dense / Requant** | **HECHO salvo `Dense`.** `AFib-MaxEff16/32` acelera `MaxPool/AvgPool`, `PreAct ReLU` y `Residual Add` (`−65,6 %` tiempo CPU no-Conv1D, `0` errores). | **ZTA-Q (Li et al., 2026)** (postproceso INT8 exacto en Artix-7), **Shanker y Teo (2026)** (aritmética bit a bit), **Manor y Greenberg (2022)** (NPU TFLM) y **Fajardo et al. (2025)** (`ECG-AFib`). | **Hecho para Pool/ReLU/Add/Requant.** Pendiente evaluar `Dense(1026→3)`. |
| **9. Red logarítmica vs. crossbar / BRAM** | **Descartado.** Para 1 CPU + 1 acelerador, una BRAM dual-port cuesta mucha menos lógica en FPGA. | **Colombo et al. (2026)** (red logarítmica vs. crossbar en ASIC) y **Vijayaraghavan et al. (2026)** (interconexión multi-IP en FPGA). | **Descartado** en Nexys A7-100T. |
| **10. Contraste `Ibex` vía `PULPissimo-Ref`** | **Bloqueado / Descartado.** `PULPissimo-Ref` incumplió hold (`−0,276 ns`) y quedó en `0 ps` en XSim. | **Colombo et al. (2026)** y **PULP-NN / DARKSIDE (Garofalo et al., 2022)** (clústeres RI5CY/CV32E40P orientados a ASIC). | **Descartado** como plataforma objetivo. |

#### Qué falta por integrar de `TG_Lectures` (inventario vs. experimentación)

La auditoría directa de la biblioteca (`74 PDFs` físicos, `68` distintos por SHA-256) muestra **cero PDFs técnicos sin catalogar** tras incorporar a Colombo et al. (2026) (`54` en carpetas `01_`–`05_` ya con ficha en [Fichas técnicas](02_Fichas_tecnicas.md), `11` auxiliares en `99_` y `6` copias binarias en `Copias_SHA256/`). Lo pendiente se divide claramente en **adquisición documental** vs. **extensiones experimentales**:

- **Referencias sin PDF físico en la carpeta (`22` citas):** `8` citas bibliográficas del Plan TG (`3, 4, 5, 6, 11, 20` [*González, Villamizar y Fajardo CNN UIS*], `21` [*Duran et al.*], `24`) y `14` de la búsqueda de *Consensus* / otras guías (`RVCar`, `Anuradha`, `Borras`, `Nguyen`, `Vijayaraghavan`, `BARVINN`, `Shang`, `Huang`, `He`, `FlexViT`, `cgra4ml`, `Kumar`, `Kalay`, `SPEED`). [Detalle en catálogo y fichas pendientes](02_Fichas_tecnicas.md#referencias-pendientes-de-consensus-y-otras-guías)
- **Trabajos ya leídos de `TG_Lectures` cuyas ideas técnicas siguen abiertas (extensiones futuras, no bloqueantes para cerrar `ECG-AFib`):**
  1. **Memoria dual-port y DMA *scatter-gather* (`SynapticCore-X`):** Patrón de *scratchpad* dual-port en SystemVerilog y maestro DMA AXI4 propio para atacar el cuello MMIO en `ECG-AFib`. [Ficha SynapticCore-X](02_Fichas_tecnicas.md)
  2. **Desacoplo de reloj CPU/acelerador (`ProCon-V`, `DARKSIDE`, `Lu PCMA`, `Sabih`):** En reloj único el SoC topa en ~`106–110 MHz`; separar dominios (`CDC`/FIFO asíncrono) es una vía futura si se busca escalar frecuencia del arreglo sin tocar el core.
  3. **Fusión *depthwise* y compilación TFLite de 28 capas (`Yıldırım y Öztürk`, `ZTA-Q`, `Manor & Greenberg`):** Necesarios solo si se retoma **`VWW` completo** más allá de `VWW-3x3` y `VWW-1x1`.
  4. **Comparadores médicos ECG alternativos (`Kim TinyCES 2023`, `Oliveira/Coutinho 2025`, `NN2FPGA 2025`):** Contrastan latencia, área y energía frente a `ECG-AFib` (`CNN1`/`CNN4`) si se amplía la sección experimental médica.

#### Qué queda realmente pendiente en la implementación (Backlog actualizado)

| Prioridad | Qué hacer | Criterio de cierre | Archivos / carpetas |
|---|---|---|---|
| **1. Validar en placa Nexys A7-100T** | Conectar la Nexys por USB-JTAG, programar los bitstreams archivados (`AFib-MinArea`, `AFib-Bal`, `AFib-MaxEff16`, `AFib-MaxEff32`, `VWW576`) y capturar UART (`19200 8N1`). | Confirmar paridad funcional, frecuencia real (`100 MHz`) y ciclos medidos frente a XSim. | `board/neorv32_bringup/{check-jtag.tcl,README.md,results/}` |
| **2. Aislar el costo de transporte en `ECG-AFib`** | La comparación `Conv1D` con DMEM dual-port frente al control MMIO está reproducida en XSim. Queda medir `+Vec` y el despacho por separado. | Explicar el costo de las fases restantes con ciclos y transacciones medidos por fase. | [Scratchpad y reproducción](../../experiments/afib_scratchpad/README.md). |
| **3. Cerrar `Dense` y `CNN4` E2E en `ECG-AFib`** | Evaluar descarga de `Dense(1026 → 3)` y correr **`CNN4`** encadenado completo (hoy solo agregado por capas: `5,29 M*`). | Logits y etapas bit a bit exactos y comparación directa SW vs. HW en `CNN4`. | `experiments/afib_1d/{firmware_e2e/main.c,validate_e2e.py}` |
| **4. Opcional: `VWW` completo o `PULPissimo-Ref`** | Solo si se decide ampliar el alcance: implementar capas *depthwise* `3×3` + encadenado de las `28` capas de VWW (`Yıldırım` + `ZTA-Q`), o retomar `AXI-Echo` en `PULPissimo-Ref` si sale de `0 ps`. | Misma paridad bit-exacta contra LiteRT / `AXI-Echo`. | `experiments/{conv_dataflows,vww_axi,soc_echo_common}/` |

## 2. Ruta de conceptos y seguimiento

Cada bloque termina con una evidencia que pueden producir en una hoja, en un testbench o en placa. Marquen una casilla cuando puedan explicarla con su propia medición o ejemplo. Los ejercicios sirven también para diseñar el banco de pruebas.

### A. SoC, acoplamiento y movimiento de datos

**RISC-V** especifica instrucciones y comportamiento visible al software. **NEORV32** es una implementación con core y periféricos. En acoplamiento estrecho, una CFU se invoca desde el camino de instrucciones y puede entregar un resultado al core. El periférico desacoplado recibe comandos por registros **MMIO**, visibles como direcciones. Con MMIO y copia por CPU, el core mueve las palabras. Con **DMA**, un agente mueve el bloque y el CPU coordina y observa la finalización. Los dos caminos pueden usar registros de control. DMA y solapamiento son dos decisiones distintas.

```mermaid
flowchart LR
    C["RISC-V ejecuta C/C++"] -->|"start, estado, dimensiones"| M["Registros MMIO"]
    C -->|"copia programada o configura DMA"| D["Ruta de datos"]
    R["Memoria del sistema"] <-->|"tensores"| D
    D <-->|"teselas"| B["BRAM local"]
    M --> P["Arreglo PE + postproceso"]
    B <--> P
```

- [ ] Dibujar quién produce, transporta y consume una palabra, y quién publica `done`.
- [ ] Explicar qué tiempo puede seguir pagando el CPU cuando la transferencia la hace DMA.
- **Lectura y evidencia:** leer Sainz secs. II–IV y reconstruir la frontera de la tabla II. Proponer una prueba sin operaciones MAC que sólo mida escribir configuración, mover un bloque y esperar. [Sainz](../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf#page=2)

### B. Tecnologías y presupuesto físico

Un **ASIC** puede ajustar SRAM local, buses y red de interconexión al diseño. Una **FPGA** los compone con recursos discretos. LUT y FF pagan control y tuberías, DSP48E1 paga aritmética, BRAM paga capacidad y puertos. DDR2 ofrece capacidad externa con un camino de acceso distinto. En la Nexys, el core, sus memorias, los buffers y la lógica del acelerador comparten el dispositivo. Un porcentaje de BRAM por sí solo deja abiertas capacidad útil, anchura, puertos y bancos.

- [ ] Dibujar la jerarquía memoria de sistema → BRAM → registros y acumuladores. Anotar los puertos simultáneos que exige un arreglo pequeño.
- [ ] Comparar una tabla de ASIC y una de FPGA, indicando qué mide cada una. Distinguir reloj operativo de $F_{\max}$ con temporización verificada.
- **Lectura y evidencia:** Eyeriss JSSC sec. III, tablas IV–V y Yıldırım sec. V, tabla II. Preparar un presupuesto separado para host, arena de tensores y acelerador. [Eyeriss](../02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2017_Acelerador_reconfigurable.pdf#page=9) · [Yıldırım](../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf#page=9)

### C. Aritmética y operadores

Una **MAC** multiplica y suma. Varias MAC realizan la reducción de una salida de GeMM o convolución. Conv2D densa combina vecinos y canales, *depthwise* opera por canal y *pointwise* vuelve a mezclar canales con kernel 1×1. Para XLR8ML, definir pesos, activaciones, sesgo y acumulador, y fijar el kernel de referencia. Confirmar padding asociado al punto cero, multiplicador y desplazamiento por canal, redondeo, saturación y comparación exacta.

- [ ] Dibujar qué representan M, N y K en una Conv2D densa y qué cambia en *depthwise*.
- [ ] Hacer un producto punto pequeño y mostrar pesos, entradas, suma INT32 y salida INT8. Incluir un caso de punto cero y otro de saturación.
- **Lectura y evidencia:** usar Shanker y Teo para estructurar el test de intermedios y el Plan sec. 6.5 para fijar la aprobación. El primer artefacto es un vector reproducible con resultados esperados a cada lado de la requantización. [Shanker y Teo](../04_Optimizaciones_TinyML_y_Modelos/Shanker_Teo_2026_Integer_Intelligence.pdf) · [Plan TG, sec. 6.5](<Plan TG-26-ii (1).pdf#page=14>)

### D. Dataflow, teselas y Roofline

OS conserva la **suma parcial** cerca de la MAC. WS conserva el **peso**. RS explota reuso de filas de pesos y activaciones y gestiona las sumas parciales. NLR ayuda a modelar el extremo sin reutilización local. Una **tesela** es la porción que cabe y se puede alimentar. Para comparar flujos cuenten MAC útiles y bytes en cada frontera. La intensidad es MAC/byte. Roofline acota rendimiento por el menor de dos techos, el de cómputo y el producto de ancho de banda e intensidad.

Ejercicio derivado, con una tesela GeMM INT8 de M=2, N=2 y K=3. Hay 12 MAC. Si se carga una vez cada activación y peso y se devuelve INT8, cruzan 6 + 6 + 4 = 16 bytes útiles, sin sesgo ni configuración. Si cada tensor se transfiere por separado en palabras de 32 bits, son cinco palabras, 20 bytes transportados. La intensidad pasa de 0,75 MAC por byte útil a 0,60 MAC por byte transportado. Cambien la salida a sumas INT32 y expliquen qué precio pagaría el bus.

- [ ] Repetir el conteo con un peso reutilizado entre teselas y con una suma parcial que sale a memoria.
- [ ] Identificar un problema de **capacidad** BRAM y uno de **ancho de banda o puertos**.
- **Lectura y evidencia:** Chen et al. para WS/OS/RS, Park para Roofline y Kalagi para localizar precarga, cálculo y escrituras. [Chen et al.](../02_Fundamentos_Dataflow_y_Roofline/Dataflow_eficiencia_energetica_DNN_2017.pdf) · [Park](../02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf) · [Kalagi](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf)

### E. De un perfil de red a un banco de pruebas de arquitectura

La red de referencia del Plan sec. 6.1 aporta formas, tamaños, pesos, activaciones, operadores y proporción del tiempo de inferencia. Empiecen con un perfil exploratorio y repítanlo en el core elegido. Usen las formas encontradas para elegir una familia acotada de operadores y derivar una batería de pruebas. Si Conv2D densa encaja, un mismo motor GeMM parametrizado permite variar M, N y K e ilustrar distintos regímenes. Un hotspot *depthwise* o 1D justifica incluir su patrón en la batería y evaluar una variante específica sólo si aporta a la hipótesis.

- [ ] Seleccionar una red disponible y documentar licencia, pesos, versión cuantizada, preprocesamiento y vectores.
- [ ] Separar **la red de perfilamiento**, **las pruebas de operadores** y **las redes de validación**. Cada una responde una pregunta diferente.
- **Evidencia:** por capa, registrar forma, MAC, bytes, ciclos SW y fracción de la inferencia. En el banco de arquitectura, combinar tamaños derivados del modelo con tamaños controlados que revelen el punto de cruce. [Plan TG, secs. 6.1–6.3](<Plan TG-26-ii (1).pdf#page=12>)

### F. Métricas y lectura crítica de resultados

En Kalagi la tesela incluye cálculo, DMA y control. El DMA se estima en sec. 6.2. En XLR8ML se necesita medir las etapas en placa. Capturen ciclos de la invocación y de la inferencia con `mcycle`, cronometren inicio/fin de cálculo y transferencias y registren bytes útiles y transportados. Cuando exista superposición, midan el intervalo común para explicar el tiempo total. Reporten LUT, FF, BRAM, DSP y frecuencia del SoC y del acelerador, más estimación post-implementación con SAIF y ventana identificada.

- [ ] Distinguir *speedup* del kernel, *speedup* del operador con despacho y *speedup* end-to-end.
- [ ] Identificar qué condiciones hacen comparables dos corridas, incluido el mismo core, pesos, vectores, precisión y compilación.
- **Evidencia:** comparar salidas INT32 e INT8 en bordes y tamaños que no llenan la tesela. Guardar ciclos, frecuencia y utilización junto al commit y la carga de prueba. [Plan TG, secs. 6.5–6.6](<Plan TG-26-ii (1).pdf#page=14>) · [Kalagi, secs. 6.2, 7.6 y 9.1](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf)

## 3. Experimento mínimo y criterios para continuar

| Corrida | Cambio controlado | Qué responde |
|---|---|---|
| **SW** | Kernel e inferencia en el mismo RISC-V, con aritmética INT8/INT32 y caso de prueba fijo. | ¿Cuánto cuesta el operador seleccionado en software y qué fracción de tiempo representa? |
| **HW0** | OS y BRAM, transferencia empaquetada por CPU, sin solapamiento. | ¿A partir de qué tamaños el cómputo compensa despacho, carga y lectura? |
| **HW1** | Misma franja OS 8×4, reloj y búferes ya empaquetados. Comparar CPU, DMA serializado y DMA de carga con lectura por CPU. Repetir en VWW con pesos residentes. | ¿Para qué tamaños y sentidos gana el DMA al mover los mismos bytes? ¿Cuántos ciclos ocupa el sondeo? |
| **HW2, condicional** | Mismo contrato de HW1. Alternar búferes si el cálculo ofrece una ventana de solapamiento que justifica el costo. | ¿Cuántos ciclos de transferencia y cálculo coinciden y qué área añade el almacenamiento? |
| **VWW con salida INT8** | Misma capa puntual, entradas, pesos, tesela 4×4 y copia por CPU. Comparar INT32 con postproceso escalar frente a INT8 empaquetado con postproceso en el periférico. | ¿Cuánto cambian la latencia y los bytes de retorno, incluida la configuración de parámetros por canal? |

Si la ruta autónoma no cabe o no alcanza la memoria a tiempo, el experimento puede comparar granularidad de invocación o empaquetado dentro de una sola ruta MMIO. Mantener fijo el datapath y variar un factor por corrida. Si el cuello está en lectura de ventanas, evaluar un generador en línea como siguiente variante. Si está en PE ociosos, estudiar calendario o una forma de arreglo distinta en una ablación posterior.

Graficar por tamaño e intensidad el tiempo SW, el tiempo total HW y el desglose de HW. Usar algunos tamaños para calibrar una predicción de transferencia y cómputo y reservar otros para contrastarla. En igualdad de entradas y salidas, el cruce de despacho ocurre cuando $T_{\rm HW,total}<T_{\rm SW}$. Para elegir el transporte, buscar también el cruce entre $T_{\rm DMA}$ y $T_{\rm copia\ por\ CPU}$ por sentido, con el mismo volumen y sin incluir el empaquetado. Reportar casos donde todavía conviene software. Al llevarlo a varias redes, comparar los mismos operadores soportados y declarar qué fracción de cada red se aceleró. Una mejora del operador y una mejora de inferencia son resultados independientes.

**Próximo hito de trabajo.** Conectar la Nexys A7-100T por USB-JTAG, programar los bitstreams ya archivados (`AFib-MinArea`, `AFib-Bal`, `AFib-MaxEff16`, `AFib-MaxEff32` y `VWW576`) y validar por UART (`19200 baudios, 8N1`) ciclos reales y paridad frente a XSim. [Procedimiento de placa](../../board/neorv32_bringup/README.md#programar-y-cotejar-la-placa) · [Matriz de diseños](../../results/design_matrix/README.md) · [Comparación de plataformas](03_Comparacion_NEORV32_PULPissimo.md)
