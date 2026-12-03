# XLR8ML · Empezar aquí

## De qué trata el proyecto

**La tesis estudia una arquitectura.** La pregunta es cuándo y por qué conviene delegar operaciones TinyML a un acelerador desacoplado en la Nexys A7-100T. Una red de referencia, como pide el Plan TG, sirve para revelar patrones de cómputo y tráfico y para comprobar la solución en contexto. Una batería de operadores y tamaños permite estudiar la arquitectura de forma controlada. Después, otras redes pueden comprobar si los hallazgos se mantienen con distintas proporciones de capas acelerables. [Plan TG, §§2–4 y 6.1–6.6](<Plan TG-26-ii (1).pdf#page=6>)

| Qué abrir | Para qué |
|---|---|
| **Esta guía** | Aprender los conceptos en orden, registrar qué entendieron y decidir qué medir. |
| [Plan TG oficial](<Plan TG-26-ii (1).pdf>) | Consultar objetivos, restricciones y metodología del proyecto. |
| [Catálogo de lecturas](01_Catalogo_de_lecturas.md) | Encontrar un PDF, comprobar una cita o buscar una ficha de un paper. |
| [Fichas técnicas](02_Fichas_tecnicas.md) | Consultar la evidencia, las cifras y los límites de cada paper. |
| [Comparación NEORV32–PULPissimo](03_Comparacion_NEORV32_PULPissimo.md) | Consultar la decisión provisional y la prueba común para cerrar el §6.3. |
| [Implementación y resultados](../../README.md) | Ir a los bancos, los comandos y la evidencia de cada etapa. |
| [Plan de publicación 2027](../Publicacion_XLR8ML_2027.md) | Revisar sedes, requisitos de envío y fechas para tener listos los resultados y el manuscrito. |

## Cómo está organizada la biblioteca

| Carpeta | Qué encontrarás y para qué sirve |
|---|---|
| [00_Proyecto_y_Guias](./) | Las guías de trabajo, el Plan TG oficial y material de búsqueda. Empieza aquí para entender el proyecto y elegir qué leer. |
| [01_Anclas_de_Replicacion_FPGA_RISCV](../01_Anclas_de_Replicacion_FPGA_RISCV/) | Kalagi para el arreglo y el transporte de referencia, Sainz para integrar el periférico con NEORV32, y Yıldırım y otros comparadores para contrastar decisiones en FPGA. |
| [02_Fundamentos_Dataflow_y_Roofline](../02_Fundamentos_Dataflow_y_Roofline/) | Reutilización de datos, teselas y límites de cómputo y memoria. Eyeriss y Lesniak explican el flujo de datos, Park aporta Roofline y Sabatini muestra cómo medir y modelar el costo de delegar. |
| [03_RISCV_Integracion_y_Runtimes](../03_RISCV_Integracion_y_Runtimes/) | CFU Playground, PULP‑NN, DARKSIDE, TFLM y ZTA‑Q. Sirve para comparar interfaces, software de control y rutas de cuantización. |
| [04_Optimizaciones_TinyML_y_Modelos](../04_Optimizaciones_TinyML_y_Modelos/) | Cuantización, precisión mixta, sparsity y modelos representativos. Shanker y Teo orientan la verificación aritmética. MobileNets y los trabajos ECG ayudan a seleccionar cargas de validación. |
| [05_Referencia_ASIC_y_FPGA_Gama_Alta](../05_Referencia_ASIC_y_FPGA_Gama_Alta/) | Arquitecturas de otras escalas, como iMCU, TinyForge, ProCon‑V y NN2FPGA. Úsalas para estudiar memoria, paralelismo y compromisos entre plataformas. |
| [99_Archivo_Fuera_de_Alcance](../99_Archivo_Fuera_de_Alcance/) | Material complementario clasificado en educación UIS y RVfpga, seguridad y SoC, diseño digital, y otras arquitecturas y modelos. También conserva el historial documental y seis copias verificadas por SHA‑256. |

En [Búsqueda y contexto](Material_de_consulta/Busqueda_y_contexto/) están el reporte de Consensus, su CSV y una revisión general de codiseño. El [historial documental](../99_Archivo_Fuera_de_Alcance/05_Historial_documental/) guarda los borradores, las fichas originales y los registros de movimientos.

**Primer recorrido.** Lee la sección 1 de esta guía para ubicar el aporte y luego usa la sección 2 como ruta de estudio. Para diseñar el primer ensayo en placa, empieza con Sainz para la interfaz, Kalagi para la réplica y Sabatini para separar el costo de transporte del cómputo. El catálogo te lleva al PDF y la ficha te indica qué página revisar.

## 1. Qué replicar y qué aportar

**Replicar el mecanismo de Kalagi [25].** Implementar una primera versión pequeña del arreglo *output-stationary* (OS), con pesos y activaciones en buffers locales, control por registros y separación explícita de transferencia y cómputo. El caso matricial publicado sirve de prueba de integración. Su Basys 3, RV32IM propio y acumulador de 64 bits pasan a Nexys A7-100T, un ecosistema abierto seleccionado y un contrato INT8/INT32 con comprobación bit a bit. Si se implementa desde la descripción publicada, registrar la versión como **reimplementación adaptada** y enumerar los cambios. [Kalagi, §§3, 5–7 y 9.1](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf)

**Aporte principal propuesto.** Caracterizar en placa el **punto de cruce de la delegación**. Medir desde qué tamaños, reutilización de datos y costo de transporte el periférico reduce los ciclos respecto al mismo operador INT8 en software. Después, cambiar un solo mecanismo de movimiento de datos y cuantificar cuánto cambia ese umbral, la ocupación de BRAM y la energía estimada. El resultado que se puede defender es una curva de latencia y recursos con regiones donde cada ruta funciona mejor, más una explicación del tráfico y los ciclos responsables.

El candidato inicial a ecosistema es **NEORV32** porque Sainz [15] ofrece evidencia directa sobre interfaces del mismo entorno. El Plan TG §6.3 exige contrastarlo con PULPissimo antes de elegir. Califiquen ambos por ruta de memoria y acople, costo de transferencia y sincronización en C/C++, toolchain y simulación, y ocupación base de LUT/BRAM en la FPGA. Una vez elegido, desarrollen el acelerador y la referencia software sobre **ese mismo ecosistema**. CFU Playground queda como herramienta de perfilamiento exploratorio (§5.4 y §6.1). [Sainz, §§II–IV](../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf) · [Plan TG, §§5.4 y 6.3](<Plan TG-26-ii (1).pdf#page=13>)

| Referencia | Papel en el experimento |
|---|---|
| **Kalagi [25]** | Ancla OS y periférico con DMA. Su desglose incluye DMA estimado analíticamente y ya propone doble buffer de pesos. La extensión de XLR8ML es medir el punto de cruce y las ablaciones sobre un SoC y un contrato distintos. [§§5.1–5.3, 6.2, 7.6 y 9.1](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf) |
| **Sainz [15]** | Comparación de XBUS, Stream, CFS y CFU en NEORV32 mediante cargas de integración. Orienta qué medir al probar el bus. [§IV, tabla II](../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf#page=5) |
| **Yıldırım y Öztürk [17]** | Rival bibliográfico en la misma Nexys. Su CFU fusiona convoluciones separables. Usarlo para contrastar qué tráfico se evita y cuánto hardware cuesta. [§§IV–V, tablas II–IV](../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf#page=8) |
| **Shanker y Teo / ZTA-Q** | Orientan el oráculo, la verificación de intermedios y el postproceso. XLR8ML ejecutará su propia prueba exacta de acumulación, requantización y salida final. [Shanker y Teo, §§3.3, 3.7 y 3.9](../04_Optimizaciones_TinyML_y_Modelos/Shanker_Teo_2026_Integer_Intelligence.pdf) · [ZTA-Q, §III](../03_RISCV_Integracion_y_Runtimes/ZTA-Q_arXiv_2610.01867v1.pdf#page=3) |
| **Park [9], Lesniak y Fornt** | Park da un modelo para relacionar capacidad de cálculo con ancho de banda. Lesniak y Fornt aportan variantes si el perfil señala relecturas de ventanas o materialización de `im2col`. [Park, §§III–V](../02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf) · [Lesniak, §§3–4](../02_Fundamentos_Dataflow_y_Roofline/Row_stationary_mejorado_acelerador_CNN_2024.pdf) · [Fornt, §II](../02_Fundamentos_Dataflow_y_Roofline/GeMM_im2col_en_linea_2023.pdf) |
| **Sabatini et al.** | Antecedente del punto de cruce en Kria KV260. Aporta el protocolo para barrer tamaños e intensidad y separar mediciones de predicciones. [Ficha y localizadores](02_Fichas_tecnicas.md#sabatini-et-al-2026) |

El [reporte de Consensus](Material_de_consulta/Busqueda_y_contexto/Consensus_Constraint_Matched_RISCV_TinyML_FPGA_Papers.pdf#page=3) permitió preseleccionar trabajos por placa, integración y disponibilidad. Los [PDF y fichas](01_Catalogo_de_lecturas.md) respaldan las decisiones y permiten verificar el alcance de sus cifras.

### Evidencia disponible y decisión que permite tomar

| Paso | Evidencia | Qué aporta a la arquitectura |
|---|---|---|
| Reejecución de los bancos de Sainz | Wishbone y CFU con los bancos de referencia. | Fija una latencia de referencia para invocar y transportar datos. El eco de XLR8ML amplía la prueba a distintos tamaños. [Reproducciones](../../README.md#reproducciones-de-referencia) · [Eco AXI](../../experiments/axi_echo/README.md) |
| Reimplementación adaptada de Kalagi | Arreglo 4×4 OS, pruebas INT8/INT32 aisladas e integración en NEORV32. | Verifica el costo de cómputo de la tesela y permite medir por separado la ruta completa de despacho. [Arreglo aislado](../../experiments/kalagi_os4x4/README.md) · [GEMM integrado](../../experiments/axi_gemm/README.md) |
| Tamaño del arreglo OS | Se midieron 4×4, 4×8, 8×4 y 8×8 con `K=8`. El 8×8 usa 64 DSP y necesita 23 ciclos para 64 salidas. | El modelo VWW separa cómputo, bytes y costo de área. El 8×4 reduce recargas con 32 DSP. [Barrido y modelo](../../experiments/kalagi_os4x4/README.md#barrido-de-tamaño-del-arreglo) |
| Flujos OS, WS y RS | Tres variantes 8×4 verificadas en XSim con 1.944 acumulados aislados y 384 por AXI desde NEORV32. | Para 3×3, RS reduce 58,3 % las lecturas locales de activaciones. El mejor modo por AXI fue OS con 4,76× frente a C para la franja INT32. [Reporte](../../experiments/conv_dataflows/README.md) |
| Ventanas 3×3 generadas en el periférico OS | Con los mismos pesos residentes y copia por CPU, ambas rutas obtuvieron 128 acumulados exactos. Se comparó expandir las ventanas en CPU frente a enviarlas como franja compacta. | A través de AXI, las activaciones bajaron de 576 a 240 B por franja. Para cuatro franjas, la ruta pasó de 42.639 a 16.855 ciclos, con 73 ciclos de arreglo por franja. [Reproducción y resultados](../../experiments/conv_dataflows/README.md#ventanas-33-generadas-en-el-periférico) |
| Primera 3×3 de VWW, paso 2 | Pesos aprendidos, activaciones sintéticas y cuatro franjas que incluyen el borde. Ambas rutas produjeron 256 acumulados exactos. | La carga de activaciones bajó de 216 a 156 B alineados por tesela. Se midieron 51.104 frente a 24.136 ciclos con preparación y 30.680 frente a 24.080 con los búferes listos. [Resultados y referencia LiteRT](../../experiments/conv_dataflows/README.md#primera-capa-33-de-vww-paso-2) |
| Primera 3×3 de VWW completa | Las tres rutas verificaron 18.432 salidas INT8 exactas frente a LiteRT. Comparan C directo, AXI con ventanas expandidas y AXI con franjas compactas, con el mismo posproceso por software. | Con la generación común incluida, C tomó 11.432.886 ciclos, AXI expandido 8.561.642 y AXI compacto 6.623.402. Con la entrada disponible, el posproceso ocupó 54,2 % de la ruta compacta. [Resultados y reproducción](../../experiments/conv_dataflows/README.md#primera-capa-33-recorrido-completo) |
| Reproducción del análisis de Sabatini | Barrido de los datos publicados de la Kria KV260. | Establece el método para buscar regiones de ventaja. Las mediciones de XLR8ML usan su propio RISC-V, transporte y carga. [Reproducción](../../results/sabatini_kv260/README.md) |
| Medición propia de VWW | Capa puntual del modelo de referencia, con desglose de fases y 17 corridas de ocupación y residencia en XSim. | La requantización toma el 67,3 % del total instrumentado. Con un bloque y recarga inicial, C gana con un píxel activo y AXI gana desde dos en los casos ensayados. Con 16 bloques completos y una carga de pesos, AXI reduce 13,9 % frente al control que recarga por bloque. [Fases](../../experiments/vww_axi/README.md#desglose-de-16-bloques) · [Barrido](../../experiments/vww_axi/README.md#barrido-de-residencia-de-pesos-y-punto-de-cruce) |
| CFU NEORV32 `dot4` | Con 16 bloques y 1.024 salidas exactas, C tomó 245.931 ciclos, AXI 164.319 y CFU 174.408, incluida la preparación de pesos. | El resultado mide el costo de invocar la instrucción con los mismos datos y el mismo postproceso que las rutas C y AXI. [Comparación de tres rutas](../../experiments/vww_axi/README.md#cfu-con-producto-punto-de-cuatro-pares) |
| Viabilidad de DMA | Eco serializado desde DMEM hasta AXI y de vuelta usando el DMA de NEORV32. | En XSim, copiar por CPU gana hasta 256 B por sentido entre los tamaños ensayados. DMA gana a 1.024 B. Esto justifica probar DMA cuando se puedan agrupar transferencias del operador. [Prueba DMA](../../experiments/axi_dma_probe/README.md) |
| DMA en la convolución 3×3 OS 8×4 | CPU y DMA usaron los mismos operandos preempaquetados y verificaron 128 acumulados exactos por ruta. | CPU tomó 16.868 ciclos y DMA con dos cargas tomó 18.452. Empaquetar aparte tomó 6.773 ciclos para cuatro franjas. [Medición y reproducción](../../experiments/conv_dataflows/README.md#transporte-serializado-en-la-franja-os-84) |
| DMA de carga y CPU de lectura | Se midió la ruta mixta en la franja 3×3 y en 16 bloques de la capa 1×1 VWW con pesos residentes. | Con 528 B de carga ganó la ruta mixta por 56 ciclos de franja (1,3 %). Con 32 B por bloque VWW, la ruta mixta añadió 5.840 ciclos (3,5 %). [3×3](../../experiments/conv_dataflows/README.md#dma-de-entrada-y-lectura-por-cpu) · [VWW](../../experiments/vww_axi/README.md#dma-de-activaciones-con-pesos-residentes) |
| Requantización INT8 en el periférico VWW | En 16 bloques, las dos rutas por CPU devolvieron 1.024 salidas INT8 exactas con el oráculo cotejado con LiteRT. | La latencia bajó de 183.407 a 50.768 ciclos incluida la configuración. El retorno útil bajó de 4.096 a 1.024 B. [Medición y reproducción](../../experiments/vww_axi/README.md#requantización-int8-en-el-periférico) |
| Salida INT8 segmentada en la capa VWW completa | 36.864 salidas exactas con la referencia cotejada con LiteRT. La ruta pasó de 5.910.391 a 1.569.168 ciclos y de 147.456 a 36.864 B útiles de retorno. | El margen de setup del periférico aislado pasó de −19,042 ns en el diseño combinacional a +0,775 ns a 100 MHz en el segmentado. Ocupa 2.920 LUT, 3.636 FF y 20 DSP. [Capa completa segmentada](../../experiments/vww_axi/README.md#requantización-segmentada) · [Área y temporización](../../experiments/vww_axi/README.md#área-y-temporización-del-periférico) |
| Salida INT8 segmentada en el SoC para la Nexys | XSim verificó 1.024 salidas exactas de 16 bloques. Los ciclos bajaron de 376.015 a 82.097 con copia por CPU en las dos rutas. | La implementación cerró a 100 MHz con +0,848 ns de setup y +0,024 ns de hold. El bitstream contiene el firmware de 576 bloques. [Medición](../../board/neorv32_bringup/README.md#salida-int8-segmentada-en-el-soc) · [Tcl reproducible](../../board/neorv32_bringup/README.md#regenerar-el-bitstream-con-el-tcl-y-la-imem-archivada) |
| Costo de la variante residente | Dos implementaciones VWW con el mismo SoC, arreglo e imagen IMEM para aislar el cambio en el destino AXI. | Los cuatro bancos elevan el diseño de 4.199 a 8.312 LUT y ambas variantes cierran a 100 MHz. La primera validación física parte de un banco. [Comparación de implementación](../../experiments/vww_axi/results/resident-b-nexys/README.md) |
| Preparación física y elección del SoC | El diseño NEORV32 con GEMM K=8 cerró a 100 MHz en Vivado. El top pasó pruebas de eco, GEMM y VWW en XSim. La variante PULPissimo de 24 KiB completó el enrutado y quedó con violaciones de hold. | El presupuesto de LUT favorece continuar con NEORV32. Una ventana SAIF del primer bloque VWW aporta una estimación de energía. El eco común ya aporta 15 mediciones exactas de NEORV32. PULPissimo quedó en 0 ps en XSim y la validación física sigue pendiente. [Eco AXI común](../../experiments/soc_echo_common/README.md) · [Proyecto de placa](../../board/neorv32_bringup/README.md) · [Comparación de plataformas](03_Comparacion_NEORV32_PULPissimo.md) |

### Prioridad experimental de transporte y postproceso

1. **Transporte y reutilización entre franjas.** La 3×3 de longitud fija ganó latencia al cargar por DMA y leer por CPU. En VWW con pesos residentes, el costo del descriptor y sondeo aumentó el tiempo con transferencias de 32 B. El despacho debe considerar tamaño, sentido y forma de esperar la copia. El doble búfer queda para una carga con mayor tiempo de cómputo que pueda solaparse. [Ensayo 3×3](../../experiments/conv_dataflows/README.md#dma-de-entrada-y-lectura-por-cpu) · [Ensayo VWW](../../experiments/vww_axi/README.md#dma-de-activaciones-con-pesos-residentes) · [DORY, §IV](https://arxiv.org/html/2008.07127v3#S4)
2. **Postproceso de VWW.** La versión segmentada conserva la salida exacta, tarda 28 ciclos por tesela en el postproceso y reduce 73,5 % la latencia simulada de la capa completa en el banco de operador con copia por CPU. El SoC integrado también cerró a 100 MHz. [Ensayo INT8](../../experiments/vww_axi/README.md#requantización-segmentada) · [Implementación Nexys](../../board/neorv32_bringup/README.md#prototipo-integrado-a-100-mhz) · [ZTA-Q, §§II-B–II-C](https://arxiv.org/html/2610.01867v1#S2.SS2)
3. **Pendientes del sistema.** Reanudar el contraste con PULPissimo al solucionar la inicialización en XSim. Validar el diseño enrutado en la Nexys cuando aparezca por JTAG. [Comparación §6.3](03_Comparacion_NEORV32_PULPissimo.md) · [Procedimiento de placa](../../board/neorv32_bringup/README.md)

En los 16 bloques instrumentados, empaquetar y cargar más leer acumulados tomó **43.344 ciclos** de **183.407**. El arranque y sondeo tomó 3.904 ciclos. El postproceso INT8 tomó **123.439 ciclos**. El monitor del periférico observó 2.496 ciclos de servicio para las operaciones de bus. Ese contador empieza en los handshakes AXI. Las ventanas de firmware incluyen recorridos, preparación y accesos a búferes. [Perfil y fronteras de medición](../../experiments/vww_axi/README.md#desglose-de-16-bloques)

El perfil estático del VWW INT8 de MLCommons atribuye **82,69 % de las MAC nominales a las capas 1×1**. Las depthwise 3×3 aportan otro **10,66 %** y conviene medirlas por separado. Para trasladar el banco de flujos a capas reales, comparar formas 1×1 tempranas y tardías, la 3×3 de entrada de VWW y una depthwise. Agregar una 3×3 densa de ResNet-8 para contrastar otra familia con el mismo presupuesto. [Dependencia de la carga](../../experiments/conv_dataflows/README.md#qué-cambia-con-el-modelo) · [Survey de Li](https://arxiv.org/html/2505.08992v3)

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
- **Lectura y evidencia:** leer Sainz §§II–IV y reconstruir la frontera de la tabla II. Proponer una prueba sin operaciones MAC que sólo mida escribir configuración, mover un bloque y esperar. [Sainz](../01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf#page=2)

### B. Tecnologías y presupuesto físico

Un **ASIC** puede ajustar SRAM local, buses y red de interconexión al diseño. Una **FPGA** los compone con recursos discretos. LUT y FF pagan control y tuberías, DSP48E1 paga aritmética, BRAM paga capacidad y puertos. DDR2 ofrece capacidad externa con un camino de acceso distinto. En la Nexys, el core, sus memorias, los buffers y la lógica del acelerador comparten el dispositivo. Un porcentaje de BRAM por sí solo deja abiertas capacidad útil, anchura, puertos y bancos.

- [ ] Dibujar la jerarquía memoria de sistema → BRAM → registros y acumuladores. Anotar los puertos simultáneos que exige un arreglo pequeño.
- [ ] Comparar una tabla de ASIC y una de FPGA, indicando qué mide cada una. Distinguir reloj operativo de $F_{\max}$ con temporización verificada.
- **Lectura y evidencia:** Eyeriss JSSC §III, tablas IV–V y Yıldırım §V, tabla II. Preparar un presupuesto separado para host, arena de tensores y acelerador. [Eyeriss](../02_Fundamentos_Dataflow_y_Roofline/Eyeriss_2017_Acelerador_reconfigurable.pdf#page=9) · [Yıldırım](../01_Anclas_de_Replicacion_FPGA_RISCV/Acelerador_RISC-V_convolucion_depthwise_TinyML_2025.pdf#page=9)

### C. Aritmética y operadores

Una **MAC** multiplica y suma. Varias MAC realizan la reducción de una salida de GeMM o convolución. Conv2D densa combina vecinos y canales, *depthwise* opera por canal y *pointwise* vuelve a mezclar canales con kernel 1×1. Para XLR8ML, definir pesos, activaciones, sesgo y acumulador, y fijar el kernel de referencia. Confirmar padding asociado al punto cero, multiplicador y desplazamiento por canal, redondeo, saturación y comparación exacta.

- [ ] Dibujar qué representan M, N y K en una Conv2D densa y qué cambia en *depthwise*.
- [ ] Hacer un producto punto pequeño y mostrar pesos, entradas, suma INT32 y salida INT8. Incluir un caso de punto cero y otro de saturación.
- **Lectura y evidencia:** usar Shanker y Teo para estructurar el test de intermedios y el Plan §6.5 para fijar la aprobación. El primer artefacto es un vector reproducible con resultados esperados a cada lado de la requantización. [Shanker y Teo](../04_Optimizaciones_TinyML_y_Modelos/Shanker_Teo_2026_Integer_Intelligence.pdf) · [Plan TG, §6.5](<Plan TG-26-ii (1).pdf#page=14>)

### D. Dataflow, teselas y Roofline

OS conserva la **suma parcial** cerca de la MAC. WS conserva el **peso**. RS explota reuso de filas de pesos y activaciones y gestiona las sumas parciales. NLR ayuda a modelar el extremo sin reutilización local. Una **tesela** es la porción que cabe y se puede alimentar. Para comparar flujos cuenten MAC útiles y bytes en cada frontera. La intensidad es MAC/byte. Roofline acota rendimiento por el menor de dos techos, el de cómputo y el producto de ancho de banda e intensidad.

Ejercicio derivado, con una tesela GeMM INT8 de M=2, N=2 y K=3. Hay 12 MAC. Si se carga una vez cada activación y peso y se devuelve INT8, cruzan 6 + 6 + 4 = 16 bytes útiles, sin sesgo ni configuración. Si cada tensor se transfiere por separado en palabras de 32 bits, son cinco palabras, 20 bytes transportados. La intensidad pasa de 0,75 MAC por byte útil a 0,60 MAC por byte transportado. Cambien la salida a sumas INT32 y expliquen qué precio pagaría el bus.

- [ ] Repetir el conteo con un peso reutilizado entre teselas y con una suma parcial que sale a memoria.
- [ ] Identificar un problema de **capacidad** BRAM y uno de **ancho de banda o puertos**.
- **Lectura y evidencia:** Chen et al. para WS/OS/RS, Park para Roofline y Kalagi para localizar precarga, cálculo y escrituras. [Chen et al.](../02_Fundamentos_Dataflow_y_Roofline/Dataflow_eficiencia_energetica_DNN_2017.pdf) · [Park](../02_Fundamentos_Dataflow_y_Roofline/Roofline_exploracion_dataflow_CNN_2020.pdf) · [Kalagi](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf)

### E. De un perfil de red a un banco de pruebas de arquitectura

La red de referencia del Plan §6.1 aporta formas, tamaños, pesos, activaciones, operadores y proporción del tiempo de inferencia. Empiecen con un perfil exploratorio y repítanlo en el core elegido. Usen las formas encontradas para elegir una familia acotada de operadores y derivar una batería de pruebas. Si Conv2D densa encaja, un mismo motor GeMM parametrizado permite variar M, N y K e ilustrar distintos regímenes. Un hotspot *depthwise* o 1D justifica incluir su patrón en la batería y evaluar una variante específica sólo si aporta a la hipótesis.

- [ ] Seleccionar una red disponible y documentar licencia, pesos, versión cuantizada, preprocesamiento y vectores.
- [ ] Separar **la red de perfilamiento**, **las pruebas de operadores** y **las redes de validación**. Cada una responde una pregunta diferente.
- **Evidencia:** por capa, registrar forma, MAC, bytes, ciclos SW y fracción de la inferencia. En el banco de arquitectura, combinar tamaños derivados del modelo con tamaños controlados que revelen el punto de cruce. [Plan TG, §§6.1–6.3](<Plan TG-26-ii (1).pdf#page=12>)

### F. Métricas y lectura crítica de resultados

En Kalagi la tesela incluye cálculo, DMA y control. El DMA se estima en §6.2. En XLR8ML se necesita medir las etapas en placa. Capturen ciclos de la invocación y de la inferencia con `mcycle`, cronometren inicio/fin de cálculo y transferencias y registren bytes útiles y transportados. Cuando exista superposición, midan el intervalo común para explicar el tiempo total. Reporten LUT, FF, BRAM, DSP y frecuencia del SoC y del acelerador, más estimación post-implementación con SAIF y ventana identificada.

- [ ] Distinguir *speedup* del kernel, *speedup* del operador con despacho y *speedup* end-to-end.
- [ ] Identificar qué condiciones hacen comparables dos corridas, incluido el mismo core, pesos, vectores, precisión y compilación.
- **Evidencia:** comparar salidas INT32 e INT8 en bordes y tamaños que no llenan la tesela. Guardar ciclos, frecuencia y utilización junto al commit y la carga de prueba. [Plan TG, §§6.5–6.6](<Plan TG-26-ii (1).pdf#page=14>) · [Kalagi, §§6.2, 7.6 y 9.1](../01_Anclas_de_Replicacion_FPGA_RISCV/Kalagi_et_al_2026_RISCV_Systolic_Edge_AI.pdf)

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

**Próximo hito de trabajo.** Cuando Vivado detecte la Nexys por JTAG, comprobar el arranque con eco y GEMM y cotejar por UART las 36.864 salidas del firmware VWW INT8. Registrar ciclos, reloj y memoria. La consulta del 30 de noviembre de 2026 encontró cero destinos JTAG. La comparación con PULPissimo sigue pendiente. [Procedimiento de placa](../../board/neorv32_bringup/README.md#programar-y-cotejar-la-placa) · [Consulta JTAG](../../board/neorv32_bringup/results/jtag-2026-11-30-int8.log) · [Comparación de plataformas](03_Comparacion_NEORV32_PULPissimo.md)
