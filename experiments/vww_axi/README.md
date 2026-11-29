# Capa puntual de Visual Wake Words en NEORV32

La prueba ejecuta el operador `CONV_2D` número 2 del MobileNetV1 INT8 de MLPerf Tiny. Es una capa `1×1` que transforma `[1,48,48,8]` en `[1,48,48,16]`. Usa los 128 pesos y los 16 sesgos aprendidos del modelo. Las activaciones se generan de forma determinista e incluyen un píxel en el punto cero. [Modelo de MLCommons](https://github.com/mlcommons/tiny/blob/bceb91c5ad2e2deb295547d81505721d3a87d578/benchmark/training/visual_wake_words/trained_models/vww_96_int8.tflite) · [Parámetros de la capa](reference.json)

## Qué ejecuta el banco

- NEORV32 simulado en Vivado XSim 2024.2 a 100 MHz, con 16 KiB de IMEM y 8 KiB de DMEM, cachés desactivadas y `Xcfu` desactivada en el banco original. La opción `-Cfu` activa la extensión para la comparación de tres rutas. Reutiliza el RTL y el lanzador de GEMM, con el arreglo configurado en `K=8` y un banco que conserva solo los periféricos usados por la corrida y el temporizador. [Flujo compartido](../axi_gemm/GUIA_FLUJO.md) · [Configuración del banco](../axi_gemm/prepare_testbench.py)
- Los dos caminos recorren la capa en 576 bloques de 4 píxeles. Cada bloque entra a las dos rutas desde la misma DMEM y produce 64 resultados INT8. Los búferes de entrada y salida se reutilizan para que la capa completa se pueda comprobar con 8 KiB de DMEM. Se coteja cada salida y se conserva una huella acumulada.
- C calcula los productos de los ocho canales de entrada y aplica el sesgo compensado. La ruta AXI carga A una vez por bloque y la reutiliza para cuatro grupos de canales de salida. Por grupo empaqueta y carga B, inicia el arreglo, consulta `DONE` y recupera los 16 acumulados INT32. La CPU aplica el mismo sesgo compensado y la misma requantización en ambos caminos.
- La requantización usa el multiplicador y desplazamiento por canal, el punto cero de salida y la saturación de la ReLU fusionada. El firmware coteja elemento a elemento las dos rutas. Una referencia Python calcula por su cuenta con activación centrada y se cotejó elemento a elemento con LiteRT 2.4.1, motor `BUILTIN_REF`. Coincidieron las 36.864 salidas de referencia. El validador compara esa huella con las que reporta el firmware. [Firmware](firmware/main.c) · [Validación LiteRT](litert_validation.json) · [Especificación INT8](https://developers.google.com/edge/litert/conversion/tensorflow/quantization/quantization_spec)

## Qué ciclos se miden

| Medición | Ventana |
| --- | --- |
| C total | Suma de una ventana `mcycle` por bloque para el cálculo, requantización y escritura INT8 en DMEM. |
| AXI total | Suma de una ventana `mcycle` por bloque que cubre empaquetado, escrituras de entrada, inicio, sondeo, lecturas de acumulados, requantización y escritura INT8 en DMEM. |
| Arreglo | Suma de intervalos de cómputo desde `START` aceptado por el arreglo hasta `done`. |
| Servicio AXI | Por escritura, desde el handshake de dirección `AW` hasta la respuesta `B`. Por lectura, desde `AR` hasta `R`. El contador observa las señales en el periférico. |

La generación de la entrada, la preparación inicial del sesgo compensado, la verificación, la huella y UART se ejecutan fuera de las ventanas `mcycle`. Los ciclos de cada ruta son brutos. La calibración se registra aparte. Los intervalos AXI se toman del lado del periférico y cubren solo el servicio de las transacciones. Durante la espera de una tesela, los intervalos de AXI y del arreglo pueden solaparse. Las cifras no se suman para atribuir el resto a una sola etapa. [Contadores RTL](../axi_gemm/xlr8ml_axi_gemm.vhd) · [Validador de la corrida](summarize.py)

## Resultados

| Corrida con GCC `-O3` | Píxeles y teselas | Salidas INT8 exactas | C total | AXI total | Arreglo | Razón C / AXI |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| **576 bloques · capa completa** | **2.304** | **36.864** | **8.850.511** | **5.898.295** | **34.560** | **1,501×** |
| 16 bloques | 64 | 1.024 | 245.867 | 163.839 | 960 | 1,501× |
| 4 bloques · prueba de arranque | 16 | 256 | 61.443 | 40.947 | 240 | 1,501× |

La corrida completa en XSim redujo **2.952.216 ciclos (33,4 %)**. Hubo cero discrepancias entre C y AXI y ambos reprodujeron la huella `8487faf0` de la referencia independiente. El arreglo mantuvo **15 ciclos por tesela**. Las cifras corresponden a la capa puntual con activaciones sintéticas. [Resumen completo](results/vww-k8-b576-O3-1f53e78f7f/summary.csv) · [Totales y rangos por bloque](results/vww-k8-b576-O3-1f53e78f7f/raw.csv) · [Log XSim](results/vww-k8-b576-O3-1f53e78f7f/simulation.log)

Para la capa completa, el banco contó 25.344 escrituras y 39.168 lecturas, con 50.688 y 39.168 ciclos de servicio, respectivamente. En el periférico se observaron **2 ciclos por escritura y 1 por lectura**. La ruta movió 92.160 bytes de activaciones y pesos y leyó 147.456 bytes de acumulados INT32 para producir 36.864 bytes de salida INT8. Los conteos de transacciones incluyen el inicio y el sondeo de estado.

Las corridas cortas permiten verificar el entorno. La de 4 bloques se hizo con el banco inicial de NEORV32, que habilitaba periféricos adicionales. La de 16 usó la misma configuración que la corrida completa. [Resumen de 16 bloques](results/vww-k8-b16-O3-057135e2ec/summary.csv) · [Resumen de 4 bloques](results/vww-k8-b4-O3-758759631e/summary.csv)

## CFU con producto punto de cuatro pares

La opción `-Cfu` añade una ruta al banco VWW. La instrucción `dot4` recibe cuatro bytes INT8 con signo por registro, multiplica los cuatro pares, suma con extensión de signo y devuelve INT32. El RTL registra los cuatro productos y los combina con dos sumas por pares y una suma final. Usa `custom-0` con `funct3=0` y `funct7=0` en la CFU de NEORV32. PULP-NN describe `sdotp4` con acumulación. Esta adaptación devuelve la suma de los cuatro productos y deja al firmware la suma de los dos grupos para `K=8`. [Antecedente PULP-NN, §3(c)](https://pmc.ncbi.nlm.nih.gov/articles/PMC6939244/) · [RTL de la CFU](rtl/neorv32_cpu_alu_cfu.vhd)

Antes de la capa, la CPU prepara 128 B de pesos en palabras de 32 bits. Dentro de la ventana de cada bloque, empaqueta dos palabras por píxel y las reutiliza en los 16 canales de salida. Cada salida usa dos instrucciones, suma el sesgo compensado y pasa por la misma requantización y ReLU que C y AXI. Se registra el costo único de preparar los pesos y se suma al total CFU. La preparación común del sesgo, la comparación de salidas, la prueba de ocho vectores de la instrucción y el reporte quedan fuera de las ventanas.

| Bloques de 4 píxeles | Salidas exactas | C, ciclos | AXI, ciclos | CFU por bloques, ciclos | Preparación CFU, ciclos | CFU total, ciclos | Evidencia |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| 16 | 1.024 | 245.931 | 164.319 | 174.075 | 333 | 174.408 | [CSV](results/vww-k8-b16-O3-cfu-ab604b060e/summary.csv) · [Log](results/vww-k8-b16-O3-cfu-ab604b060e/simulation.log) |

GCC 16.1.0 `-O3` en IIC-OSIC-TOOLS y Vivado XSim 2024.2 a 100 MHz simulados. Cada corrida ejecuta las tres rutas sobre los mismos datos. AXI carga sus pesos por bloque en esta comparación. El barrido con pesos residentes usa otro modo. El firmware comprueba las salidas una a una y el lanzador compara la huella con la referencia independiente. La prueba de instrucción incluye el resultado positivo extremo de 65.536 y el extremo negativo de −65.024. En cuatro bloques con la CFU desactivada, el lanzador produjo el mismo CSV que el control con las fuentes originales. [CSV](results/vww-k8-b16-O3-cfu-ab604b060e/summary.csv) · [Método](#cfu-con-producto-punto-de-cuatro-pares)

Vivado sintetizó el bloque CFU aislado para `xc7a100tcsg324-1` y obtuvo **298 LUT, 65 flip-flops, 0 DSP y 0 teselas BRAM**. El informe de síntesis aislada cuantifica el bloque. La ocupación y la temporización de la CFU integrada quedan por medir en implementación. [Informe de utilización](results/dot4-synth-nexys/utilization.rpt) · [Tcl de síntesis](rtl/synth-dot4.tcl)

Para repetir la comparación desde este directorio en PowerShell, ejecuta `.\run.ps1 -Blocks 16 -Cfu`. El lanzador guarda el ELF, el desensamblado, el CSV y el registro de XSim.

## Desglose de 16 bloques

Vivado XSim 2024.2 a 100 MHz, con firmware compilado en Docker con GCC `-O3`. Las tres variantes procesaron los mismos 64 píxeles y 64 teselas. C y AXI reprodujeron las **1.024 salidas INT8** con cero discrepancias y huella `1060897a` en cada variante.

| Variante | C total | AXI total | Evidencia |
| --- | ---: | ---: | --- |
| `None`, ruta original | 245.867 | 163.839 | [CSV](results/vww-k8-b16-O3-9a343d8652/summary.csv) · [Log](results/vww-k8-b16-O3-9a343d8652/simulation.log) |
| `Grouped`, lectura agrupada | 245.867 | 174.783 | [CSV](results/vww-k8-b16-O3-grouped-e282bdcbcb/summary.csv) · [Log](results/vww-k8-b16-O3-grouped-e282bdcbcb/simulation.log) |
| `Profile`, lectura agrupada y marcas | 245.835 | 183.407 | [CSV](results/vww-k8-b16-O3-profile-61073a0e1d/summary.csv) · [Log](results/vww-k8-b16-O3-profile-61073a0e1d/simulation.log) |

| Fase de CPU en `Profile` | Ventana | Ciclos brutos | Parte del total AXI |
| --- | --- | ---: | ---: |
| Empaquetado y carga | Desde antes del empaquetado de A o B hasta completar sus escrituras. A se carga una vez por bloque y B una vez por tesela. | 27.344 | 14,9 % |
| Arranque y espera | Desde antes de escribir `START` hasta detectar `DONE` en el sondeo. | 3.904 | 2,1 % |
| Lectura de acumulados | Lecturas AXI de 16 INT32 y escritura en un búfer de 64 B por tesela. | 16.000 | 8,7 % |
| Requantización | Lectura del búfer, suma del sesgo compensado, escalado, redondeo, saturación y escritura INT8 en DMEM. | 123.439 | 67,3 % |
| Fuera de las fases | Diferencia frente a la ventana externa. Incluye el control del bucle, el registro de las diferencias y los extremos de la medición externa. | 12.720 | 6,9 % |
| **Total AXI por `mcycle`** | **Suma de las ventanas externas por bloque.** | **183.407** | **100 %** |

El empaquetado y carga se divide en **2.128 ciclos para activaciones** y **25.216 para pesos**. Las fases medidas suman 170.687 ciclos. El búfer de lectura agrupada se reutiliza por tesela.

La medición externa usa `mcycle` de 64 bits y registra por separado 512 ciclos en 16 ventanas vacías. Las marcas internas leen la mitad baja de `mcycle` con `csrr`. Dos marcas delimitan la carga de A y cinco delimitan las cuatro fases de cada tesela. Son 352 lecturas internas y 272 intervalos en la corrida. La calibración fuera de la ventana externa usa un par de lecturas consecutivas por intervalo y suma 816 ciclos (3 por par). Los ciclos de la tabla son brutos.

Agrupar las lecturas cambió el total AXI en **+10.944 ciclos** respecto a la ruta original. Activar las marcas y su registro en la ruta agrupada cambió el total en **+8.624 ciclos** (4,9 % del total agrupado). Esta segunda diferencia mide el efecto observado de instrumentar el binario, incluidos la contabilidad y los cambios de código que hace GCC. [Totales y calibración](results/vww-k8-b16-O3-profile-61073a0e1d/raw.csv) · [Compilador](results/vww-k8-b16-O3-profile-61073a0e1d/compiler.txt) · [Desensamblado](results/vww-k8-b16-O3-profile-61073a0e1d/main.asm)

| Tráfico de `Profile` | Bytes |
| --- | ---: |
| Activaciones A escritas por AXI | 512 |
| Pesos B escritos por AXI, incluidos los reenvíos | 2.048 |
| Acumulados INT32 leídos por AXI | 4.096 |
| `START` y `STATUS` por AXI | 256 + 256 |
| Salida final INT8 escrita en DMEM | 1.024 |

Se movieron 6.656 bytes útiles por AXI y 7.168 bytes al contar también el control. En las tres variantes, el periférico contó 704 escrituras y 1.088 lecturas, incluidos 64 sondeos. El servicio AXI acumuló 1.408 ciclos de escritura y 1.088 de lectura. El arreglo acumuló 960 ciclos (15 por tesela). Los contadores del periférico observan actividad dentro de las ventanas de CPU.

## Barrido de residencia de pesos y punto de cruce

Se compararon 17 corridas en XSim 2024.2 a 100 MHz con GCC `-O3` en Docker. En cada corrida, C y AXI procesaron las mismas posiciones y coincidieron elemento a elemento y con la huella de la referencia Python derivada del FlatBuffer. Se verificaron 5.040 salidas sumando las 17 corridas, con cero discrepancias.

- El periférico opcional guarda cuatro grupos B de 32 B. La CPU selecciona el banco en los bits 2:1 de `START` y recarga los cuatro bancos al empezar y cada `R` bloques. `R=1` es el control con la misma lógica de selección, el mismo código y una recarga por bloque. El modo original sigue disponible. Los bancos añaden 96 B de capacidad lógica de registro frente a un banco B. [Firmware](firmware/main.c) · [RTL de los bancos](../axi_gemm/xlr8ml_axi_gemm.vhd)
- Se barre el número de bloques y las filas activas `P` de cada tesela, de 1 a 4. En cada bloque se usan las primeras `P` posiciones de la referencia. La CPU sigue escribiendo los 32 B de A, el arreglo calcula cuatro filas y el firmware lee y requantiza las salidas de las filas activas. Se conserva `K=8`, el orden de las teselas y la aritmética. El texto ejecutable resultó idéntico entre configuraciones con el mismo número de bloques.
- El tiempo es el `mcycle` bruto por ruta. Incluye recargas y despacho. Los ciclos de recarga del CSV agrupan el tiempo completo de los bloques que recargaron, y los ciclos de reutilización corresponden al resto. La configuración de las ventanas queda fuera y el barrido usa la lectura original de acumulados. El monitor RTL coteja el tráfico, incluidos los dos sondeos de estado por tesela observados en este modo. La huella independiente valida las posiciones activas.
- Por `B` bloques se escriben `32·B` bytes de A y `128·ceil(B/R)` de B. Se leen `64·P·B` bytes de acumulados. La intensidad en la gráfica usa `128·P·B` MAC útiles divididas por todos los bytes AXI, incluido el relleno de A y las palabras de control. El CSV distingue esas MAC útiles de las `512·B` que ejecuta el arreglo. [CSV del barrido](results/resident-b-O3/sweep.csv)

![Ciclos por tamaño y razón C sobre AXI por intensidad](results/resident-b-O3/cycles-and-intensity.png)

| Bloques | Píxeles activos/bloque | R | Recargas | Ciclos C | Ciclos AXI | Bytes B | C / AXI | Ruta ganadora | Evidencia |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| 1 | 1 | 1 | 1 | 3.994 | 5.430 | 128 | 0,736 | C | [CSV](results/vww-k8-b1-O3-p1-r1-361008c178/summary.csv) |
| 1 | 2 | 1 | 1 | 7.800 | 7.164 | 128 | 1,089 | AXI | [CSV](results/vww-k8-b1-O3-p2-r1-31223baa83/summary.csv) |
| 1 | 3 | 1 | 1 | 11.604 | 8.896 | 128 | 1,304 | AXI | [CSV](results/vww-k8-b1-O3-p3-r1-7028aa0857/summary.csv) |
| 1 | 4 | 1 | 1 | 15.401 | 10.621 | 128 | 1,450 | AXI | [CSV](results/vww-k8-b1-O3-p4-r1-f5eab18c2b/summary.csv) |
| 4 | 1 | 1 | 4 | 15.958 | 21.714 | 512 | 0,735 | C | [CSV](results/vww-k8-b4-O3-p1-r1-2dfcc1325e/summary.csv) |
| 4 | 1 | 2 | 2 | 15.958 | 18.562 | 256 | 0,860 | C | [CSV](results/vww-k8-b4-O3-p1-r2-0c1590bede/summary.csv) |
| 4 | 1 | 4 | 1 | 15.958 | 16.986 | 128 | 0,939 | C | [CSV](results/vww-k8-b4-O3-p1-r4-a464ae7f43/summary.csv) |
| 4 | 4 | 1 | 4 | 61.551 | 42.443 | 512 | 1,450 | AXI | [CSV](results/vww-k8-b4-O3-p4-r1-c080ebdf73/summary.csv) |
| 4 | 4 | 4 | 1 | 61.551 | 37.715 | 128 | 1,632 | AXI | [CSV](results/vww-k8-b4-O3-p4-r4-0f7eb6023f/summary.csv) |
| 5 | 1 | 2 | 3 | 19.944 | 23.987 | 384 | 0,831 | C | [CSV](results/vww-k8-b5-O3-p1-r2-1ced5dbe44/summary.csv) |
| 16 | 1 | 1 | 16 | 63.930 | 86.954 | 2.048 | 0,735 | C | [CSV](results/vww-k8-b16-O3-p1-r1-a581fcab97/summary.csv) |
| 16 | 1 | 4 | 4 | 63.930 | 68.042 | 512 | 0,940 | C | [CSV](results/vww-k8-b16-O3-p1-r4-005fa3dd49/summary.csv) |
| 16 | 1 | 8 | 2 | 63.930 | 64.890 | 256 | 0,985 | C | [CSV](results/vww-k8-b16-O3-p1-r8-110918a53c/summary.csv) |
| 16 | 1 | 16 | 1 | 63.930 | 63.314 | 128 | 1,010 | AXI | [CSV](results/vww-k8-b16-O3-p1-r16-09a2e2a624/summary.csv) |
| 16 | 4 | 1 | 16 | 246.299 | 169.867 | 2.048 | 1,450 | AXI | [CSV](results/vww-k8-b16-O3-p4-r1-9a05537a4a/summary.csv) |
| 16 | 4 | 4 | 4 | 246.299 | 150.955 | 512 | 1,632 | AXI | [CSV](results/vww-k8-b16-O3-p4-r4-61880f14b2/summary.csv) |
| 16 | 4 | 16 | 1 | 246.299 | 146.227 | 128 | 1,684 | AXI | [CSV](results/vww-k8-b16-O3-p4-r16-833614594b/summary.csv) |

**Cruce por ocupación.** Con un bloque y carga inicial de pesos, C gana con un píxel activo. AXI gana desde dos en los tamaños probados. La comparación pasa de 3.994 frente a 5.430 ciclos a 7.800 frente a 7.164.

**Cruce por reutilización.** Con 16 bloques de un píxel activo, C registra 63.930 ciclos. AXI queda en 64.890 con dos recargas (`R=8`), y en 63.314 con una carga (`R=16`). El margen de 616 ciclos exige cotejo en placa. Con los 64 píxeles activos, pasar de `R=1` a `R=16` reduce AXI de 169.867 a 146.227 ciclos (**13,9 %**) y los bytes B de 2.048 a 128. La ruta original histórica de 16 bloques, que usa un solo banco y código especializado para cuatro filas, tomó 163.839 ciclos. [Línea base original](results/vww-k8-b16-O3-9a343d8652/summary.csv)

**Predicción y contraste.** A un píxel activo, ajustar los dos casos extremos de cuatro bloques da 1.576 ciclos adicionales por bloque con recarga y 3.852,5 ciclos por bloque reutilizado. Con cinco bloques y `R=2` se predijeron 23.990,5 ciclos con tres recargas y se midieron 23.987. Este contraste corresponde a la misma aritmética, compilación y ventana de medición.

### Costo de los bancos en Vivado

La comparación física usa la misma IMEM de 16 bloques, SoC, arreglo K=8 mapeado a DSP y restricciones de 100 MHz. Se habilitaron los cuatro bancos en el destino AXI. El top enrutado pasó de 4.199 a 8.312 LUT y de 3.170 a 3.986 FF. Ambos resultados conservaron 7 teselas BRAM y 16 DSP. La holgura WNS pasó de +0,909 a +0,754 ns. Los ciclos del barrido provienen de XSim, con firmware que selecciona y reutiliza los cuatro bancos. [Comparación física y reproducción](results/resident-b-nexys/README.md)

## Repetir la prueba

Abre PowerShell en `XLR8ML_Impl/experiments/vww_axi`. Se necesita Docker Desktop con la imagen local de IIC-OSIC-TOOLS, Vivado 2024.2, Python 3.10 o posterior y las carpetas vecinas. Los pesos y la referencia ya están incluidos. El comando corto permite comprobar el entorno antes de ejecutar la capa completa.

```powershell
.\run.ps1 -Blocks 16 -Optimization O3
.\run.ps1 -Blocks 16 -Optimization O3 -PhaseMode Grouped
.\run.ps1 -Blocks 16 -Optimization O3 -PhaseMode Profile
.\run.ps1 -Blocks 16 -Optimization O3 -WeightReuse 8 -ActivePixels 1
.\run.ps1 -Blocks 16 -Optimization O3 -WeightReuse 16 -ActivePixels 1
.\run.ps1 -Optimization O3
```

Cada corrida crea un directorio en `results/` con `raw.csv`, `summary.csv`, `simulation.log`, `compiler.txt`, `rtl.sha256`, ELF y desensamblado. El log debe terminar con `END_VWW_AXI` y los contadores de AXI. En modo `Profile`, el validador exige también `VWW_PHASES` y `VWW_PHASE_EMPTY` y guarda sus métricas en ambos CSV. Al correr la capa completa, el validador exige 576 bloques, 36.864 resultados, cero discrepancias y la huella `8487faf0`. Durante la corrida larga, XSim registra el tiempo simulado cada 20 ms. [Lanzador](run.ps1)

Para regenerar el CSV consolidado y la gráfica con Matplotlib, pasa una corrida validada por combinación. La lista de directorios fuente queda registrada en la última columna del consolidado.

```powershell
$runs = (Import-Csv .\results\resident-b-O3\sweep.csv).run_id | ForEach-Object { Join-Path .\results $_ }
python .\plot_reuse.py .\results\resident-b-O3 @runs
```

Para regenerar el encabezado y la referencia, usa el FlatBuffer original. El extractor comprueba su identidad y vuelve a calcular los parámetros.

```powershell
$model = Join-Path ([System.IO.Path]::GetTempPath()) 'vww_96_int8.tflite'
$uri = 'https://raw.githubusercontent.com/mlcommons/tiny/bceb91c5ad2e2deb295547d81505721d3a87d578/benchmark/training/visual_wake_words/trained_models/vww_96_int8.tflite'
$out = Join-Path ([System.IO.Path]::GetTempPath()) ('vww-reference-' + [guid]::NewGuid().ToString('N'))
Invoke-WebRequest -Uri $uri -OutFile $model
python .\extract_vww_layer.py $model $out
```

Compara el `vww_layer.h` generado con `firmware/vww_layer.h` y el `reference.json` generado con el de este directorio. Para repetir el cotejo independiente, ejecuta `python .\validate_litert.py $model` en un entorno con `ai-edge-litert==2.4.1` y NumPy. [Extractor](extract_vww_layer.py) · [Cotejo oficial](validate_litert.py)
