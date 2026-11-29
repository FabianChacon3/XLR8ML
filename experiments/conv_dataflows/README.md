# Comparación de flujos de datos OS, WS y RS

XLR8ML compara los tres flujos sobre la misma franja de convolución densa INT8. Se barre `FLOW`, los píxeles por franja (`LANES`), los canales de entrada y salida, y el tamaño cuadrado del filtro (`FILTER`). El bloque devuelve acumulados INT32. La geometría principal procesa 8 píxeles y 4 canales de salida con 32 multiplicadores en paralelo. Se probaron también franjas de 4×4 y un caso de 4×3 con 5 canales de entrada. Las entradas son sintéticas, con paso 1 y la ventana completa contenida en la franja.

| Flujo | Qué conserva entre operaciones |
| --- | --- |
| **OS** · *output-stationary* | Cada posición del arreglo conserva una suma para un píxel y un canal de salida. Las activaciones y pesos se comparten por filas y columnas. |
| **WS** · *weight-stationary* | Cada posición conserva un peso y lo reutiliza al pasar por los píxeles. Un árbol suma los productos de varios canales de entrada y un búfer acumula el resultado por salida. |
| **RS** · *row-stationary* | Retiene una fila de activaciones y una fila de pesos por canal en cada grupo. Desplaza la ventana horizontal sobre esas filas. El prototipo acumula contribuciones de distintas filas del filtro a lo largo del tiempo en un búfer compartido. |

RS adapta la primitiva unidimensional de Eyeriss. El trabajo de referencia añade un mapeo espacial entre varias filas de salida y redes de reutilización entre elementos de procesamiento. El prototipo estudia una sola fila de salida y un ancho de precarga de hasta 8 activaciones por ciclo en la configuración 8×4. [Eyeriss, §V y figuras 5 y 6](https://eems.mit.edu/wp-content/uploads/2016/04/eyeriss_isca_2016.pdf) · [RTL parametrizado](conv_dataflow_tile.sv)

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

El 3×3 integrado es una franja **densa sintética** con ocho canales de entrada y paso 1. El ahorro de RS en esta prueba depende de cuánto se solapan las ventanas. Para ocho posiciones de salida, un filtro de ancho 3 usa diez columnas de entrada diferentes con paso 1. Con paso 2 serían 17 columnas, frente a 24 lecturas sin reutilización horizontal en ambos casos. En el RTL actual también influye el costo de precargar las filas y que el firmware envía la misma franja a los tres flujos. [Sze et al., §V-B](https://eems.mit.edu/wp-content/uploads/2017/11/2017_pieee_dnn.pdf) · [Li, §§II–IV](https://arxiv.org/html/2505.08992v3) · [Park et al.](https://doi.org/10.1109/ACCESS.2020.3025550)

Leí el FlatBuffer del mismo MobileNetV1 INT8 de VWW, SHA-256 `597a384c8c2c8a1276f04702f25013b7838f2f814f1ca7c174d295b73e3d6b7b`. El conteo nominal por capa usa el tamaño de la salida y los productos por salida de cada operador. Incluye posiciones de relleno en convolución y excluye sesgo, postproceso y otros operadores del total de MAC.

| Operador en VWW | Capas | MAC nominales | Parte de las MAC |
| --- | ---: | ---: | ---: |
| Puntual 1×1 | 13 | 6.193.152 | 82,69 % |
| Depthwise 3×3 | 13 | 798.336 | 10,66 % |
| Densa 3×3 | 1 | 497.664 | 6,64 % |
| Clasificador denso | 1 | 512 | 0,01 % |
| **Total** | **28** | **7.489.664** | **100 %** |

La 3×3 densa real de VWW usa **3 canales de entrada, 8 de salida y paso 2**. El resto de las 3×3 son depthwise. En cada una, una salida se forma con el filtro de su propio canal. Este patrón reutiliza datos de forma distinta a una capa densa. La composición por MAC ayuda a elegir casos. Para saber qué domina la latencia quedan por medir los ciclos por operador bajo el mismo contrato INT8 y el mismo presupuesto de memoria. [Modelo fijado de MLCommons](https://github.com/mlcommons/tiny/blob/bceb91c5ad2e2deb295547d81505721d3a87d578/benchmark/training/visual_wake_words/trained_models/vww_96_int8.tflite) · [Eyeriss v2, §I-A y figura 4](https://arxiv.org/pdf/1807.07928)

Los próximos casos extraídos de VWW son una 1×1 temprana (operador 2, 8→16), una 1×1 tardía (operador 26, 256→256), la 3×3 de entrada (operador 0) y una depthwise 3×3 (operador 1). Una 3×3 densa del ResNet-8 de CIFAR-10 de MLPerf Tiny aporta un contraste fuera de MobileNet. Se mantiene el tamaño de arreglo y se registran ciclos de CPU, bytes por nivel, ocupación y postproceso INT8. [Modelos de MLPerf Tiny](https://mlcommons.org/2025/09/mlperf-tiny-v1-3-tech/)

## Repetir

En PowerShell, desde esta carpeta, `.\run.ps1` ejecuta XSim y síntesis para el bloque aislado. `.\run-axi.ps1` construye el firmware en el contenedor IIC-OSIC-TOOLS y ejecuta los tres modos en Vivado XSim para Windows. Cada script imprime el directorio temporal con los resultados. Para regenerar la figura con Matplotlib, ejecuta `python .\plot.py <isolated.csv> <axi.csv> <comparacion.png>`. Se archivaron también el compilador, los logs de CPU y las huellas de entradas y resultados. [Guía del proyecto](../../../TG_Lectures/00_Proyecto_y_Guias/00_Empezar_aqui.md) · [Huellas](results/strip-8x4-xsim/inputs.sha256)
