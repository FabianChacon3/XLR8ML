# Arreglo sistólico 4×4 de Kalagi

Adaptación independiente del camino de cómputo *output-stationary* descrito por Kalagi et al. Un bloque de activaciones `A[4×K]` y pesos `B[K×4]` entra con signo INT8. Cada elemento de procesamiento acumula un resultado INT32. El artículo describe un acumulador de 64 bits. [Secciones 5.1, 5.2 y 7.5 del artículo](https://link.springer.com/article/10.1007/s44163-026-02003-7)

## Qué mide el banco

El RTL captura la tesela completa en el flanco que acepta `start`. La fila `i` de A entra al borde oeste con un retardo de `i` ciclos y viaja al este. La columna `j` de B entra al borde norte con un retardo de `j` ciclos y viaja al sur. Los operandos llevan marcas de validez y fin que avanzan con ellos. La llegada del último par al elemento inferior derecho dispara la publicación registrada del resultado y el pulso `done` en el siguiente flanco.

Cada operación se mide desde el flanco posterior a la aceptación de `start` hasta el flanco que publica `done`, inclusive. Con carga continua y sin esperas, la última multiplicación cae en el flanco `K + 6` y `done` en `K + 7`. Se calcula GEMM directo en el banco y se cotejan todos los acumulados, incluidas teselas con extremos INT8, signo mixto, reinicio de sumas con ceros y ocho entradas pseudoaleatorias por K.

| Profundidad K | Teselas | MAC por tesela | Salidas comprobadas | Discrepancias | Ciclos | Tiempo a 100 MHz | GOPS |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 4 | 12 | 64 | 192 | 0 | 11 | 110 ns | 1,164 |
| 8 | 12 | 128 | 192 | 0 | 15 | 150 ns | 1,707 |

GOPS cuenta dos operaciones por MAC. Los 11 ciclos para K=4 coinciden con la fase de cómputo en XSim del artículo. En K=8 cambia la profundidad del producto y siguen activos 16 elementos de procesamiento. El reloj de 100 MHz es el estímulo del banco simulado. La frecuencia máxima queda pendiente de la implementación física. El banco entrega la tesela en puertos paralelos y registra sus resultados. Los 320 ns de la tesela completa del artículo incluyen control y transporte AXI/DMA, fuera de este banco. [Resultados por tesela del artículo, tabla 5](https://link.springer.com/article/10.1007/s44163-026-02003-7/tables/5)

## Barrido de tamaño del arreglo

El 4×4 reproduce el tamaño de Kalagi y sirve como control. Se parametrizaron filas y columnas, manteniendo `K=8`, el cómputo INT8/INT32 y el flujo interno `output-stationary`. Las filas corresponden a píxeles y las columnas a canales de salida. Las formas mayores tienen la misma interfaz de control y operandos paralelos más anchos en el banco aislado. El periférico AXI del SoC sigue usando los parámetros 4×4.

### Medición aislada en Vivado

El banco XSim comprobó **1.920 acumulados INT32**, incluidos 1.728 del barrido `K=8` y 192 del control histórico `K=4`. Se probaron 12 teselas por configuración con extremos con signo, ceros y patrones deterministas. También se repitió el banco histórico en Docker y se verificó el periférico AXI 4×4 con el firmware GEMM original en Docker y XSim. [Registro XSim](results/tile-size-sweep-k8/xsim.log) · [Control integrado](results/tile-size-sweep-k8/integration-summary.csv)

| Arreglo | Ciclos por tesela | Salidas por tesela | GOPS de cómputo a 100 MHz | LUT | FF | DSP | Evidencia |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| 4×4 | 15 | 16 | 1,71 | 233 | 1.054 | 16 | [Utilización](results/tile-size-sweep-k8/utilization-4x4.rpt) |
| 4×8 | 19 | 32 | 2,69 | 360 | 1.902 | 32 | [Utilización](results/tile-size-sweep-k8/utilization-4x8.rpt) |
| 8×4 | 19 | 32 | 2,69 | 588 | 1.920 | 32 | [Utilización](results/tile-size-sweep-k8/utilization-8x4.rpt) |
| 8×8 | 23 | 64 | 4,45 | 511 | 3.408 | 64 | [Utilización](results/tile-size-sweep-k8/utilization-8x8.rpt) |

Cada celda usa un DSP en esta síntesis sobre `xc7a100tcsg324-1`. Las cuatro formas conservan operandos en registros y registran cero bloques BRAM en el arreglo aislado. Una tesela más larga en una o ambas direcciones requiere más ciclos de llenado y vaciado. Aun así, para **64 salidas**, cuatro teselas 4×4 consumen **60 ciclos medidos** de arreglo y una tesela 8×8, **23**. Para un solo píxel y 16 canales, el mismo cálculo por teselas da 38 ciclos con 4×8 y 46 con 8×8 si hay que llenar de ceros las filas sobrantes. Las cifras a 100 MHz usan el reloj simulado. Falta comprobar el reloj y los recursos de las formas mayores integradas y enrutadas. [Síntesis](results/tile-size-sweep-k8/synthesis.log) · [CSV](results/tile-size-sweep-k8/summary.csv)

### Tráfico estimado para la capa VWW

Se aplica el orden de bucles actual. Las activaciones se cargan una vez por grupo de píxeles y los pesos se vuelven a cargar para cada grupo. El modelo cuenta 18.432 B de activaciones, 147.456 B de acumulados INT32 y el tráfico variable de pesos. Supone una escritura de arranque y un sondeo exitoso de 32 bits por tesela. Para 4×4 el total coincide con los 25.344 accesos de escritura y 39.168 de lectura del banco VWW. [Capa VWW y transacciones](../vww_axi/README.md)

| Arreglo | Teselas | Ciclos de arreglo para la capa | Pesos, B | Tráfico AXI total, B | MAC útiles por B | GOPS en el escenario de copia |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 4×4 | 2.304 | 34.560 | 73.728 | 258.048 | 1,14 | 0,037 |
| 4×8 | 1.152 | 21.888 | 73.728 | 248.832 | 1,19 | 0,039 |
| 8×4 | 1.152 | 21.888 | 36.864 | 211.968 | 1,39 | 0,046 |
| 8×8 | 576 | 13.248 | 36.864 | 207.360 | 1,42 | 0,047 |

La última columna usa la tasa de escritura y lectura de `AXI-Echo` común con bloques de 1.024 B por sentido a 100 MHz. Se estiman los tiempos de los dos sentidos por separado y se suman. Las tasas pertenecen a `AXI-Echo`. El modelo sirve para comparar formas con una hipótesis de transporte común. Para un Roofline del operador queda medir la transferencia efectiva y las ventanas de cada arreglo con firmware integrado. [Tasas de referencia](../soc_echo_common/results/neorv32-cpu-xsim/summary.csv) · [Park et al.](https://doi.org/10.1109/ACCESS.2020.3025550)

El 8×8 muestra **2,61×** para cómputo aislado de la misma capa y **19,6 %** menos tráfico previsto. El 8×4 y el 8×8 recargan la misma cantidad de pesos y devuelven los mismos acumulados. El 8×8 ahorra comandos, ejecuta menos ciclos de arreglo y pide el doble de DSP que 8×4. El 8×4 es un candidato para integrar primero si buscamos probar reutilización con 32 DSP. El próximo contraste controlado de flujo interno es `output-stationary` frente a `weight-stationary` para una misma forma y el mismo presupuesto de memoria. [Eyeriss](https://eems.mit.edu/wp-content/uploads/2016/04/eyeriss_isca_2016.pdf)

Ejecuta `.\run-sweep.ps1` desde esta carpeta para repetir las pruebas con Vivado 2024.2 y Python. El lanzador deja los informes, los registros y el CSV en el directorio temporal que imprime.

## Repetir en Docker

Desde PowerShell en esta carpeta, con la imagen de IIC-OSIC-TOOLS en Docker Desktop:

```powershell
$project = (Get-Location).Path
$image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c'
docker run --rm --pull=never --network none `
  --mount "type=bind,source=$project,target=/project" `
  --env "XLR8ML_DOCKER_IMAGE=$image" --entrypoint /bin/bash $image `
  -lc 'bash /project/run.sh'
```

También se puede usar `bash run.sh` en Linux con Icarus Verilog. El script ejecuta las 24 teselas y genera [el registro](results/simulation.log) y [los resultados CSV](results/metrics.csv). El generador de casos usa una semilla fija en el banco.

## Síntesis aislada para la Nexys

Usamos Vivado 2024.2 en modo *out-of-context* para `xc7a100tcsg324-1` y `K=4`. La opción `dsp` activa `USE_DSP` en el producto de cada elemento de procesamiento. Mantuvimos la aritmética, los puertos y el banco de pruebas. [Propiedad USE_DSP](https://docs.amd.com/r/2024.2-English/ug912-vivado-properties/USE_DSP)

| Variante | LUT | Registros | DSP48E1 | BRAM |
| --- | ---: | ---: | ---: | ---: |
| Automática | 1.673 | 1.493 | 0 | 0 |
| Solicitud de DSP | 157 | 797 | 16 | 0 |

La opción con DSP usó **90,6 % menos LUT** en este bloque. Los operandos se retienen en registros. La síntesis aislada mide recursos del arreglo por separado. Quedan por incorporar la BRAM y la interfaz del SoC, colocar, rutear y comprobar el reloj en la placa. [Utilización automática](results/synthesis-k4-utilization.rpt) · [Utilización con DSP](results/synthesis-k4-dsp-utilization.rpt)

```powershell
& 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat' -mode batch -nojournal -nolog -source ./synth-k4.tcl -tclargs auto
& 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat' -mode batch -nojournal -nolog -source ./synth-k4.tcl -tclargs dsp
```

