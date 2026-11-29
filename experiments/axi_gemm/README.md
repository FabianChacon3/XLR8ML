# GEMM 4×4 en C y a través de AXI

Esta comparación conecta NEORV32 al arreglo sistólico 4×4 existente a través del puente XBUS–AXI4. El banco mixto de Vivado XSim ejecuta el firmware RV32IM y el RTL VHDL/SystemVerilog a **100 MHz simulados**. Usa IMEM de 16 KiB, DMEM de 8 KiB, cachés desactivadas y `Xcfu` desactivada. El núcleo y el puente proceden de la revisión `6232d44c` archivada en `vendor/`. [Soporte mixto de Vivado XSim](https://docs.amd.com/r/2024.2-English/ug900-vivado-logic-simulation/Restrictions-on-Mixed-Language-in-Simulation)

La [guía del flujo](GUIA_FLUJO.md) recorre la compilación, la simulación, la lectura de ciclos, el contraste con los artículos y el papel de la CFU.

## Qué se compara

Los dos caminos reciben las mismas matrices 4×4 con elementos INT8 y guardan 16 acumulados INT32 en la RAM del procesador. La referencia C usa bucles de multiplicación-acumulación. El firmware AXI empaqueta A y B, las escribe en registros, inicia el arreglo, consulta `DONE` y recupera C. El banco prueba **9 pares de matrices** que incluyen extremos con signo, la identidad, un caso cero después de uno distinto de cero y seis casos pseudoaleatorios deterministas.

- Se mide `mcycle` alrededor de cada operación completa con los operandos ya generados en RAM. En AXI cuenta el empaquetado, la transferencia, el inicio, la espera y la recuperación del resultado. En C cuenta el cálculo y el almacenamiento de la salida.
- El contador del periférico mide el intervalo interno del arreglo desde el flanco que acepta `start` hasta que publica `done`. El firmware lee ese contador después de cerrar la ventana total. UART y la comparación de salidas ocurren fuera de ambas ventanas.
- Los ciclos indicados son brutos y se registra una lectura vacía por caso. Para cada nivel de optimización, el mismo ejecutable y las mismas opciones de GCC se usan en ambos caminos.

## Resultados

| GCC | C puro | AXI total | Arreglo interno | Ciclos en vacío | Razón C / AXI |
| --- | ---: | ---: | ---: | ---: | ---: |
| `-O2` | 2.159 | 675 | 11 | 32 | 3,20× |
| `-O3` | 823 | 491 | 11 | 35 | 1,68× |

Se verificaron **144 resultados INT32 por compilación** y hubo **cero discrepancias**. En cada corrida XSim contó 81 escrituras y 162 lecturas AXI válidas. El tiempo total fue menor por AXI en las dos comparaciones. La mejora depende de la línea base de software. El resultado más conservador de este ensayo es **1,68× con GCC `-O3`**, para una tesela concreta y en simulación RTL.

- [Resumen `-O2`](results/gemm-k4-O2-ff1055726d/summary.csv) · [Casos](results/gemm-k4-O2-ff1055726d/raw.csv) · [Log XSim](results/gemm-k4-O2-ff1055726d/simulation.log)
- [Resumen `-O3`](results/gemm-k4-O3-4ef804b434/summary.csv) · [Casos](results/gemm-k4-O3-4ef804b434/raw.csv) · [Log XSim](results/gemm-k4-O3-4ef804b434/simulation.log)

Cada corrida también conserva el ELF, el desensamblado, la configuración del compilador y los hashes del RTL. Se repitió el caso `-O3` tras añadir la opción de bancos residentes a K=8. Conservó las 144 salidas exactas y las mismas medianas de 823, 491 y 11 ciclos. [Regresión K=4](results/gemm-k4-O3-215b423c86/summary.csv) · [Extensión a la capa VWW](../vww_axi/README.md) · [Integración para placa](../../board/neorv32_bringup/README.md)

## Mapa del periférico

Base `0xF0000000`, palabras de 32 bits. A y B se empaquetan en orden de fila, con el primer elemento de cada grupo en el byte menos significativo.

| Offset | Registro | Uso |
| --- | --- | --- |
| `0x00` | START | Escribir el bit 0 a uno para iniciar y limpiar el `DONE` anterior. |
| `0x04` | STATUS | Bit 0 indica `DONE` retenido y bit 1 indica ocupado. |
| `0x08` | CORE_CYCLES | Intervalo interno del arreglo. |
| `0x10–0x1c` | A | Cuatro palabras con 16 operandos INT8. |
| `0x20–0x2c` | B | Cuatro palabras con 16 operandos INT8. |
| `0x40–0x7c` | C | Dieciséis palabras INT32 en orden de fila. |

## Repetir la prueba

Desde PowerShell en `XLR8ML_Impl/experiments/axi_gemm`, con Docker Desktop activo, Python y Vivado 2024.2 instalados.

```powershell
.\run.ps1 -Optimization O2
.\run.ps1 -Optimization O3
```

El script compila el firmware en la imagen local de IIC-OSIC-TOOLS, monta un banco temporal y ejecuta XSim. Cada corrida validada crea su propio directorio de resultados. Si el banco falla, el script muestra la ruta temporal que conserva los diagnósticos. El log debe incluir `END_AXI_GEMM`, las 9 filas con cero discrepancias y el conteo AXI esperado.
