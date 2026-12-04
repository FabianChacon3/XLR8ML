# `AXI-Echo` común para NEORV32 y PULPissimo

Este ensayo aporta al sec. 6.3 del Plan TG la línea base de copia por CPU. Usa el mismo destino `AXI-Echo`, el mismo código de copia y tamaños de 4 a 1.024 bytes por sentido. `NEORV32-SoC` completó la prueba en XSim. El banco completo de `PULPissimo-Ref` quedó en 0 ps tras elaborar, por lo que la comparación de latencia entre SoC sigue abierta. [Ficha de comparación](../../docs/00_Proyecto_y_Guias/03_Comparacion_NEORV32_PULPissimo.md)

## Método

- IIC-OSIC-TOOLS en Docker, con la imagen fijada en el lanzador, compiló ambos ELF con GCC 16.1.0, `-O3`, `rv32i_zicsr` y ABI `ilp32`. Las nueve instrucciones de máquina de `copy_words` coinciden. El arranque y las direcciones de enlace se adaptan a cada SoC.
- Vivado XSim 2024.2 ejecuta el firmware mientras el destino VHDL conserva 256 palabras y cuenta escrituras y lecturas de la ventana `AXI-Echo`. La CPU llena dos búferes alineados, mide DMEM → `AXI-Echo` y `AXI-Echo` → DMEM por separado con `mcycle`, compara cada palabra y envía su registro a una ventana auxiliar. El destino registra los resultados y termina la simulación. La preparación, la verificación y la telemetría quedan fuera de las ventanas de copia.
- `NEORV32-SoC` (`6232d44c`) arranca en IMEM de 16 KiB y usa DMEM de 8 KiB. El banco usa 100 MHz, cachés deshabilitadas y el puente XBUS–AXI4. `PULPissimo-Ref` (`v7.0.0`) parte de la variante FPGA con 24 KiB de L2, CV32E40P a 10 MHz, memoria privada para los búferes y ROM simulada para el código. El destino `AXI-Echo` se conecta a la salida AXI del SoC, antes del cruce al clúster. Los ciclos de CPU incluyen las memorias y la interconexión de cada configuración. [Variante PULPissimo de 24 KiB](../../docs/00_Proyecto_y_Guias/Material_de_consulta/PULPissimo_v7.0.0_Nexys/l2_24k/README.md)

## Línea base comprobada en NEORV32

Cada tamaño tiene tres repeticiones y tres patrones. Hubo 15 idas y vueltas exactas, con 1.035 escrituras y 1.035 lecturas de 32 bits en el destino. La mediana de la ventana vacía fue de 3 ciclos. La tabla conserva ciclos brutos, incluida la llamada a la función de copia en cada sentido. El tiempo se deriva del reloj simulado de 100 MHz.

| Bytes por sentido | Escritura, ciclos | Lectura, ciclos | Ida y vuelta, ciclos | Ida y vuelta, µs |
| ---: | ---: | ---: | ---: | ---: |
| 4 | 50 | 49 | 99 | 0,99 |
| 32 | 225 | 217 | 442 | 4,42 |
| 64 | 425 | 409 | 834 | 8,34 |
| 256 | 1.625 | 1.561 | 3.186 | 31,86 |
| 1.024 | 6.425 | 6.169 | 12.594 | 125,94 |

La corrida de DMA existente utiliza su propio banco y sus propias ventanas. Sus resultados constituyen evidencia previa de la ruta autónoma DMEM–AXI–DMEM. La medición directa contra esta tabla requiere repetir la ruta DMA con las mismas fronteras. [`AXI-Echo` con DMA](../axi_dma_probe/README.md)

## Repetir

Ejecuta desde este directorio en PowerShell con Docker Desktop, Python y Vivado 2024.2. El lanzador imprime el directorio temporal y deja allí los ELF, el ensamblado, los CSV y el log. El validador exige las 15 corridas, coincidencia de datos, los contadores de tráfico y las mismas instrucciones de copia.

```powershell
.\run.ps1
```

Para preparar también el banco completo de PULPissimo, usa el directorio de variante que genera el instructivo de 24 KiB, con los dos IP de reloj generados y el checkout de referencia disponible. La opción agrega los guiones de XSim al directorio de ejecución.

```powershell
.\run.ps1 -PulpVariant $pulpVariant
```

Agrega el directorio bin de Vivado al PATH de la sesión. En el subdirectorio `project/pulp_common.sim/sim_1/behav/xsim` ejecuta `compile.bat`, `elaborate.bat` y `simulate.bat` en ese orden. XSim se ha quedado en 0 ps en este banco. Para un diagnóstico, ejecuta la simulación desde una consola que permita interrumpirla si se queda en la inicialización. Cuando el banco termine, valida ambas plataformas con `python .\summarize.py $run --include-pulp`, donde `$run` es el directorio temporal que imprimió el lanzador.

## Evidencia

- [Resumen de las medianas](results/neorv32-cpu-xsim/summary.csv) · [15 registros](results/neorv32-cpu-xsim/raw.csv) · [Log de Vivado XSim](results/neorv32-cpu-xsim/simulation.log)
- [Compilador](results/neorv32-cpu-xsim/compiler.txt) · [Ensamblado NEORV32](results/neorv32-cpu-xsim/neorv32.asm) · [Ensamblado PULPissimo](results/neorv32-cpu-xsim/pulpissimo.asm) · [Huellas de entradas y evidencia](results/inputs.sha256)
- [Diagnóstico de PULPissimo](results/pulpissimo-xsim/README.md)
