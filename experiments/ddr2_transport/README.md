# Transporte DDR2 ↔ BRAM con NEORV32 y MIG

Este banco mide el primer nivel de la jerarquía externa en el Artix-7 de la Nexys A7-100T (`xc7a100tcsg324-1`). Usa el controlador DDR2 MIG 7 Series 4.2 y su modelo DRAM generado por Vivado. `NEORV32` arranca desde IMEM y ejecuta el mismo firmware para las cuatro rutas. El banco queda en `experiments/`, junto a `AXI-Echo` y su prueba de DMA. [AXI-Echo](../axi_echo/README.md) · [Prueba de DMA](../axi_dma_probe/README.md) · [Manual de Nexys A7, sec. 3.1](https://digilent.com/reference/_media/reference/programmable-logic/nexys-a7/nexys-a7_rm.pdf#page=11) · [AMD UG586, simulación del ejemplo AXI4](https://docs.amd.com/r/en-US/ug586_7Series_MIS/Simulating-the-Example-Design-for-Designs-with-the-AXI4-Interface)

## Método

| Ruta | Ida | Regreso |
|---|---|---|
| **BRAM por CPU** | Búfer de origen en DMEM → bloque intermedio en DMEM con `load/store` | DMEM → búfer de destino en DMEM |
| **BRAM por DMA** | El DMA interno de NEORV32 mueve el mismo bloque entre búferes locales | El DMA devuelve el bloque a DMEM |
| **DDR2 por CPU** | DMEM → DDR2 mediante XBUS, puente AXI4 y MIG | DDR2 → DMEM por el mismo trayecto |
| **DDR2 por DMA** | El DMA interno de NEORV32 emite las transferencias a DDR2 por el mismo puente | El DMA devuelve el bloque a DMEM |

- Barrido de **4, 64 y 256 B por sentido** con dos repeticiones y 24 idas y vueltas. `-FullSweep` añade **1.024, 4.096 y 8.192 B** y lleva el total a 48 casos. La segunda repetición invierte el orden CPU/DMA. El patrón pseudoaleatorio cambia entre corridas para detectar lecturas de datos previos y se comprueba cada palabra devuelta.
- El host usa el reloj `ui_clk` del MIG, incluso en el control BRAM. El firmware espera `init_calib_complete` antes del barrido. XSim mide el período de `ui_clk` para convertir ciclos a tiempo y tasas. Los tres búferes usan el tamaño máximo del barrido y caben en los 64 KiB de DMEM. La ventana usada para DDR2 empieza en `0xC0000000`.
- El banco simula un reloj de sistema de 100 MHz y otro de referencia de 200 MHz. El envoltorio de ejemplo de MIG usa calibración `FAST`, por lo que el modelo puede avisar del intervalo de arranque reducido antes de activar `CKE`. La medición comienza con la calibración simulada ya terminada. [AMD UG586, envoltorios de simulación](https://docs.amd.com/r/en-US/ug586_7Series_MIS/component-name/user_design)
- Las ventanas de `mcycle` son brutas. En DMA incluyen configuración, arranque y sondeo. En CPU incluyen la llamada al bucle de copia. La preparación, la comprobación y el reporte ocurren fuera. El firmware entrega los contadores por GPIO al banco de simulación, que los formatea en el registro. UART queda para diagnósticos. El informe conserva los ciclos de espera activa, las consultas de estado y una ventana vacía de referencia. El regreso empieza inmediatamente después de la ida, en condiciones de acceso consecutivo.
- El monitor cuenta direcciones, beats y respuestas y exige una transacción AXI por palabra de 32 bits. La escritura se mide hasta la finalización de la copia según el puente y, para DMA, hasta `DONE`. La lectura posterior comprueba la visibilidad de cada palabra. `DDR2 por DMA` mide el **DMA interno** por ese puente. El AXI4 de MIG permite un futuro contraste con un maestro de ráfagas.

## Resultados en XSim

El banco hermano usa el mismo preset DDR2 y compara ambos tamaños de transacción dentro del mismo motor. Sus ciclos cubren la actividad del motor, mientras este banco mide la copia desde el firmware. [DMA AXI4 por ráfagas](../ddr2_burst_dma/README.md)

Vivado XSim 2024.2 y GCC 13.3 de Vitis `-O3`. La calibración simulada completó a **100,529 µs** y `ui_clk` registró **12.307 ps** por ciclo. Pasaron las **24 idas y vueltas**, con **324 palabras por sentido** verificadas en AXI y cero diferencias. La tabla muestra las medianas de dos repeticiones en ciclos de ida + vuelta.

| B por sentido | BRAM CPU | BRAM DMA | DDR2 CPU | DDR2 DMA |
|---:|---:|---:|---:|---:|
| 4 | 108 | 593 | 144 | 630 |
| 64 | 738 | 1.069 | 1.309,5 | 1.722 |
| 256 | 2.754 | 2.509 | 5.067,5 | 5.257 |

A 256 B, el DMA redujo **8,9 %** los ciclos en BRAM. En DDR2 añadió **3,7 %** frente a la CPU. A ese tamaño, la copia por CPU hacia DDR2 tomó **1.898 ciclos** y el regreso a BRAM **3.169,5**. La lectura explica la mayor parte de la penalización frente al control BRAM. Los intervalos de DMA incluyen espera activa. [Repeticiones](results/xsim-ddr2-daecd89d49/raw.csv) · [Medianas por sentido y MB/s](results/xsim-ddr2-daecd89d49/summary.csv)

La ejecución archivada llegó a `PASS` y `$finish` antes de que el ejemplo de MIG ejecutara su Tcl de ondas para `/sim_tb_top`. El error de visualización se conserva en el registro posterior. El lanzador retira ese Tcl al instalar `ddr2_probe_tb`. Una corrida corta de 1 µs comprobó el arranque y cierre de XSim con ese ajuste. [Registro funcional](results/xsim-ddr2-daecd89d49/simulation.log) · [Registro posterior](results/xsim-ddr2-daecd89d49/post-run.log) · [Comprobación del ajuste](results/xsim-ddr2-daecd89d49/verify-wave-fix.log)

### Comparación con los bancos anteriores

- **Frente a BRAM en el mismo banco:** a 256 B, la CPU pasó de 2.754 ciclos de ida y vuelta en DMEM a 5.067,5 con DDR2. De los 2.313,5 ciclos adicionales, 1.798,5 corresponden al regreso de DDR2 a BRAM, alrededor del 78 %. El cruce a favor del DMA observado en BRAM a 256 B todavía no apareció en DDR2 en los tamaños probados. [Mediciones por sentido](results/xsim-ddr2-daecd89d49/summary.csv)
- **Frente a `AXI-Echo`:** a 256 B también ganó la CPU, con 3.346 ciclos frente a 3.452 del DMA. El DMA ganó en la muestra de 1.024 B de `AXI-Echo`. El destino, el reloj y la compilación de ese banco son distintos. Para atribuir el costo de DDR2, usar el control BRAM dentro del nuevo banco. El resultado a 1.024 B de `AXI-Echo` da un tamaño de interés para el barrido extendido. [Banco previo de DMA](../axi_dma_probe/README.md#resultados)
- **Frente al scratchpad de AFib:** el scratchpad redujo 21,65 % los ciclos de la inferencia simulada de `CNN1` al dar a `Conv1D` acceso directo a DMEM. El banco DDR2 mide el costo de mover bloques desde una memoria externa. Juntos motivan conservar las teselas activas en BRAM y medir el costo de traerlas de DDR2 cuando los tensores requieren más capacidad. [Ensayo del scratchpad](../afib_scratchpad/README.md)

## Repetir

Desde PowerShell en la raíz del repositorio, con Vivado 2024.2 y Python en `PATH`. El lanzador usa por defecto la imagen Docker fijada, igual que los otros bancos de AXI. Con Vitis 2024.2 y Git para Windows se puede usar el compilador local.

```powershell
.\experiments\ddr2_transport\run.ps1
.\experiments\ddr2_transport\run.ps1 -VitisRoot 'C:/Xilinx/Vitis/2024.2'
```

El lanzador obtiene `mig.prj` de **Digilent Nexys A7-100T D.0, board files 1.3**, en una revisión fijada y con SHA-256 comprobado. Para repetir sin descarga, pasar esa copia original con `-MigPreset`. El script cambia el nombre de instancia y el ancho AXI de 128 a 32 bits para el puente NEORV32. La organización física DDR2 permanece de 16 bits. Vivado genera el IP y el proyecto de ejemplo que suministra el modelo DDR2. [Preset fijado de Digilent](https://github.com/Digilent/vivado-boards/blob/d8d43ed9f3f7e367ee3de82782ed601d88305677/new/board_files/nexys-a7-100t/D.0/1.3/mig.prj)

El barrido corto tardó cerca de 29 minutos de simulación en el equipo de prueba. La opción `-FullSweep` compiló correctamente y amplía el banco a 8 KiB. Las mediciones archivadas cubren hasta 256 B. El proyecto de ejemplo usa calibración rápida `FAST` y el modelo emite un aviso al activar CKE antes del tiempo de espera físico. La prueba exige que la calibración simulada se complete y que las transferencias posteriores pasen la comprobación. [AMD UG586, parámetros de simulación](https://docs.amd.com/r/en-US/ug586_7Series_MIS/Customizing-the-Core)

El lanzador imprime el directorio temporal con el proyecto Vivado y los diagnósticos. Si pasan la calibración simulada, la paridad y los conteos AXI, guarda en `results/xsim-ddr2-*/` el registro, `raw.csv` con cada repetición, `summary.csv` con medianas, `compiler.txt` y `inputs.sha256`. Estos resultados caracterizan el modelo de memoria en XSim. La calibración y el ancho de banda de la Nexys física requieren una corrida en placa.
