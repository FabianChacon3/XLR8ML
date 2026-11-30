# XLR8ML · Pruebas de implementación

## Retomar el proyecto

La tesis estudia en qué tamaños y patrones de reutilización conviene delegar operadores TinyML a un acelerador desacoplado en la Nexys A7-100T. Este README es el punto de entrada del trabajo de implementación en `C:/Users/Fabia/Desktop/XLR8ML_Impl`. El Plan TG y las lecturas están en `TG_Lectures`. [Guía del proyecto y bibliografía](../TG_Lectures/00_Proyecto_y_Guias/00_Empezar_aqui.md)

El flujo actual compila firmware RISC-V con IIC-OSIC-TOOLS en Docker y ejecuta el RTL mixto en Vivado XSim 2024.2 sobre Windows. NEORV32 es el ecosistema de trabajo provisional. La ruta AXI del banco original usa `Xcfu` desactivada. El ensayo comparativo de VWW activa `Xcfu` e incluye una ruta de producto punto por instrucción. La CPU usa registros mapeados en memoria a través de XBUS y el puente AXI4 para invocar el arreglo. UART reporta resultados fuera de las ventanas de medición. [Flujo de compilación, simulación y medición](experiments/axi_gemm/GUIA_FLUJO.md) · [Comparación para el §6.3 del Plan TG](../TG_Lectures/00_Proyecto_y_Guias/03_Comparacion_NEORV32_PULPissimo.md)

### Preparar el entorno en otro PC

En Windows x86-64, instala Git y Docker Desktop con el motor de contenedores Linux. Para simular la integración también necesitas Python 3.10 o posterior en `PATH` y Vivado 2024.2 con soporte para Artix-7. Las dos comprobaciones funcionan sin conectar la Nexys. [Docker Desktop para Windows](https://docs.docker.com/desktop/setup/install/windows-install/) · [Instalación de Vivado 2024.2](https://docs.amd.com/r/2024.2-English/ug973-vivado-release-notes-install-license/Download-and-Installation)

Clona el repositorio desde PowerShell y conserva los finales de línea de los scripts que se ejecutan en Linux.

```powershell
git clone -c core.autocrlf=false https://github.com/FabianChacon3/XLR8ML.git
cd XLR8ML

# Comprueba el compilador RISC-V y la referencia en C de la convolución 1D.
.\tools\setup-env.ps1

# Compila el firmware en Docker y simula NEORV32 y el acelerador por AXI en Windows.
.\tools\setup-env.ps1 -Check XSim
```

El primer comando del script descarga la imagen fijada si hace falta. Reserva unos 17 GB para la imagen descomprimida, más el espacio de Vivado. El chequeo en Docker compara 32.768 salidas. El chequeo con XSim añade nueve casos de multiplicación de matrices de 4×4 con 144 salidas exactas y guarda la evidencia en `experiments/axi_gemm/results/`. Si Vivado está en otra carpeta, pasa la ruta a `vivado.bat` con `-Vivado`.

Para repetir otros experimentos, utiliza el mismo valor de `-Image` en sus lanzadores. Con esa referencia Docker puede descargar la misma versión en otro equipo.

```powershell
$image = 'hpretl/iic-osic-tools@sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c'
$vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat'
.\experiments\axi_gemm\run.ps1 -Image $image -Vivado $vivado -Optimization O3
```

Para seguir con las mediciones del proyecto, consulta los procedimientos de [flujos de datos](experiments/conv_dataflows/README.md), [transferencias por DMA](experiments/axi_dma_probe/README.md) y [Visual Wake Words](experiments/vww_axi/README.md).

### Resultados comprobados

| Ensayo | Resultado |
| --- | --- |
| VWW, capa puntual `1×1` completa, `K=8` | 2.304 píxeles y 2.304 teselas. Las 36.864 salidas INT8 coincidieron con GCC `-O3`. C tomó 8.850.511 ciclos y AXI 5.898.295, una reducción del 33,4 %. Incluye el uso del periférico y la requantización en CPU. Se usaron pesos aprendidos y activaciones sintéticas. [Método y evidencia](experiments/vww_axi/README.md) |
| Flujos OS, WS y RS, bloque 8×4 | XSim comprobó 1.944 acumulados en el banco aislado y otros 384 desde NEORV32 por AXI. En 3×3, RS redujo las lecturas locales de activaciones de 576 a 240 B por franja. OS obtuvo 4,76× frente a C para acumulados INT32. [Reporte](experiments/conv_dataflows/README.md) |
| Tamaño del arreglo `output-stationary` | XSim verificó 1.920 acumulados. Con `K=8`, un 8×8 calcula las mismas 64 salidas en 23 ciclos frente a 60 de cuatro teselas 4×4. Síntesis aislada de 64 frente a 16 DSP. La capa completa sigue medida con el periférico 4×4. [Barrido](experiments/kalagi_os4x4/README.md#barrido-de-tamaño-del-arreglo) |
| VWW con CFU `dot4` | Con 16 bloques y 1.024 salidas exactas, C tomó 245.931 ciclos, AXI 164.319 y CFU 174.408, incluida la preparación de pesos. [Método y evidencia](experiments/vww_axi/README.md#cfu-con-producto-punto-de-cuatro-pares) |
| VWW por fases, 16 bloques con GCC `-O3` | 1.024 salidas INT8 exactas. El total AXI instrumentado fue 183.407 ciclos y la requantización tomó 123.439 (67,3 %). [Método](experiments/vww_axi/README.md#desglose-de-16-bloques) · [CSV](experiments/vww_axi/results/vww-k8-b16-O3-profile-61073a0e1d/summary.csv) |
| VWW, residencia de pesos | 17 corridas en XSim y 5.040 salidas exactas. Con un bloque y recarga inicial, C gana con un píxel activo y AXI gana desde dos en los tamaños probados. Con 16 bloques completos, cargar los pesos una vez reduce AXI de 169.867 a 146.227 ciclos (13,9 %). [Método y punto de cruce](experiments/vww_axi/README.md#barrido-de-residencia-de-pesos-y-punto-de-cruce) · [CSV](experiments/vww_axi/results/resident-b-O3/sweep.csv) |
| Eco con DMA interno | Diez idas y vueltas exactas. A 256 B por sentido, C tomó 3.346 ciclos y DMA 3.452. A 1.024 B, C tomó 13.138 y DMA 12.220. [Prueba DMA](experiments/axi_dma_probe/README.md) |
| Eco AXI común para el §6.3, copia por CPU | NEORV32 completó 15 idas y vueltas exactas en XSim. A 4 y 1.024 B por sentido, las medianas fueron 99 y 12.594 ciclos brutos. El banco completo de PULPissimo elaboró y se quedó en 0 ps. [Procedimiento y evidencia](experiments/soc_echo_common/README.md) |
| GEMM 4×4 integrado, `K=4` | 144 salidas INT32 exactas por compilación. Con `-O3`, 823 ciclos en C y 491 por AXI. El arreglo tomó 11 ciclos, como en la fase de cómputo de Kalagi. El artículo desglosa su tesela con una ruta DMA propia. [Resultados](experiments/axi_gemm/README.md) · [Comparación con Kalagi y Sainz](experiments/axi_gemm/GUIA_FLUJO.md) |
| Transporte AXI de eco | 42 corridas entre 4 y 1.024 bytes por sentido, con cero discrepancias. El banco contó 2.443 escrituras y 2.443 lecturas. [Barrido](experiments/axi_echo/README.md) |

Las cifras de la tabla corresponden a simulación. La corrida completa de VWW cubre el operador puntual completo, con búferes reutilizados por bloques de cuatro píxeles. El desglose usa los primeros 16 bloques de esa ruta. [Corrida de control de 16 bloques](experiments/vww_axi/results/vww-k8-b16-O3-9a343d8652/summary.csv)

### Estado y próximas tareas

1. **Medición por fases de VWW completada.** Se midieron empaquetado y carga, arranque y espera, lectura de acumulados y requantización. Se registraron los bytes útiles, la calibración de las marcas y el total `mcycle`. La ruta agrupada tomó 174.783 ciclos AXI y las marcas cambiaron ese total en +8.624 ciclos. [Medición y evidencia](experiments/vww_axi/README.md#desglose-de-16-bloques)
2. **Barrido de transporte y punto de cruce en XSim completado.** Se mantuvo el arreglo y se varió la frecuencia de recarga de los bancos de pesos. Con 16 bloques de un píxel activo, AXI perdió con dos recargas y ganó por 616 ciclos al cargar los pesos una vez. El eco también verificó acceso autónomo DMEM–AXI–DMEM con el DMA de NEORV32. [Barrido y figura](experiments/vww_axi/README.md#barrido-de-residencia-de-pesos-y-punto-de-cruce) · [Eco DMA](experiments/axi_dma_probe/README.md)
3. **Integración base preparada en Vivado.** El derivado de `D:/TG_test` conecta el maestro `m_axi` sin caché al eco y a GEMM. Con 16 DSP, el build VWW K=8 cerró a 100 MHz con WNS +0,909 ns y generó bitstream. XSim comprobó el top integrado con eco, GEMM y VWW. El informe SAIF estima 24,1 µJ para la ventana de tráfico del primer bloque VWW. El destino PULPissimo v7.0.0 de 576 KiB excedió la BRAM. Una variante de 24 KiB completó el enrutado con 53.748 LUT, 41.097 FF, 6 teselas BRAM y 12 DSP. El informe final de esa variante registra WHS −0,276 ns. NEORV32 sigue como plataforma provisional. La línea base de copia por CPU ya está medida para NEORV32. Quedan por completar esa medición en PULPissimo y el contraste directo de las rutas autónomas. [Integración y reportes](board/neorv32_bringup/README.md) · [Comparación de SoC](../TG_Lectures/00_Proyecto_y_Guias/03_Comparacion_NEORV32_PULPissimo.md)
4. **Validación física pendiente.** La consulta de Vivado del 29 de noviembre de 2026 a las 13:35 encontró cero destinos JTAG. [Log JTAG](board/neorv32_bringup/results/jtag-2026-11-29-1335.log) Los bitstreams de eco, GEMM y VWW están archivados. Cuando haya placa, verificar el arranque por JTAG y el banner UART, luego el barrido de eco, GEMM y VWW con los vectores documentados. Registrar ciclos, reloj y memoria junto a los equivalentes simulados. [Procedimiento de placa](board/neorv32_bringup/README.md)

## Reproducciones de referencia

- [Wishbone de Sainz](results/sainz_wishbone/README.md). Cada una de las tres variantes del banco original registró cuatro lecturas de 16, 14, 14 y 14 ciclos. El primer valor coincide con el publicado.
- [Arreglo 4×4 adaptado de Kalagi](experiments/kalagi_os4x4/README.md). El banco comprobó 384 acumulados INT32. A `K=4` obtuvo 11 ciclos de cómputo y a `K=8`, 15. La síntesis aislada de `K=4` para la Nexys obtuvo 157 LUT y 16 DSP48E1 al solicitar DSP.
- [Latencia CFU de Sainz](results/sainz_cfu/README.md). Reejecución del banco independiente para multiplicación de enteros de 16 bits. Las cuatro invocaciones dieron 8 ciclos.
- [Análisis de Sabatini](results/sabatini_kv260/README.md). Los scripts originales reprodujeron el mapa de la Kria KV260 a partir de 5.400 mediciones. En las 30 combinaciones ensayadas la mejor FPGA tardó entre 13,06 y 21,66 veces el tiempo de la mejor línea base de cuatro núcleos.

## Propuesta de diseño a partir de las mediciones

La réplica adaptada de Kalagi fija el arreglo OS de 4×4 y el contrato INT8 con acumuladores INT32. Los bancos de Sainz y el eco propio fijan el costo inicial de la interfaz. El análisis de Sabatini aporta el método para buscar el cruce. La elección provisional de NEORV32 permite usar el mismo core para comparar el operador C y el periférico.

La primera variante propia conserva el cómputo y añade residencia de pesos en el destino MMIO. La decisión de despacho debe tomar en cuenta filas ocupadas y cuántas veces se cargan los pesos. La ventaja con ocupación mínima fue de 616 ciclos en la mejor corrida de 16 bloques y requiere cotejo en placa. El diseño enrutado pasó de 4.199 a 8.312 LUT y de 3.170 a 3.986 FF con cuatro bancos. Conservó 7 teselas BRAM, 16 DSP y cerró a 100 MHz. Por ese costo, la primera validación física parte de un banco. La versión residente queda como referencia para una implementación que reduzca el costo de decodificar y seleccionar los bancos. [Barrido y fuente](experiments/vww_axi/README.md#barrido-de-residencia-de-pesos-y-punto-de-cruce) · [Comparación en Vivado](experiments/vww_axi/results/resident-b-nexys/README.md)

La CFU `dot4` permite comparar instrucciones personalizadas, código escalar y el periférico AXI con la misma aritmética. Queda perfilar el postproceso y probar una variante que acelere la requantización. [CFU en VWW](experiments/vww_axi/README.md#cfu-con-producto-punto-de-cuatro-pares)

El DMA serializado queda como variante de transporte para lotes contiguos. Para aislar su efecto se puede comparar contra la CPU con los mismos búferes previamente empaquetados y las mismas ventanas. La requantización domina el perfil VWW y su eventual traslado al periférico cambiaría el postproceso. Esa variante requiere una prueba separada con el mismo oráculo INT8. [Eco con DMA](experiments/axi_dma_probe/README.md) · [Perfil VWW](experiments/vww_axi/README.md#desglose-de-16-bloques)

## Proyecto Vivado y tesela de referencia

- El diagnóstico de arranque partió del checkpoint original de `D:/TG_test`. En el diseño integrado para VWW, Vivado obtuvo 4.199 LUT, 3.170 FF, 7 teselas BRAM y 16 DSP, con WNS +0,909 ns a 100 MHz. La estimación SAIF abarca 229,790 µs y anotó el 64 % de las redes. [Arranque, integración y evidencia de potencia](board/neorv32_bringup/README.md)
- [Tesela Visual Wake Words de MLPerf Tiny](experiments/vww_tile/README.md). Con pesos INT8 del MobileNetV1 y activaciones sintéticas, verificamos 16 acumulados crudos en 15 ciclos. También coincidieron las 16 sumas al aplicar sesgo y corrección de punto cero en el banco.

## Referencia Conv1D de ECG

La primera capa del *baseline* de Fonseca et al. (2022) recibe 2.048 muestras de un canal y aplica 16 filtros de longitud 16, con paso 1 y relleno `same`. Adoptamos esa forma para la comprobación completa y usamos una ventana de 64 muestras para la prueba rápida en GHDL. Ambos casos conservan la geometría del filtro y verifican sus dos bordes. Se evalúa una sola capa hasta el acumulado INT32, antes de la recuantización. El artículo de detección de fibrilación de 2025 utiliza modelos propios. [Baseline ECG](https://github.com/karena2/CL-for-1-D-ECG/blob/main/baseline.py#L40) · [Definición del encoder](https://github.com/karena2/CL-for-1-D-ECG/blob/main/import_functions.py#L44) · [Artículo de 2025](https://doi.org/10.15446/ing.investig.114530)

- La semilla predeterminada es `20261127`. Python genera muestras y pesos INT8 con signo y sesgos INT32 entre −1024 y 1023. El punto cero es 0. La longitud y la semilla determinan los vectores de cada corrida.
- Cada salida suma el sesgo y los productos de la ventana con los coeficientes en el orden original. El relleno agrega 7 ceros a la izquierda y 8 a la derecha. El firmware omite los productos con el relleno.
- La referencia Python y el kernel en C calculan las salidas por separado. La comparación recorre todos los valores en orden de posición y canal.
- Los pesos aleatorios sirven para comprobar acumulación y rendimiento. Evaluar detección de fibrilación requiere pesos entrenados, preprocesamiento y una partición de pacientes para validación. Estas pruebas funcionan sin TensorFlow y sin cargar el dataset.

### Repetir las pruebas de ECG

Desde PowerShell, en la raíz del proyecto y con Docker Desktop activo:

```powershell
# Simular 64 muestras en NEORV32
.\tools\run-sim.ps1

# Cotejar las 2048 muestras en C nativo dentro de Docker
.\tools\run-sim.ps1 -HostCheck

# Ejecutar la simulación larga de NEORV32 o variar la semilla
.\tools\run-sim.ps1 -Length 2048
.\tools\run-sim.ps1 -Seed 71
```

El lanzador usa el identificador SHA-256 de la imagen local de IIC-OSIC-TOOLS. Arranca un contenedor temporal, monta esta carpeta y opera con la red deshabilitada. El código de NEORV32 se extrae de la copia versionada en `vendor/`. La revisión está en `vendor/neorv32.commit`. La compilación usa `rv32imc_zicsr_zifencei`, ABI `ilp32` y optimización `-O2`. [Compilación y simulación NEORV32](https://stnolting.github.io/neorv32/ug/#_simulating_the_processor)

Si ya montaste esta carpeta en Linux, el comando equivalente es `bash tools/run-sim.sh 20261127 64`, con Python 3.10+, GNU Make, el compilador anfitrión, `riscv64-unknown-elf-gcc` con soporte RV32 y GHDL. El chequeo nativo genera los vectores de 2.048 muestras y compila la misma función Conv1D con GCC. Compara el tensor completo y sale con error si alguna salida difiere.

El banco GHDL usa un núcleo a 100 MHz con la traza por instrucción desactivada. El script adapta la RAM síncrona en una copia temporal con una variable local al proceso y conserva su flanco, sus registros y la lectura del valor anterior al escribir. Esto reduce el costo de simular la RAM. El GPIO 31 marca el final de la prueba. La corrida de 64 muestras usa 32 KiB de IMEM y 16 KiB de DMEM. La de 2.048 reserva 256 KiB para cada memoria para guardar las salidas y el tensor de referencia completo.

Cada simulación deja un directorio nuevo en `results/` con `ghdl.log`, `expected.csv`, las huellas de los vectores y `environment.txt`. Al pasar las comprobaciones genera `metrics.csv`. Los ciclos brutos cubren el cálculo y la escritura del tensor en la RAM del core. La verificación, la calibración en vacío y UART ocurren fuera de la ventana.

### Resultados de ECG

| Prueba | Qué se comprobó | Ciclos |
| --- | --- | --- |
| 64 muestras en NEORV32 simulado a 100 MHz | 1.024 acumulados INT32, 0 discrepancias. | 434.979 brutos. La medición vacía registró 49 ciclos. [CSV](results/conv1d-l64-20261127-CwUk3D/metrics.csv) |
| 2.048 muestras en C nativo | 32.768 acumulados INT32, 0 discrepancias. | La comprobación es funcional. La corrida larga de GHDL se detuvo por su tiempo de ejecución. La opción queda disponible para una corrida dedicada. [Log](results/conv1d-host-2048.log) |
