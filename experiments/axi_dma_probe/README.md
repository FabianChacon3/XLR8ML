# Viabilidad del DMA interno de NEORV32 sobre AXI

La prueba verifica si el DMA de NEORV32 puede escribir palabras desde DMEM en el destino AXI y recuperarlas de vuelta a DMEM. Reutiliza el puente XBUS–AXI4 y la memoria del banco `AXI-Echo` en `0xF0000000`. Este resultado mide solamente el transporte de palabras en XSim. [Banco `AXI-Echo`](../axi_echo/README.md) · [RTL `AXI-Echo`](../axi_echo/xlr8ml_axi_echo.vhd)

## Método

- Un núcleo a 100 MHz con 16 KiB de IMEM, 8 KiB de DMEM, cachés y `Xcfu` desactivadas y `IO_DMA_EN=true`. El banco simula transacciones AXI de una palabra por acceso. GCC `-O3` compila en la imagen de Docker fijada y Vivado XSim 2024.2 ejecuta el firmware en Windows. [Configuración del banco](prepare_testbench.py) · [Compilador](results/dma-echo-O3-bd565e210c/compiler.txt)
- Una ida y una vuelta por método y tamaño. Con copia por CPU, cada ventana `mcycle` incluye el bucle de cargas y escrituras. Con DMA, incluye limpiar el estado de finalización previo, programar un descriptor para palabras con incremento, iniciar la transferencia y sondear hasta `DONE`. El DMA se habilita antes del barrido. La escritura termina antes de iniciar la lectura. [Firmware](firmware/main.c)
- Cada caso usa un patrón determinista propio y comprueba cada palabra devuelta. La preparación de datos, la verificación y UART quedan fuera de las ventanas de transferencia. Los ciclos son brutos y la calibración vacía queda registrada en el CSV.

## Resultados

XSim verificó **diez idas y vueltas con cero discrepancias**. El monitor AXI contó **690 escrituras y 690 lecturas**, como exige el total de palabras del barrido.

| Bytes por sentido | CPU escritura | CPU lectura | CPU total | DMA escritura | DMA lectura | DMA total |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 4 | 60 | 73 | 133 | 264 | 312 | 576 |
| 32 | 235 | 255 | 490 | 462 | 450 | 912 |
| 64 | 435 | 463 | 898 | 614 | 646 | 1.260 |
| 256 | 1.635 | 1.711 | 3.346 | 1.734 | 1.718 | 3.452 |
| 1.024 | 6.435 | 6.703 | 13.138 | 6.214 | 6.006 | 12.220 |

La copia por CPU usó menos ciclos totales a 4, 32, 64 y 256 B. El DMA usó menos ciclos a 1.024 B. Esta comparación se limita a `AXI-Echo` simulado, a los tamaños ensayados y al protocolo de sondeo. [Ciclos y sondeos](results/dma-echo-O3-bd565e210c/summary.csv) · [Log XSim](results/dma-echo-O3-bd565e210c/simulation.log) · [Huellas del RTL](results/dma-echo-O3-bd565e210c/rtl.sha256)

## Repetir

Desde PowerShell en `XLR8ML_Impl/experiments/axi_dma_probe`, con Docker Desktop y la imagen fijada disponibles.

```powershell
.\run.ps1
```

Cada corrida verificada crea un directorio en `results/` con el CSV, el log, las huellas y los datos de compilación. [Lanzador](run.ps1) · [Validador](summarize.py)
