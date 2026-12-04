# Comparación de flujos de datos OS, WS y RS

XLR8ML compara los tres flujos sobre la misma franja de convolución densa INT8. Se barre `FLOW`, los píxeles por franja (`LANES`), los canales de entrada y salida, y el tamaño cuadrado del filtro (`FILTER`). El bloque devuelve acumulados INT32. La geometría principal procesa 8 píxeles y 4 canales de salida con 32 multiplicadores en paralelo. Se probaron también franjas de 4×4 y un caso de 4×3 con 5 canales de entrada. Las entradas son sintéticas, con paso 1 y la ventana completa contenida en la franja.

| Flujo | Qué conserva entre operaciones |
| --- | --- |
| **OS** · *output-stationary* | Cada posición del arreglo conserva una suma para un píxel y un canal de salida. Las activaciones y pesos se comparten por filas y columnas. |
| **WS** · *weight-stationary* | Cada posición conserva un peso y lo reutiliza al pasar por los píxeles. Un árbol suma los productos de varios canales de entrada y un búfer acumula el resultado por salida. |
| **RS** · *row-stationary* | Retiene una fila de activaciones y una fila de pesos por canal en cada grupo. Desplaza la ventana horizontal sobre esas filas. El prototipo acumula contribuciones de distintas filas del filtro a lo largo del tiempo en un búfer compartido. |

RS adapta la primitiva unidimensional de Eyeriss. El trabajo de referencia añade un mapeo espacial entre varias filas de salida y redes de reutilización entre elementos de procesamiento. El prototipo estudia una sola fila de salida y un ancho de precarga de hasta 8 activaciones por ciclo en la configuración 8×4. [Eyeriss, sec. V y figuras 5 y 6](https://eems.mit.edu/wp-content/uploads/2016/04/eyeriss_isca_2016.pdf) · [RTL parametrizado](conv_dataflow_tile.sv)

## Ciclos internos en XSim

XSim 2024.2 verificó **1.944 acumulados** en 90 casos sobre 15 configuraciones. Se comparó cada resultado con una convolución directa que recorre píxel, canal y filtro. El banco prueba un impulso, extremos con signo, reinicio de acumulación con ceros y dos patrones pseudoaleatorios. Las ventanas van desde que se acepta la franja hasta `done` e incluyen la precarga interna y la publicación. Los GOPS cuentan dos operaciones por MAC a 100 MHz simulados.

| Filtro | Flujo 8×4, 8 canales de entrada | Ciclos por franja | Ciclos de precarga | GOPS útiles |
| --- | --- | ---: | ---: | ---: |
| 1×1 | OS | 9 | 0 | 5,69 |
| 1×1 | WS | 10 | 1 | 5,12 |
| 1×1 | RS | 17 | 8 | 3,01 |
| 3×3 | OS | 73 | 0 | 6,31 |
| 3×3 | WS | 82 | 9 | 5,62 |
| 3×3 | RS | 103 | 30 | 4,47 |

[Resultados de todas las formas](results/strip-8x4-xsim/isolated.csv)

## Tráfico y reutilización

La siguiente tabla cuenta los bytes del búfer inicial de la franja hacia los operandos del datapath para el caso 8×4 y 3×3. La columna de sumas parciales cuenta lectura y escritura del búfer compartido, 8 B por actualización. En OS la suma permanece en su elemento de procesamiento. Las columnas de fila retenida y pesos retenidos cuentan capacidad local en registros. La tabla deriva del calendario RTL. Los movimientos dentro de cada registro de acumulación quedan fuera de esta frontera.

| Flujo | Lecturas de activaciones, B | Lecturas de pesos, B | Sumas parciales compartidas, B | Activaciones retenidas, B | Pesos retenidos, B |
| --- | ---: | ---: | ---: | ---: | ---: |
| OS | 576 | 288 | 0 | 0 | 0 |
| WS | 576 | 288 | 2.304 | 0 | 32 |
| RS | 240 | 288 | 2.304 | 80 | 96 |

RS reduce las lecturas de activaciones del búfer de **576 a 240 B por franja**, un **58,3 %**. Con filtro 1×1 el solapamiento espacial desaparece y los tres flujos leen el mismo volumen de activaciones en esta frontera. La precarga serial de las filas explica parte de los ciclos adicionales de RS. Para un Roofline, el CSV registra las MAC útiles y las MAC por byte de operandos del búfer. El caso 3×3 da 2,67 MAC/B en OS y WS y 4,36 MAC/B en RS en esa frontera. Las sumas parciales se reportan en su propia columna para permitir un análisis por nivel de memoria. [Modelo de tráfico](results/strip-8x4-xsim/isolated.csv) · [Park et al.](https://doi.org/10.1109/ACCESS.2020.3025550)

## NEORV32 por AXI

Para medir la interacción con el core se usó la franja **8×4, 3×3, 8 canales de entrada**. El mismo ELF compilado con GCC `-O3` en Docker ejecutó cuatro franjas contra cada flujo. XSim cotejó **128 acumulados por modo** con la versión C y comprobó las transacciones y la huella. Los ciclos son totales para las cuatro franjas, con el core a 100 MHz simulados. El tiempo interno del datapath está incluido en la ventana de arranque y sondeo. Las ventanas terminan con acumulados INT32 en DMEM. Una capa cuantizada completa incluiría además sesgo, escalado, activación y escritura INT8.

| Flujo | AXI total, ciclos | Empaquetar y cargar | Arranque y sondeo | Leer y guardar | Datapath | Bytes AXI medidos | C/AXI |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| OS | 32.664 | 29.080 | 412 | 3.172 | 292 | 2.704 | 4,76× |
| WS | 32.748 | 29.080 | 496 | 3.172 | 328 | 2.720 | 4,74× |
| RS | 32.832 | 29.080 | 580 | 3.172 | 412 | 2.736 | 4,73× |

C tomó **155.332 ciclos**. En este banco, el mejor modo fue **OS con 4,76×** frente a C. Empaquetar y cargar representó **89,0 %** de su ventana AXI. Los tres modos reciben 240 B de activaciones y 288 B de pesos y devuelven 128 B de resultados por franja. El ahorro local de RS ocurre después de esa transferencia. El mapa de esta prueba reserva 1 KiB desde `0xF0000000`, con A en `+0x10`, pesos en `+0x100` y resultados en `+0x300`. [CSV AXI](results/strip-8x4-xsim/axi.csv) · [Firmware](firmware/main.c)

![Ciclos internos, lecturas calculadas y fases AXI para tres flujos](results/strip-8x4-xsim/comparacion.png)

## Transporte serializado en la franja OS 8×4

La repetición en XSim 2024.2 reprodujo el CSV original de OS, WS y RS byte por byte. En OS, el control histórico obtuvo 32.664 ciclos y 128 acumulados exactos con la huella `4a4b89dd`. El ensayo de transporte usa los mismos cuatro vectores 3×3, la variante OS y el mismo mapa AXI a 100 MHz simulados. El firmware de comparación conserva la carga que empaqueta y escribe en el mismo bucle. También mide el empaquetado en DMEM y usa los mismos búferes preempaquetados para ambas copias. La generación de vectores, la referencia C, la comprobación y UART quedan fuera de las ventanas AXI. [Repetición](results/strip-8x4-transport-xsim/baseline/axi.csv) · [Firmware](firmware/main.c)

Cada franja escribe 240 B de activaciones y 288 B de pesos y lee 128 B de acumulados INT32. Con DMA separado se emiten dos trabajos de escritura y uno de lectura. Cada ventana incluye limpiar el estado anterior, configurar el descriptor, arrancar y sondear hasta `DONE`. La medición de arranque y espera del arreglo incluye sus 73 ciclos internos, verificados por el monitor RTL. La lectura termina cuando los acumulados ya están en DMEM. El monitor cuenta también 4 B de arranque y 16 B de sondeo por franja. Las escrituras de configuración del DMA ocurren en la E/S de NEORV32, fuera de la ventana AXI del operador.

| Ruta, cuatro franjas | Empaquetar en DMEM | Carga de A | Carga de B | Arranque y espera | Cálculo, incluido en la espera | Leer y guardar | Total con operandos listos | Total con empaquetado |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| CPU, empaquetado y carga en el mismo bucle | — | 13.268 | 15.892 | 412 | 292 | 3.140 | — | 32.712 |
| CPU, búferes preempaquetados | 6.773 | 6.072 | 7.244 | 412 | 292 | 3.140 | 16.868 | 23.641 |
| DMA, búferes preempaquetados | 6.773 | 6.496 | 7.564 | 412 | 292 | 3.980 | 18.452 | 25.225 |

Las tres rutas obtuvieron 128 resultados exactos cada una. Cada ruta escribió 2.112 B de operandos y leyó 512 B de resultados. Al incluir control, el conteo AXI fue de 2.128 B de ida y 576 B de vuelta por ruta. La CPU ganó a 240 B y 288 B de ida y a 128 B de vuelta. Con los búferes listos, el DMA separado tomó un 9,4 % más que la CPU. El empaquetado medido en DMEM es una fase propia del flujo preempaquetado. En el control, las cifras de A y B incluyen el empaquetado dentro de cada bucle de escritura. [Ciclos por caso](results/strip-8x4-transport-xsim/split/transport-cases.csv) · [Totales](results/strip-8x4-transport-xsim/split/transport.csv) · [Log](results/strip-8x4-transport-xsim/split/simulation.log) · [Huellas](results/strip-8x4-transport-xsim/split/rtl.sha256)

### Carga agrupada

El intervalo de activaciones termina donde empiezan los pesos. La segunda corrida usa esa contigüidad para enviar 528 B con un solo descriptor DMA o un solo bucle de CPU. Ambas rutas siguen escribiendo 132 palabras AXI por franja y leen los mismos 128 B. El puente sigue emitiendo transacciones de una palabra. Los tiempos son por franja, con 128 acumulados exactos al sumar los cuatro casos por ruta. [Ciclos por caso](results/strip-8x4-transport-xsim/grouped/transport-cases.csv) · [Totales](results/strip-8x4-transport-xsim/grouped/transport.csv) · [Log](results/strip-8x4-transport-xsim/grouped/simulation.log)

| Ruta en la misma corrida | Carga | Arranque y espera | Leer y guardar | Total con operandos listos |
| --- | ---: | ---: | ---: | ---: |
| CPU, dos cargas | 3.341 | 103 | 789 | 4.233 |
| DMA, dos cargas | 3.522 | 103 | 967 | 4.592 |
| CPU, carga agrupada | 3.332 | 103 | 789 | 4.224 |
| DMA, carga agrupada | 3.304 | 103 | 967 | 4.374 |

Agrupar ahorró 218 ciclos de carga frente a los dos descriptores DMA. Contra la CPU agrupada, el DMA ganó 28 ciclos en la escritura y perdió 178 en la lectura. Entre las dos rutas de ida y vuelta, ganó la CPU. Un doble búfer tiene como máximo 73 ciclos de cálculo por franja para ocultar la carga en régimen permanente. Incluso ese máximo deja la ruta con DMA en ambos sentidos 77 ciclos detrás. El destino actual rechaza escrituras durante una operación, de modo que medir solapamiento requeriría abrir la escritura del siguiente bloque y comprobar la propiedad de los búferes. [Kalagi et al., secs. 5–6](https://link.springer.com/article/10.1007/s44163-026-02003-7) · [DORY, sec. IV](https://arxiv.org/html/2008.07127v3#S4)

### DMA de entrada y lectura por CPU

`-Hybrid` añade a la misma imagen los controles por CPU, por DMA y la ruta mixta. Las tres cargan los mismos 528 B en una sola fase y leen los mismos 128 B de INT32. Se registran los intervalos de sondeo del DMA y del arreglo por separado, dentro de las respectivas fases. Los tiempos son brutos y estas marcas están presentes también en el control. La preparación en DMEM costó 6.787 ciclos en las cuatro franjas y queda fuera de la tabla. XSim verificó 128 acumulados exactos por ruta. [Totales](results/strip-8x4-hybrid-xsim/transport.csv) · [Ciclos por franja](results/strip-8x4-hybrid-xsim/transport-cases.csv) · [Log](results/strip-8x4-hybrid-xsim/simulation.log)

| Ruta | Carga (ciclos) | Arranque y espera (ciclos) | Lectura (ciclos) | Total por franja | Sondeo CPU dentro del total |
| --- | ---: | ---: | ---: | ---: | ---: |
| CPU / CPU | 3.337 | 123 | 789 | 4.249 | 95 |
| DMA / CPU | 3.281 | 123 | 789 | 4.193 | 3.159 |
| DMA / DMA | 3.281 | 123 | 1.042 | 4.446 | 3.954 |

La ruta híbrida ahorró **56 ciclos por franja (1,3 %)**. De los 3.159 ciclos de sondeo, 3.064 fueron espera activa de la carga DMA. En este ensayo serializado no se ejecutó otro trabajo durante la espera. Los ciclos de copia programada por CPU aparecen en sus fases de carga y lectura, fuera de la columna de sondeo.

### Barrido de tamaño de escritura

Se midió el prefijo contiguo desde `+0x10` a 288, 384, 448, 480, 504, 512, 520 y 528 B. Para cada tamaño y método, la CPU completa el sufijo, arranca el arreglo y lee los resultados fuera de la ventana del prefijo. Esto conserva los 528 B de operandos y los 128 B de salida por franja. Los dos patrones pseudoaleatorios alternados verificaron 1.024 acumulados exactos en 32 invocaciones. [Ciclos por caso](results/strip-8x4-transport-xsim/sweep/write-sweep-cases.csv) · [Totales](results/strip-8x4-transport-xsim/sweep/write-sweep.csv) · [Log](results/strip-8x4-transport-xsim/sweep/simulation.log)

En este barrido la CPU ganó en todos los tamaños. A 528 B tomó 3.323 ciclos por prefijo y el DMA tomó 3.383. La ventaja de 28 ciclos se observó con la ruta agrupada de longitud fija. La diferencia entre ambos ensayos impide fijar un umbral de despacho basado sólo en los bytes. Dentro de esta geometría se verificó una ventaja de escritura para el caso fijo de 528 B y ninguna ventaja de ida y vuelta.

## Ventanas 3×3 generadas en el periférico

El banco OS original ya recibe por AXI una franja compacta. El modo `-WindowFeeder` añade un control que materializa las ocho ventanas completas en la CPU. En la franja compacta, el periférico selecciona la activación en `[fila del filtro][píxel + columna del filtro][canal de entrada]`. En el control, la lee de `[píxel][fila][columna][canal de entrada]`. Las dos fuentes alimentan los mismos 32 MAC y conservan el orden de reducción. El esquema sigue la idea de generar `im2col` localmente. [Fornt et al., sec. II](https://doi.org/10.1109/TVLSI.2023.3286122) · [RTL](conv_dataflow_tile.sv)

El mismo firmware alternó el orden de los dos formatos en cuatro franjas sintéticas de paso 1, con ocho canales de entrada y cuatro de salida. Una escritura de 288 B de pesos se reutilizó para cada par de franjas completo y en ambos formatos. Se usaron dos grupos de filtros diferentes y se comparó cada acumulado con una convolución directa en C. El modo de comparación reserva la activación en `+0x010`, los pesos en `+0x250` y los resultados en `+0x370`. El bit 1 de `START` selecciona ventanas expandidas.

| Medición en cuatro franjas | Ventanas en CPU | Franja compacta |
| --- | ---: | ---: |
| Preparación de ventanas | 7.332 ciclos | 28 ciclos |
| Carga de activaciones | 31.747 ciclos | 13.267 ciclos |
| Arranque y sondeo | 424 ciclos | 424 ciclos |
| Cálculo dentro de la espera | 292 ciclos | 292 ciclos |
| Lectura y almacenamiento | 3.136 ciclos | 3.136 ciclos |
| Total desde la preparación con pesos residentes | 42.639 ciclos | 16.855 ciclos |
| Activaciones útiles escritas | 2.304 B | 960 B |
| Escrituras de activaciones y `START` | 2.320 B | 976 B |
| Lecturas durante la medición, incluido el sondeo | 576 B | 576 B |
| Acumulados INT32 exactos | 128 de 128 | 128 de 128 |

La franja compacta redujo **58,3 % los bytes de activaciones** y **60,5 % los ciclos** con los pesos residentes. La preparación mide la expansión a ventanas en DMEM, con el costo de leer el contador en ambas rutas. La carga incluye empaquetar bytes en palabras y escribir por MMIO. Los dos grupos de pesos costaron en total 576 B y 7.934 ciclos, registrados aparte. El monitor de XSim verificó 968 escrituras y 296 lecturas de 32 bits en toda la corrida, incluidas las cargas de pesos y las lecturas de diagnóstico del contador interno. [CSV por franja](results/strip-8x4-window-feeder-xsim/window-cases.csv) · [Totales](results/strip-8x4-window-feeder-xsim/window-summary.csv) · [Pesos](results/strip-8x4-window-feeder-xsim/window-weights.csv) · [Log XSim](results/strip-8x4-window-feeder-xsim/os/simulation.log)

La comparación cubre una 3×3 densa sintética de paso 1 en NEORV32 a 100 MHz simulados. Para repetirla, desde esta carpeta ejecuta `./run-axi.ps1 -WindowFeeder` con Docker y Vivado 2024.2. [Lanzador](run-axi.ps1)

### Primera capa 3×3 de VWW, paso 2

El modo `-VwwConv3x3` usa los pesos aprendidos del operador 0 de MobileNetV1 INT8 de MLPerf Tiny y una entrada INT8 sintética determinista de 96×96×3. La convolución produce 48×48×8 con paso 2 y relleno `SAME`. Se ensayaron cuatro posiciones iniciales de franja `(y,x)` — (0,0), (11,16), (31,32) y (47,40) — con ocho píxeles por franja y dos grupos de cuatro canales de salida. El último caso usa el relleno inferior y derecho con el punto cero de entrada, −128. Los pesos se escribieron una vez por grupo y se conservaron durante cuatro franjas en ambos modos. Las mismas activaciones se volvieron a cargar al cambiar de grupo.

Cada franja compacta tiene `3×17×3 = 153` bytes útiles y ocupa **156 B** en AXI por alineación de 32 bits. Las ocho ventanas expandidas ocupan `8×3×3×3 = 216` bytes. El firmware compara los 256 acumulados INT32 de cada ruta elemento por elemento con una referencia independiente. En el host, el mismo cálculo de referencia, incluido el posproceso, coincidió con LiteRT 2.4.1 `BUILTIN_REF` en las 18.432 salidas INT8 de la capa completa. El tiempo del ensayo XSim termina al recuperar los acumulados. [Modelo fijado](https://github.com/mlcommons/tiny/blob/bceb91c5ad2e2deb295547d81505721d3a87d578/benchmark/training/visual_wake_words/trained_models/vww_96_int8.tflite) · [Referencia](vww-conv3x3-reference.json)

| Medición en ocho teselas | Ventanas en CPU | Franja compacta |
| --- | ---: | ---: |
| Preparación de ventanas en DMEM | 20.424 ciclos | 56 ciclos |
| Carga de activaciones | 23.896 ciclos | 17.296 ciclos |
| Arranque y sondeo | 512 ciclos | 512 ciclos |
| Cálculo dentro de la espera | 224 ciclos | 224 ciclos |
| Lectura y almacenamiento | 6.272 ciclos | 6.272 ciclos |
| Total con la preparación | 51.104 ciclos | 24.136 ciclos |
| Total con los búferes de carga listos | 30.680 ciclos | 24.080 ciclos |
| Escrituras de activaciones alineadas | 1.728 B | 1.248 B |
| Lecturas AXI durante la medición, incluido sondeo | 1.088 B | 1.088 B |
| Acumulados exactos | 256 de 256 | 256 de 256 |

La franja compacta redujo **27,8 %** las escrituras AXI de activaciones y **52,8 %** los ciclos con preparación. Con los búferes listos se ahorró **21,5 %**. Los dos grupos de pesos sumaron 216 B y 3.280 ciclos, registrados aparte. Las ventanas de tiempo parten de la franja disponible en DMEM. La carga incluye ensamblar palabras y escribirlas por AXI. La geometría y el número de canales de entrada cambian respecto a la prueba sintética de paso 1. [Resumen](results/strip-8x4-vww-conv3x3-xsim/window-summary.csv) · [Casos](results/strip-8x4-vww-conv3x3-xsim/window-cases.csv) · [Log XSim](results/strip-8x4-vww-conv3x3-xsim/os/simulation.log)

Desde esta carpeta, `./run-axi.ps1 -VwwConv3x3` compila en Docker y simula con Vivado 2024.2 usando los vectores incluidos. Con NumPy y `ai-edge-litert==2.4.1`, el comando `python ./extract_vww_conv3x3.py <modelo.tflite> ./firmware/vww_conv3x3.h ./vww-conv3x3-reference.json` regenera los vectores y coteja la capa con LiteRT. [Extractor](extract_vww_conv3x3.py) · [Lanzador](run-axi.ps1)

### Primera capa 3×3, recorrido completo

El ensayo completo usa la misma entrada sintética INT8, los pesos aprendidos y las opciones de `CONV_2D` del operador 0. Recorre las seis franjas de ocho píxeles de cada una de las 48 filas de salida para cada grupo de cuatro filtros. Los dos grupos cubren 576 teselas y 18.432 salidas por ruta.

Cada corrida de XSim ejecuta convolución directa en C, AXI con ventanas expandidas y AXI con franjas compactas en el mismo firmware y reloj. La ruta C recorre la ventana directamente en el búfer compacto y reutiliza cada activación para cuatro canales de salida. Las tres rutas aplican la misma requantización por canal en la CPU, con doble redondeo, punto cero y saturación. Antes de publicar cada tesela por UART, el firmware coteja los acumulados y las salidas INT8 de las dos rutas AXI con las de C. El validador coteja el flujo completo de C byte por byte con LiteRT y verifica los contadores AXI y de cómputo.

La entrada completa ocupa 27.648 B. Para trabajar con 8 KiB de DMEM, el firmware genera cada franja por coordenadas en un búfer reutilizado. Se registra ese tiempo común y se informa el total con y sin generación. Las rutas AXI incluyen una carga de filtros por grupo de cuatro canales, que se paga una vez en cada comparación de ruta. El mismo firmware realiza físicamente esa carga una vez para ambos formatos. Las mediciones suman ventanas por tesela y dejan fuera UART y los cotejos. Las salidas se guardan por tesela en DMEM. [Referencia LiteRT](vww-conv3x3-reference.json) · [Firmware](firmware/main.c)

| Medición para toda la capa | C directo | AXI, ventanas en CPU | AXI, franjas compactas |
| --- | ---: | ---: | ---: |
| Generación de la entrada | 2.790.630 | 2.790.630 | 2.790.630 |
| Carga de pesos | 0 | 2.996 | 2.996 |
| Preparación de ventanas | 0 | 1.467.072 | 4.032 |
| Carga de activaciones | 0 | 1.720.512 | 1.245.312 |
| Cálculo en C | 6.527.808 | 0 | 0 |
| Arranque y espera | 0 | 36.864 | 36.864 |
| Lectura de acumulados | 0 | 464.832 | 464.832 |
| Requantización en CPU | 2.114.448 | 2.078.736 | 2.078.736 |
| **Ciclos con la entrada disponible** | **8.642.256** | **5.771.012** | **3.832.772** |
| **Ciclos con la generación de la entrada** | **11.432.886** | **8.561.642** | **6.623.402** |
| Activaciones escritas por AXI | 0 B | 124.416 B | 89.856 B |
| Retorno útil por AXI | 0 B | 73.728 B | 73.728 B |
| Salidas INT8 exactas | 18.432 | 18.432 | 18.432 |

Los tiempos de la tabla están en ciclos. La ruta compacta reduce **42,1 %** frente a C cuando se incluye generar la entrada y **55,7 %** con la entrada ya disponible. Frente a AXI con ventanas expandidas reduce **22,6 %** con generación y **33,6 %** con la entrada disponible. El cálculo interno del arreglo tomó 16.128 ciclos por ruta AXI, incluidos en la espera. La requantización todavía ocupa **54,2 %** del tiempo de la ruta compacta con la entrada disponible. Esa fracción justifica evaluar la requantización dentro del periférico 8×4 conservando los mismos vectores y ventanas de medición. [Resumen](results/vww-conv3x3-full-xsim/vww-full-summary.csv) · [Grupos](results/vww-conv3x3-full-xsim/vww-full-groups.csv) · [Cotejo exacto](results/vww-conv3x3-full-xsim/vww-full-validation.json)

Desde PowerShell en esta carpeta, con Docker y Vivado 2024.2, ejecuta los dos grupos y conserva las rutas temporales que imprime el lanzador. El resumen combinado exige los dos grupos y verifica que sus salidas cubren toda la capa.

```powershell
.\run-axi.ps1 -VwwFullGroup 0
.\run-axi.ps1 -VwwFullGroup 1
python .\summarize_vww_full.py <resultado-grupo-0> <resultado-grupo-1> --output <carpeta-del-resumen>
```

Añadir `--full-output .` al comando de `extract_vww_conv3x3.py` regenera también el tensor oficial de LiteRT y los parámetros de cuantización que usa el firmware.

### Requantización INT8 dentro del periférico

El modo `-PackedInt8`, válido con `-VwwFullGroup 0` o `1`, reutiliza el requantizador segmentado para los 32 acumulados de la tesela 8×4. Devuelve ocho palabras con cuatro salidas INT8 cada una en `0x300..0x31c`. Los cuatro canales se configuran en una página independiente: sesgo en `0x400`, multiplicadores en `0x440`, exponentes negados en `0x480` y punto cero/saturación en `0x4c0`. El arreglo conserva **28 ciclos** y el drenaje de requantización añade **44**, con `BUSY` activo hasta publicar el último byte. El modo INT32 y los targets GEMM anteriores conservan su contrato.

Las dos corridas completas emiten las salidas físicas de ambos layouts, no los valores esperados de C. El validador cotejó **9.216 salidas por grupo y layout**, **18.432 por layout en total**, contra LiteRT sin ninguna diferencia. También comprobó los contadores AXI, `cpu_requant_cycles=0`, **18.432 B** de retorno útil y **44 ciclos por tesela** del requantizador. [Resumen packed](results/vww-conv3x3-full-packed-int8-xsim/vww-full-summary.csv) · [Validación](results/vww-conv3x3-full-packed-int8-xsim/vww-full-validation.json) · [Requantizador](tb_conv_requant.vhd)

| Medición para toda la capa | C directo | AXI packed, ventanas en CPU | AXI packed, franjas compactas |
| --- | ---: | ---: | ---: |
| Generación de la entrada | 2.794.086 | 2.794.086 | 2.794.086 |
| Carga de pesos | 0 | 3.000 | 3.000 |
| Preparación de ventanas | 0 | 1.469.952 | 6.912 |
| Empaquetado CPU | 0 | 0 | 0 |
| Calibración del bucle de direccionamiento | 0 | 668.736 | 487.296 |
| Handshakes AXI residuales | 0 | 124.416 | 89.856 |
| **Carga de activaciones total** | **0** | **793.152** | **577.152** |
| Cálculo en C | 6.527.808 | 0 | 0 |
| Arranque y espera | 0 | 61.056 | 61.056 |
| Lectura de resultados | 0 | 82.944 | 82.944 |
| Requantización en CPU | 2.113.296 | 0 | 0 |
| Requantización hardware, incluida en la espera | 0 | 25.344 | 25.344 |
| **Ciclos con la entrada disponible** | **8.641.104** | **2.410.104** | **731.064** |
| **Ciclos con la generación de la entrada** | **11.435.190** | **5.204.190** | **3.525.150** |
| Retorno útil por AXI | 0 B | 18.432 B | 18.432 B |
| Salidas INT8 exactas por layout | 18.432 | 18.432 | 18.432 |

Las activaciones y ventanas residen en uniones alineadas a 4 B (`int8_t`/`uint32_t`), de modo que `copy_calibrated` transfiere palabras directamente sin reempaquetado byte a byte (`pack_cpu_cycles=0`). La calibración de direccionamiento (`21,69` ciclos/palabra) y los handshakes AXI residuales (`4,00` ciclos/palabra) descomponen la carga de activaciones, no son fases adicionales. Frente a la ruta INT32 anterior, la franja compacta packed reduce **80,9 %** los ciclos con entrada disponible y **46,8 %** incluyendo la generación. Frente a C, la reducción es **91,5 %** (**11,82×**) con entrada disponible; el retorno útil baja **75 %**. Dentro de la carga compacta (`577.152` ciclos, `78,9 %` del total con entrada lista), el **84,4 %** corresponde al bucle CPU/DMEM y solo el **15,6 %** (**12,3 %** del total) al handshake AXI residual.

Para cerrar 100 MHz, `WINDOW_FEEDER` registra el primer tap al aceptar la tesela y selecciona el siguiente mientras el actual entra al DSP. La publicación acumula el último tap y `complete` conserva la latencia original de 28 ciclos. Las regresiones verificaron 1.944 acumulados en el banco aislado, 256 en la prueba corta VWW y nuevamente las 18.432 salidas por layout en la capa completa. La primera ruta sin estos registros falló setup con WNS −2,836 ns; la versión final cerró sin errores de ruta. [Timing inicial fallido](../../board/neorv32_bringup/results/conv-packed-int8-dsp-25276c471e/timing-initial-failed.rpt)

| Implementación | LUT | FF | DSP | Tiles BRAM | WNS / WHS (ns) |
| --- | ---: | ---: | ---: | ---: | ---: |
| Periférico OOC, estimación de síntesis | 22.646 | 7.947 | 36 | 0 | +1,406 / +0,202 |
| SoC enrutado a 100 MHz | 24.713 | 9.486 | 36 | 7 | +0,096 / +0,039 |

[OOC: recursos](results/vww-conv3x3-packed-ooc/utilization-packed.rpt) · [OOC: timing](results/vww-conv3x3-packed-ooc/timing-packed-synth.rpt) · [SoC: recursos](../../board/neorv32_bringup/results/conv-packed-int8-dsp-25276c471e/utilization-routed.rpt) · [SoC: timing](../../board/neorv32_bringup/results/conv-packed-int8-dsp-25276c471e/timing-routed.rpt) · [Bitstream](../../board/neorv32_bringup/results/conv-packed-int8-dsp-25276c471e/xlr8ml-integrated.bit)

Desde esta carpeta se repiten la validación y la síntesis OOC con los siguientes comandos. El P&R se reproduce con `../../board/neorv32_bringup/run-integrated.ps1 -Firmware Conv`. El bitstream contiene el grupo 0 y UART físico; no se hizo validación física en la Nexys.

```powershell
.\run-axi.ps1 -VwwFullGroup 0 -PackedInt8
.\run-axi.ps1 -VwwFullGroup 1 -PackedInt8
python .\summarize_vww_full.py <resultado-grupo-0> <resultado-grupo-1> --output <carpeta-del-resumen>
& 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat' -mode batch -nojournal `
    -source .\synthesize-packed.tcl -tclargs <carpeta-ooc>
```

## Utilización aislada

Síntesis Vivado 2024.2 del bloque 8×4 y filtro 3×3 para el Artix-7 de la Nexys. La tabla incluye los registros de entrada y salida del bloque. Quedan por medir la ocupación del top con el SoC y la frecuencia tras colocar y enrutar.

| Flujo | LUT | FF | DSP | Teselas BRAM |
| --- | ---: | ---: | ---: | ---: |
| OS | 3.865 | 5.269 | 32 | 0 |
| WS | 2.122 | 6.290 | 32 | 0 |
| RS | 2.697 | 6.299 | 32 | 0 |

[Utilización OS](results/strip-8x4-xsim/utilization-os.rpt) · [Utilización WS](results/strip-8x4-xsim/utilization-ws.rpt) · [Utilización RS](results/strip-8x4-xsim/utilization-rs.rpt)

El siguiente contraste para RS es alimentar sus filas desde un búfer que pueda conservar datos entre franjas y medir si evita recargas **en AXI**. El caso actual permite descomponer esa mejora futura en tráfico externo, lecturas locales y costo de precarga.

## Qué cambia con el modelo

El 3×3 integrado es una franja **densa sintética** con ocho canales de entrada y paso 1. El ahorro de RS en esta prueba depende de cuánto se solapan las ventanas. Para ocho posiciones de salida, un filtro de ancho 3 usa diez columnas de entrada diferentes con paso 1. Con paso 2 serían 17 columnas, frente a 24 lecturas sin reutilización horizontal en ambos casos. En el RTL actual también influye el costo de precargar las filas y que el firmware envía la misma franja a los tres flujos. [Sze et al., sec. V-B](https://eems.mit.edu/wp-content/uploads/2017/11/2017_pieee_dnn.pdf) · [Li, secs. II–IV](https://arxiv.org/html/2505.08992v3) · [Park et al.](https://doi.org/10.1109/ACCESS.2020.3025550)

Leí el FlatBuffer del mismo MobileNetV1 INT8 de VWW, SHA-256 `597a384c8c2c8a1276f04702f25013b7838f2f814f1ca7c174d295b73e3d6b7b`. El conteo nominal por capa usa el tamaño de la salida y los productos por salida de cada operador. Incluye posiciones de relleno en convolución y excluye sesgo, postproceso y otros operadores del total de MAC.

| Operador en VWW | Capas | MAC nominales | Parte de las MAC |
| --- | ---: | ---: | ---: |
| Puntual 1×1 | 13 | 6.193.152 | 82,69 % |
| Depthwise 3×3 | 13 | 798.336 | 10,66 % |
| Densa 3×3 | 1 | 497.664 | 6,64 % |
| Clasificador denso | 1 | 512 | 0,01 % |
| **Total** | **28** | **7.489.664** | **100 %** |

La 3×3 densa real de VWW usa **3 canales de entrada, 8 de salida y paso 2**. El resto de las 3×3 son depthwise. En cada una, una salida se forma con el filtro de su propio canal. Este patrón reutiliza datos de forma distinta a una capa densa. La composición por MAC ayuda a elegir casos. Para saber qué domina la latencia quedan por medir los ciclos por operador bajo el mismo contrato INT8 y el mismo presupuesto de memoria. [Modelo fijado de MLCommons](https://github.com/mlcommons/tiny/blob/bceb91c5ad2e2deb295547d81505721d3a87d578/benchmark/training/visual_wake_words/trained_models/vww_96_int8.tflite) · [Eyeriss v2, sec. I-A y figura 4](https://arxiv.org/pdf/1807.07928)

El contraste de VWW ya incluye la 1×1 temprana (operador 2, 8→16) y la capa 3×3 de entrada completa (operador 0). La 1×1 tardía (operador 26, 256→256), una depthwise 3×3 (operador 1) y una 3×3 densa del ResNet-8 de CIFAR-10 permiten ampliar el contraste. Para comparar esas cargas se mantiene el tamaño del arreglo y se registran ciclos de CPU, bytes por nivel, ocupación y posproceso INT8. [Resultados de la 1×1 temprana](../vww_axi/README.md) · [Modelos de MLPerf Tiny](https://mlcommons.org/2025/09/mlperf-tiny-v1-3-tech/)

## Repetir

En PowerShell, desde esta carpeta, `.\run.ps1` ejecuta XSim y síntesis para el bloque aislado. `.\run-axi.ps1` construye el firmware en el contenedor IIC-OSIC-TOOLS y ejecuta los tres modos en Vivado XSim para Windows. Cada script imprime el directorio temporal con los resultados. Para regenerar la figura con Matplotlib, ejecuta `python .\plot.py <isolated.csv> <axi.csv> <comparacion.png>`. Se archivaron también el compilador, los logs de CPU y las huellas de entradas y resultados. [Guía del proyecto](../../docs/00_Proyecto_y_Guias/00_Empezar_aqui.md) · [Huellas](results/strip-8x4-xsim/inputs.sha256)

```powershell
.\run-axi.ps1 -Transport
.\run-axi.ps1 -Transport -Grouped
.\run-axi.ps1 -Transport -Sweep
.\run-axi.ps1 -Hybrid
```

`-Transport` activa el DMA para el ensayo OS. `-Grouped` agrega a la misma corrida CPU y DMA con una sola carga contigua. `-Sweep` ejecuta el barrido de escritura con tamaño variable. `-Hybrid` ejecuta los controles agrupados y mide la ruta mixta y el sondeo de CPU. El lanzador construye con GCC `-O3` en la imagen Docker fijada y usa Vivado XSim 2024.2. Genera los CSV por caso y agregados, las huellas RTL, `firmware/compiler.txt` y `os/simulation.log` en el directorio temporal. [Lanzador](run-axi.ps1) · [Validador](summarize_transport.py)
