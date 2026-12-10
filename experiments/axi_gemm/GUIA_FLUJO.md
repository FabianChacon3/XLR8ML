# Guía para reproducir y leer la prueba GEMM 4×4 en NEORV32

El ensayo compara dos maneras de multiplicar las mismas matrices de 4×4. En la primera, NEORV32 ejecuta los bucles en C. En la segunda, el procesador escribe los operandos en los registros de un periférico y recupera el producto. El periférico contiene el arreglo sistólico *output-stationary* de 16 celdas. Cada celda conserva la suma que le corresponde. Los operandos son INT8 con signo y las salidas son INT32. La CFU está desactivada en el banco integrado. [Resultados y mapa de registros](README.md)

```text
Windows / PowerShell
  ├─ Docker IIC-OSIC-TOOLS → GCC RISC-V → main.elf + imagen VHDL de IMEM
  └─ Vivado XSim → NEORV32 ejecuta esa imagen
        A y B en DMEM ─┬─ bucles C ──────────────────────→ C en DMEM
                        └─ XBUS → AXI4 → registros → arreglo 4×4 → C en DMEM
```

## 1. Arrancar la misma prueba

Se necesita la carpeta `XLR8ML_Impl` con `vendor/neorv32-6232d44c.tar.gz` y el RTL de `experiments/kalagi_os4x4`, PowerShell con `tar.exe`, Python 3.10 o posterior, Docker Desktop con la imagen local de IIC-OSIC-TOOLS y Vivado 2024.2. La corrida registrada usó Python 3.12 y GCC RISC-V 16.1.0. Mantén todo el árbol del proyecto, porque el lanzador toma el RTL y el archivo de NEORV32 desde los directorios vecinos.

```powershell
Set-Location -LiteralPath 'C:\Users\Fabia\Desktop\XLR8ML_Impl\experiments\axi_gemm'
python --version
docker version --format '{{.Server.Version}}'
.\run.ps1 -Optimization O3
.\run.ps1 -Optimization O2
```

`-O3` es la referencia más rápida de las dos que probamos. Repetir con `-O2` permite ver cuánto cambia la comparación al optimizar el software. Cada ejecución crea una carpeta nueva debajo de `results/`. El script usa la imagen local fijada en `run.ps1`. Si Vivado está instalado en otra ruta, se puede pasar `-Vivado 'ruta\vivado.bat'`. Si la imagen tiene otro ID, `docker image ls --no-trunc` permite identificarla y `-Image` seleccionarla. Registra el ID, las opciones y la versión de GCC antes de comparar ciclos entre entornos. [Parámetros del lanzador](run.ps1) · [Configuración de la corrida -O3](results/gemm-k4-O3-4ef804b434/compiler.txt)

Verifiqué el comando `-O3` en una copia temporal con la misma estructura. Regeneró el mismo `summary.csv`, incluidos los 823 y 491 ciclos y las 144 salidas exactas.

## 2. Seguir el flujo archivo por archivo

| Paso | Qué ocurre | Archivo |
| --- | --- | --- |
| Compilar el firmware | PowerShell abre un contenedor temporal, monta las fuentes como solo lectura y comparte un directorio de salida. GNU Make compila con `rv32im_zicsr_zifencei`, ABI `ilp32` y la optimización elegida. Genera el ELF, el desensamblado y `neorv32_imem_image.vhd`. | [Compilación en Docker](build_firmware.sh) · [Makefile](firmware/Makefile) |
| Preparar el banco | PowerShell extrae la revisión archivada de NEORV32 en un directorio temporal e instala la imagen en la IMEM. Python conecta XBUS al bloque VHDL del periférico y fija un core, IMEM de 16 KiB, DMEM de 8 KiB, cachés apagadas y `RISCV_ISA_Xcfu=false`. | [Preparación del banco](prepare_testbench.py) |
| Conectar el cálculo | La CPU accede a la base `0xF0000000` con cargas y escrituras normales. El puente `xbus2axi4_bridge` convierte esos accesos en transacciones AXI4 de una palabra. El periférico retiene A y B en registros, activa el arreglo y mantiene `DONE` para que el firmware lo pueda leer. | [Puente y periférico](xlr8ml_axi_gemm.vhd) · [Arreglo 4×4](../kalagi_os4x4/systolic4x4_os.sv) |
| Ejecutar en Windows | Vivado XSim compila VHDL y SystemVerilog y arranca `neorv32_tb` con reloj simulado de 100 MHz. La UART en modo simulación escribe el resultado en el log. GPIO 31 indica al banco que publique su conteo AXI y cierre la simulación. | [Simulación XSim](run_xsim.tcl) · [Programa de prueba](firmware/main.c) |
| Validar y guardar | Python verifica los 9 casos, los ciclos, el conteo de transacciones AXI y el marcador de fin. Guarda métricas por caso, resumen, log, ELF, desensamblado, configuración de GCC y huellas del RTL. | [Validador](summarize.py) |

La conexión entre Windows y Docker consiste en el directorio compartido de salida. Docker entrega los binarios y la imagen de IMEM. Vivado en Windows ejecuta esa imagen dentro del CPU simulado. Este flujo utiliza un proyecto de simulación temporal y se puede ejecutar sin la Nexys.

## 3. Leer una corrida

Los operandos ya están preparados en DMEM al empezar cada medición. El firmware lee `mcycle` antes y después de cada ruta y calcula la diferencia. La ventana **C** cubre los bucles y el almacenamiento de las 16 salidas. La ventana **AXI total** cubre el empaquetado, las escrituras, `START`, la consulta de `DONE`, la lectura y el guardado de las 16 salidas en DMEM. El periférico cuenta por separado los ciclos internos entre aceptar `core_start` y publicar `core_done`. La comparación de datos, la lectura de `CORE_CYCLES` y el reporte por UART quedan fuera de la ventana de CPU. [Ventanas de medición](firmware/main.c) · [Contador del arreglo](xlr8ml_axi_gemm.vhd)

Una línea del log con `-O3` es `RESULT,0,823,491,11,35,1,0`. Después de `RESULT` vienen el caso, los ciclos C, los ciclos AXI totales, los ciclos del arreglo, los ciclos de una medición vacía, el número de consultas de estado y las discrepancias. Los resultados son brutos. Se registran los 35 ciclos de la ventana vacía sin restarlos de 823 ni de 491. Una sola consulta a `STATUS` bastó en los nueve casos de ambas compilaciones. [CSV por caso -O3](results/gemm-k4-O3-4ef804b434/raw.csv) · [Log -O3](results/gemm-k4-O3-4ef804b434/simulation.log)

| Compilación | C | AXI total | Arreglo | Ventana vacía | Razón C / AXI |
| --- | ---: | ---: | ---: | ---: | ---: |
| `-O2` | 2.159 | 675 | 11 | 32 | 3,20× |
| `-O3` | 823 | 491 | 11 | 35 | 1,68× |

Cada tesela escribe 32 bytes útiles de A y B en ocho transacciones y escribe `START` una vez. Lee 64 bytes útiles de C en 16 transacciones, consulta `STATUS` y después lee `CORE_CYCLES` fuera del tiempo medido. En los nueve casos se comprobaron 144 salidas y el banco contó **81 escrituras y 162 lecturas**. El conteo incluye control e instrumentación. [Resumen -O2](results/gemm-k4-O2-ff1055726d/summary.csv) · [Resumen -O3](results/gemm-k4-O3-4ef804b434/summary.csv)

Para seguir el dato desde el programa, abre `main.asm` y busca `gemm_sw` y `gemm_axi`. Para depurar RTL, sigue `core_start`, `core_done` y `done_sticky` en el periférico. Para verificar un acceso AXI, sigue `awvalid/awready` y `wvalid/wready` al escribir, o `arvalid/arready` y `rvalid/rready` al leer. Si el lanzador falla, imprime el directorio temporal que conserva los diagnósticos. Si falta `END_AXI_GEMM`, revisa el log por un error de arranque o espera. Si `mismatches` es mayor que cero, empieza por el signo de los operandos, el orden de los bytes y el orden por filas de las salidas.

## 4. Qué coincide con los artículos

**Kalagi et al.** En el arreglo 4×4 coinciden los **11 ciclos de cómputo**. A 100 MHz corresponden a 110 ns. Adaptamos el camino *output-stationary* y usamos acumulación INT32. El artículo describe acumuladores de 64 bits en el arreglo. Para su tesela sin solapamiento, el artículo reporta **320 ns, equivalentes a 32 ciclos**. Los desglosa en 16 ciclos de carga DMA según su modelo, 11 de cómputo y 5 de control AXI4-Lite, incluido el disparo de escritura del resultado. La comprobación física que el artículo detalla verifica los 16 valores del producto en la Basys 3. Nuestra ventana de 491 ciclos cubre instrucciones de CPU y accesos MMIO desde A y B en DMEM hasta C en DMEM, en otra arquitectura, sin DMA. La comparación directa entre ambos diseños es el **intervalo interno del arreglo**. [Kalagi, ``5.2, 5.4, 6.1–6.2 y 7.6](https://link.springer.com/article/10.1007/s44163-026-02003-7)

**Sainz-Estébanez et al.** Usan `mcycle` para medir operaciones de envío y recepción de su acelerador de prueba. En el banco con el SoC completo reportan **16 ciclos para XBUS/Wishbone** y **8–13 para CFU**, según la variante. El logger VUnit descuenta un ciclo por lectura del contador. Con su banco Wishbone y su firmware obtuvimos **16, 14, 14 y 14 ciclos**. El artículo atribuye la diferencia inicial a preparar la dirección. Esas latencias corresponden a los accesos seleccionados por ese microbenchmark. Para XLR8ML, el precedente es controlar el volumen y los límites de cada medición. Nuestro banco `AXI-Echo` separa escritura y lectura por tamaño, y `GEMM-4x4` mide el costo total de usar el acelerador. [Sainz, sec. IV y tabla II](../../../TG_Lectures/01_Anclas_de_Replicacion_FPGA_RISCV/Sainz_Estebanez_et_al_2024_Coprocesadores_NEORV32.pdf#page=5) · [Réplica Wishbone](../../results/sainz_wishbone/README.md) · [Barrido `AXI-Echo`](../axi_echo/README.md)

**Alcance para la tesis.** En las dos compilaciones probadas, delegar esta tesela redujo el total de ciclos y produjo exactamente los mismos resultados. Con `-O3`, fueron **332 ciclos menos**, una reducción del **40,3 %**. Es una línea base funcional y temporal para el RTL y los vectores ensayados. Los `491 − 11 = 480` ciclos de diferencia entre las ventanas reúnen varios costos, incluidos firmware, transporte, control y medición. Para atribuir ciclos al transporte de GEMM harían falta marcas independientes para carga, inicio, cómputo y recuperación, con el mismo alcance en cada variante. La mejora de una capa completa y la latencia en la Nexys requieren sus propias mediciones.

## 5. Qué CFU se usó

**La CFU está desactivada en GEMM.** `Xcfu` es la extensión de NEORV32 para definir instrucciones personalizadas. Una CFU se invoca mediante una instrucción y recibe operandos de los registros del procesador. El arreglo de este ensayo se invoca mediante escrituras y lecturas a registros mapeados en memoria a través de XBUS y AXI. UART cumple el papel de reporte. La configuración del IP de `D:/TG_test` también declara `RISCV_ISA_Xcfu=false`. [Configuración de GEMM](prepare_testbench.py) · [Documentación de la CFU de NEORV32](https://stnolting.github.io/neorv32/#_custom_functions_unit_cfu)

**La CFU que se ejecutó por separado fue la variante `multp` del banco de Sainz.** Usa una instrucción personalizada R3 para multiplicar dos enteros con signo de 16 bits empaquetados en `rs1` y entregar un resultado de 32 bits en `rd`. En el banco GHDL/VUnit, las cuatro invocaciones medidas dieron **8, 8, 8 y 8 ciclos**. Esta corrida verifica el microbenchmark original de la instrucción CFU. El diseño de GEMM sigue la ruta por bus. [Réplica CFU de Sainz](../../results/sainz_cfu/README.md)
