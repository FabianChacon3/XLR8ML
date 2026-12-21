# XLR8ML · Pruebas de implementación

## Retomar el proyecto

La tesis estudia en qué tamaños y patrones de reutilización conviene delegar operadores TinyML a un acelerador desacoplado en la Nexys A7-100T. Este README es el punto de entrada del repositorio de implementación. La documentación y la guía de lecturas están en `docs/`. [Guía del proyecto y bibliografía](docs/00_Proyecto_y_Guias/00_Empezar_aqui.md)

El diagrama de nivel superior muestra el flujo de CPU, acelerador y memoria. La auditoría reúne las comprobaciones de las variantes y los siguientes ensayos. [Diagrama y auditoría](docs/00_Proyecto_y_Guias/04_Top_level_y_auditoria.md)

El flujo actual compila firmware RISC-V con IIC-OSIC-TOOLS en Docker y ejecuta el RTL mixto en Vivado XSim 2024.2 sobre Windows. NEORV32 es el ecosistema de trabajo provisional. La ruta AXI del banco original usa `Xcfu` desactivada. El ensayo comparativo de VWW activa `Xcfu` e incluye una ruta de producto punto por instrucción. La CPU usa registros mapeados en memoria a través de XBUS y el puente AXI4 para invocar el arreglo. UART reporta resultados fuera de las ventanas de medición. [Flujo de compilación, simulación y medición](experiments/axi_gemm/GUIA_FLUJO.md) · [Comparación para el sec. 6.3 del Plan TG](docs/00_Proyecto_y_Guias/03_Comparacion_NEORV32_PULPissimo.md)

## Documentación

La documentación de proyecto está consolidada en [`docs/`](docs/README.md): guías, fichas técnicas, comparación NEORV32–PULPissimo, plan de publicación, reportes de reproducibilidad y notas de estudio. Los enlaces a papers abren directamente la biblioteca local `../TG_Lectures/`, situada junto a este repositorio. El [inventario de PDFs](docs/BIBLIOTECA_PDFS.md) explica esa disposición y sus límites al navegar desde GitHub.

| Quiero… | Punto de entrada |
| --- | --- |
| Entender la tesis y el orden de lectura | [Empezar aquí](docs/00_Proyecto_y_Guias/00_Empezar_aqui.md) |
| Encontrar un paper o verificar una cita | [Catálogo](docs/00_Proyecto_y_Guias/01_Catalogo_de_lecturas.md) · [Fichas técnicas](docs/00_Proyecto_y_Guias/02_Fichas_tecnicas.md) |
| Ver la arquitectura y el alcance de la evidencia | [Diagrama y auditoría técnica](docs/00_Proyecto_y_Guias/04_Top_level_y_auditoria.md) |
| Consultar el estudio de transporte AFib más reciente | [Índice del experimento](experiments/afib_vec_transport/README.md) · [Barrido mínimo CNN1 y +Vec](experiments/afib_vec_transport/README_MINIMAL_SWEEP.md) |
| Revisar la validación ISA/SoC y la exploración de NEORV32 | [Validación del ecosistema (10/10)](experiments/ecosystem_validation/README.md) · [Exploración ISA NEORV32 (`N0–N7`)](experiments/neorv32_isa_explore/README.md) · [RISCOF local (`62/63`)](experiments/riscof_compliance/README.md) |
| Ver las 6 evaluaciones no físicas cerradas (dic. 2026) | [Auto-Tile multicanal + `VDMEM C≥4` (`CNN4 3/3` / `HAR 6/6`)](experiments/afib_multichannel_autotile/README.md) · [`z-score` co-diseño](experiments/afib_zscore_opt/README.md) · [DDR2 dual-clock integrado](experiments/ddr2_integrated_soc/README.md) · [`RV32IMC`](experiments/afib_rvc_eval/README.md) · [Reset `xpm_cdc` + netlist gate-level](experiments/sdf_timing_sim/README.md) · [RISCOF `62/63`](experiments/riscof_compliance/README.md) |
| Comparar las variantes de referencia | [Matriz de diseños](results/design_matrix/README.md) |

### Mapa del repositorio

| Ruta | Responsabilidad |
| --- | --- |
| [`docs/`](docs/README.md) | Guías vigentes, bibliografía y archivo histórico identificado. |
| [`experiments/`](experiments/) | Bancos por experimento, firmware, lanzadores y resultados asociados. Cada README define el caso y cómo repetirlo. |
| [`board/`](board/neorv32_bringup/README.md) | Integración en la Nexys, restricciones, bitstreams e informes de implementación. |
| [`results/`](results/) | Reproducciones de referencia, corridas del banco Conv1D y matriz de diseños. Los resultados de otros bancos permanecen dentro de su experimento. |
| [`firmware/`](firmware/) | Firmware del banco Conv1D inicial; los experimentos posteriores conservan el suyo en su carpeta. |
| [`tools/`](tools/) | Preparación del entorno y lanzadores comunes de los bancos. |
| [`vendor/`](vendor/) | Fuentes externas fijadas para reproducibilidad. |
| [`graphify-out/`](graphify-out/) | Grafos y vistas generadas para explorar relaciones; su fecha y cobertura deben consultarse en el reporte. |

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

El scratchpad de AFib comparte la DMEM de doble puerto con Conv1D. Su variante, informes y procedimiento están en el experimento. [AFib con scratchpad](experiments/afib_scratchpad/README.md)

El banco de [transporte DDR2 ↔ BRAM](experiments/ddr2_transport/README.md) compara copia por CPU y por DMA interno de NEORV32 con un controlador MIG y el modelo de memoria de Vivado XSim. Incluye el control con datos residentes en BRAM y deja ciclos separados por dirección, paridad y conteos AXI.

El banco de DMA AXI4 por ráfagas añade un maestro propio entre un búfer BRAM y MIG. Compara ráfagas de hasta 32 palabras con transacciones de una palabra en el mismo motor y registra el área de cada bloque. [Experimento y reproducción](experiments/ddr2_burst_dma/README.md)

| Ensayo | Resultado |
| --- | --- |
| VWW, capa puntual `1×1` completa, `K=8` | 2.304 píxeles y 2.304 teselas. Las 36.864 salidas INT8 coincidieron con GCC `-O3`. C tomó 8.850.511 ciclos y AXI 5.898.295, una reducción del 33,4 %. Incluye el uso del periférico y la requantización en CPU. Se usaron pesos aprendidos y activaciones sintéticas. [Método y evidencia](experiments/vww_axi/README.md) |
| Flujos OS, WS y RS, bloque 8×4 | XSim comprobó 1.944 acumulados en el banco aislado y otros 384 desde NEORV32 por AXI. En 3×3, RS redujo las lecturas locales de activaciones de 576 a 240 B por franja. OS obtuvo 4,76× frente a C para acumulados INT32. [Reporte](experiments/conv_dataflows/README.md) |
| CPU y DMA en la franja 3×3 OS 8×4 | El control histórico se reprodujo. Con los mismos operandos preempaquetados, CPU tomó 16.868 ciclos y DMA con dos cargas tomó 18.452 en cuatro franjas. Cada ruta obtuvo 128 acumulados exactos. [Comparación y reproducción](experiments/conv_dataflows/README.md#transporte-serializado-en-la-franja-os-84) |
| DMA de entrada y lectura por CPU | En la 3×3, la ruta mixta ahorró 56 ciclos por franja (1,3 %). En 16 bloques de VWW con pesos residentes, usar DMA para 32 B de activaciones por bloque añadió 5.840 ciclos (3,5 %). Se verificaron 128 y 1.024 salidas por ruta, respectivamente. [3×3](experiments/conv_dataflows/README.md#dma-de-entrada-y-lectura-por-cpu) · [VWW](experiments/vww_axi/README.md#dma-de-activaciones-con-pesos-residentes) |
| VWW con requantización en el periférico, 16 bloques | 1.024 salidas INT8 exactas. Con copia por CPU en ambas rutas, la latencia bajó de 183.407 a 50.768 ciclos, incluida la configuración. Los bytes útiles de retorno bajaron de 4.096 a 1.024. [Comparación y reproducción](experiments/vww_axi/README.md#requantización-int8-en-el-periférico) |
| VWW con salida INT8 combinacional, capa 1×1 completa | 36.864 salidas exactas en XSim. La latencia bajó de 5.910.391 a 1.520.784 ciclos (74,3 %) y el retorno útil de 147.456 a 36.864 B. El periférico aislado registró WNS de −19,042 ns a 100 MHz. [Capa completa](experiments/vww_axi/README.md#capa-11-completa) · [Área y temporización](experiments/vww_axi/README.md#área-y-temporización-del-periférico) |
| VWW con salida INT8 segmentada, capa 1×1 completa | 36.864 salidas exactas, 1.569.168 ciclos y 36.864 B útiles de retorno. El periférico aislado cerró a 100 MHz con WNS +0,775 ns, 2.920 LUT, 3.636 FF y 20 DSP. [Requantización segmentada](experiments/vww_axi/README.md#requantización-segmentada) |
| VWW con salida INT8 segmentada en el SoC para la Nexys | En 16 bloques, 1.024 salidas exactas. La ruta bajó de 376.015 a 82.097 ciclos (78,2 %) y de 4.096 a 1.024 B útiles de retorno. [Medición y reproducción](board/neorv32_bringup/README.md#salida-int8-segmentada-en-el-soc) |
| Tamaño del arreglo `output-stationary` | XSim verificó 1.920 acumulados. Con `K=8`, un 8×8 calcula las mismas 64 salidas en 23 ciclos frente a 60 de cuatro teselas 4×4. Síntesis aislada de 64 frente a 16 DSP. La capa completa sigue medida con el periférico 4×4. [Barrido](experiments/kalagi_os4x4/README.md#barrido-de-tamaño-del-arreglo) |
| VWW con CFU `dot4` | Con 16 bloques y 1.024 salidas exactas, C tomó 245.931 ciclos, AXI 164.319 y CFU 174.408, incluida la preparación de pesos. [Método y evidencia](experiments/vww_axi/README.md#cfu-con-producto-punto-de-cuatro-pares) |
| VWW por fases, 16 bloques con GCC `-O3` | 1.024 salidas INT8 exactas. El total AXI instrumentado fue 183.407 ciclos y la requantización tomó 123.439 (67,3 %). [Método](experiments/vww_axi/README.md#desglose-de-16-bloques) · [CSV](experiments/vww_axi/results/vww-k8-b16-O3-profile-61073a0e1d/summary.csv) |
| VWW, residencia de pesos | 17 corridas en XSim y 5.040 salidas exactas. Con un bloque y recarga inicial, C gana con un píxel activo y AXI gana desde dos en los tamaños probados. Con 16 bloques completos, cargar los pesos una vez reduce AXI de 169.867 a 146.227 ciclos (13,9 %). [Método y punto de cruce](experiments/vww_axi/README.md#barrido-de-residencia-de-pesos-y-punto-de-cruce) · [CSV](experiments/vww_axi/results/resident-b-O3/sweep.csv) |
| `AXI-Echo` con DMA interno | Diez idas y vueltas exactas. A 256 B por sentido, C tomó 3.346 ciclos y DMA 3.452. A 1.024 B, C tomó 13.138 y DMA 12.220. [Prueba DMA](experiments/axi_dma_probe/README.md) |
| `AXI-Echo` común para el sec. 6.3, copia por CPU | `NEORV32-SoC` completó 15 idas y vueltas exactas en XSim. A 4 y 1.024 B por sentido, las medianas fueron 99 y 12.594 ciclos brutos. El banco completo de `PULPissimo-Ref` elaboró y se quedó en 0 ps. [Procedimiento y evidencia](experiments/soc_echo_common/README.md) |
| `GEMM-4x4` integrado, `K=4` | 144 salidas INT32 exactas por compilación. Con `-O3`, 823 ciclos en C y 491 por AXI. El arreglo tomó 11 ciclos, como en la fase de cómputo de Kalagi. El artículo desglosa su tesela con una ruta DMA propia. [Resultados](experiments/axi_gemm/README.md) · [Comparación con Kalagi y Sainz](experiments/axi_gemm/GUIA_FLUJO.md) |
| Transporte `AXI-Echo` | 42 corridas entre 4 y 1.024 bytes por sentido, con cero discrepancias. El banco contó 2.443 escrituras y 2.443 lecturas. [Barrido](experiments/axi_echo/README.md) |

Las cifras de la tabla corresponden a simulación. La corrida completa de VWW cubre el operador puntual completo, con búferes reutilizados por bloques de cuatro píxeles. El desglose usa los primeros 16 bloques de esa ruta. [Corrida de control de 16 bloques](experiments/vww_axi/results/vww-k8-b16-O3-9a343d8652/summary.csv)

### Estado y próximas tareas

Los puntos siguientes documentan la integración VWW y su preparación para placa. Para el seguimiento posterior de AFib, consulta el [estado de arquitectura](docs/00_Proyecto_y_Guias/04_Top_level_y_auditoria.md) y el [estudio de medición mínima](experiments/afib_vec_transport/README_MINIMAL_SWEEP.md).

1. **Transporte por CPU y DMA medido en XSim.** En la franja 3×3, la menor latencia se obtuvo al cargar 528 B con DMA y recuperar 128 B por CPU. En VWW con pesos residentes, la menor latencia se obtuvo con copia por CPU en ambos sentidos. Las dos pruebas incluyen el sondeo y conservan los mismos bytes por sentido en cada contraste. [Ensayo 3×3](experiments/conv_dataflows/README.md#dma-de-entrada-y-lectura-por-cpu) · [Ensayo VWW](experiments/vww_axi/README.md#dma-de-activaciones-con-pesos-residentes)
2. **Requantización segmentada integrada en el SoC.** XSim verificó 16 bloques en el SoC y 576 en el banco de operador. Vivado generó el bitstream del SoC con el firmware de 576 bloques. Cerró a 100 MHz con márgenes de +0,848 ns de setup y +0,024 ns de hold. Queda el cotejo en placa. [Tcl y evidencia](board/neorv32_bringup/README.md#regenerar-el-bitstream-con-el-tcl-y-la-imem-archivada) · [Banco de operador](experiments/vww_axi/README.md#requantización-segmentada)
3. **Integración base preparada en Vivado.** El derivado de `D:/TG_test` conecta el maestro `m_axi` sin caché a `AXI-Echo` y a `GEMM-4x4`. Con 16 DSP, el build VWW K=8 cerró a 100 MHz con WNS +0,909 ns y generó bitstream. XSim comprobó el top integrado con `AXI-Echo`, `GEMM-4x4` y `VWW-1x1`. El informe SAIF estima 24,1 µJ para la ventana de tráfico del primer bloque VWW. El destino `PULPissimo-Ref` v7.0.0 de 576 KiB excedió la BRAM. Una variante de 24 KiB completó el enrutado con 53.748 LUT, 41.097 FF, 6 teselas BRAM y 12 DSP. El informe final de esa variante registra WHS −0,276 ns. `NEORV32-SoC` quedó como plataforma de trabajo. La línea base de copia por CPU ya está medida para NEORV32. Quedan por completar esa medición en PULPissimo si sale de `0 ps` y el contraste directo de las rutas autónomas. [Integración y reportes](board/neorv32_bringup/README.md) · [Comparación de SoC](docs/00_Proyecto_y_Guias/03_Comparacion_NEORV32_PULPissimo.md)
4. **Validación física pendiente.** La consulta de Vivado del 30 de noviembre de 2026 encontró cero destinos JTAG. Están archivados los bitstreams de `AXI-Echo`, `GEMM-4x4`, `VWW-1x1` (`VWW576`) y las cuatro versiones `ECG-AFib`. Al detectar la Nexys, verificar el arranque por JTAG y el banner UART. Ejecutar `AXI-Echo` y `GEMM-4x4` antes del cotejo `VWW-1x1` / `ECG-AFib`. Registrar ciclos, reloj y memoria junto a los equivalentes simulados. [Log JTAG](board/neorv32_bringup/results/jtag-2026-11-30-int8.log) · [Procedimiento de placa](board/neorv32_bringup/README.md#programar-y-cotejar-la-placa)

## Reproducciones de referencia

- [Wishbone de Sainz](results/sainz_wishbone/README.md). Cada una de las tres variantes del banco original registró cuatro lecturas de 16, 14, 14 y 14 ciclos. El primer valor coincide con el publicado.
- [Arreglo 4×4 adaptado de Kalagi](experiments/kalagi_os4x4/README.md). El banco comprobó 384 acumulados INT32. A `K=4` obtuvo 11 ciclos de cómputo y a `K=8`, 15. La síntesis aislada de `K=4` para la Nexys obtuvo 157 LUT y 16 DSP48E1 al solicitar DSP.
- [Latencia CFU de Sainz](results/sainz_cfu/README.md). Reejecución del banco independiente para multiplicación de enteros de 16 bits. Las cuatro invocaciones dieron 8 ciclos.
- [Análisis de Sabatini](results/sabatini_kv260/README.md). Los scripts originales reprodujeron el mapa de la Kria KV260 a partir de 5.400 mediciones. En las 30 combinaciones ensayadas la mejor FPGA tardó entre 13,06 y 21,66 veces el tiempo de la mejor línea base de cuatro núcleos.

## Propuesta de diseño a partir de las mediciones

La réplica adaptada de Kalagi fija el arreglo OS de 4×4 (`GEMM-4x4`) y el contrato INT8 con acumuladores INT32. Los bancos de Sainz y `AXI-Echo` fijan el costo inicial de la interfaz. El análisis de Sabatini aporta el método para buscar el cruce. La elección de `NEORV32-SoC` permite usar el mismo core para comparar el operador C y el periférico.

La primera variante propia conserva el cómputo y añade residencia de pesos en el destino MMIO. La decisión de despacho debe tomar en cuenta filas ocupadas y cuántas veces se cargan los pesos. La ventaja con ocupación mínima fue de 616 ciclos en la mejor corrida de 16 bloques y requiere cotejo en placa. El diseño enrutado pasó de 4.199 a 8.312 LUT y de 3.170 a 3.986 FF con cuatro bancos. Conservó 7 teselas BRAM, 16 DSP y cerró a 100 MHz. Por ese costo, la primera validación física parte de un banco. La versión residente queda como referencia para una implementación que reduzca el costo de decodificar y seleccionar los bancos. [Barrido y fuente](experiments/vww_axi/README.md#barrido-de-residencia-de-pesos-y-punto-de-cruce) · [Comparación en Vivado](experiments/vww_axi/results/resident-b-nexys/README.md)

La CFU `dot4` permite comparar instrucciones personalizadas, código escalar y el periférico AXI con la misma aritmética. La comparación de formato reutilizó la carga del perfil de 16 bloques y mantuvo la copia por CPU. La lectura de resultados pasó de 16.000 a 3.520 ciclos y la ruta con salida INT8 dedicó 8.896 ciclos a desempaquetar y guardar. [CFU en VWW](experiments/vww_axi/README.md#cfu-con-producto-punto-de-cuatro-pares) · [Ensayo INT8](experiments/vww_axi/README.md#requantización-int8-en-el-periférico)

La franja `VWW-3x3` ya permite escoger el transporte con tamaños del operador. Para cuatro franjas, el empaquetado en DMEM tomó 6.773 ciclos. La CPU ganó en todo el barrido de prefijos de 288 a 528 B. La ventaja del DMA de escritura a 528 B se observó con el bucle de longitud fija. Conviene decidir con la ruta completa y la granularidad de invocación escogida. [Ensayo 3×3](experiments/conv_dataflows/README.md#transporte-serializado-en-la-franja-os-84) · [`AXI-Echo` con DMA](experiments/axi_dma_probe/README.md)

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
