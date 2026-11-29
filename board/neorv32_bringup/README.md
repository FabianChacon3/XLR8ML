# Arranque de NEORV32 en la Nexys A7-100T

Vivado 2024.2 abrió en solo lectura el proyecto `D:/TG_test/rtl/system_integration/neorv32_vivado_ip_work/neorv32_TG/neorv32_TG.xpr`. El proyecto usa `xc7a100tcsg324-1`, el wrapper `neorv32_wrapper`, un reloj de 100 MHz, reset activo bajo y UART0. El checkpoint enrutado reporta WNS de **+0,975 ns** a ese reloj. La instancia habilita `Zicntr` para el contador de ciclos y usa 16 KiB de IMEM y 8 KiB de DMEM. [Utilización del NEORV32 base](results/neorv32-base-tg-test/neorv32_wrapper_utilization_placed.rpt) · [Temporización base](results/neorv32-base-tg-test/neorv32_wrapper_timing_summary_routed.rpt) · [Huellas](results/neorv32-base-tg-test/reports.sha256)

## Bitstream de diagnóstico

Se generó [neorv32_profiler_base.bit](neorv32_profiler_base.bit) con Vivado 2024.2 desde el checkpoint `neorv32_TG.runs/impl_1/neorv32_wrapper_routed.dcp` del proyecto. Bitgen terminó con cero errores de DRC. Esta versión arranca desde la imagen IMEM del diseño existente (`BOOT_MODE_SELECT=2`). Su firmware contiene el banner `NEORV32 Bare-Metal TinyML Profiler`. La identificación por JTAG y la comprobación del banner en UART quedan pendientes en la placa. [Registro de Vivado](build-baseline.log) · [Huellas de los artefactos](baseline.sha256)

En la sesión de inspección, el servidor de hardware de Vivado arrancó y reportó **cero destinos JTAG**. Para la prueba física, conectar la Nexys encendida al puerto USB-JTAG con un cable de datos. Cargar el bitstream por JTAG y abrir su puerto serie a **19200 baudios, 8N1**. Pulsar el reset de CPU si hace falta volver a emitir el banner. El valor MAC y los ciclos de la prueba previa corresponden a GHDL. Se registrará por separado lo que devuelva la placa. [Inspección del proyecto y JTAG](inspect.log)

El proyecto se abrió en modo lectura, que marcó sus dos IP como bloqueados en esa sesión. El [reporte de IP](ip-status.rpt) indica `Project read-only` para NEORV32 y la constante. La integración usa una copia del proyecto junto con el directorio hermano `packaged_ip`.

La inspección y el bitstream inicial se pueden repetir con [inspect.tcl](inspect.tcl) y [build-baseline.tcl](build-baseline.tcl).

## Prototipo integrado a 100 MHz

El lanzador copia el XPR de `D:/TG_test` y su directorio `packaged_ip` a una carpeta temporal. Instala en la copia una imagen IMEM de 16 KiB compilada en Docker y crea un proyecto Vivado separado que instancia el RTL del wrapper AXI4 del IP empaquetado. El [top](xlr8ml_nexys_top.vhd) reutiliza los pines de reloj, reset y UART de la Nexys. Usa 8 KiB de DMEM, `XBUS_EN=true`, Zicntr y las cachés desactivadas. El selector AXI admite un acceso de una palabra pendiente por dirección de transferencia. [Restricciones](nexys.xdc)

| Rango sin caché | Función |
| --- | --- |
| `0xf0000000–0xf00000ff` | Registro de control, A, B y acumulados para VWW y GEMM. En la compilación GEMM K=4, el rango implementado termina en `0xf000007f`. |
| `0xf0001000–0xf00013ff` | Memoria de eco de 1.024 bytes con habilitación de escritura por byte. El firmware de eco cambia la dirección base en su copia temporal. |

Los dos agentes AXI derivan del [eco de referencia](../../experiments/axi_echo/README.md) y del [GEMM de referencia](../../experiments/axi_gemm/README.md). El SoC conserva un solo puente XBUS–AXI4. La ruta GEMM/VWW de placa usa el mapa base de esta réplica con el arreglo OS de 4×4. El eco se sintetizó como RAM distribuida. El reporte usa tiles físicos de BRAM de 36 Kib, con cada RAMB18 contado como medio tile.

| Implementación enrutada | LUT | FF | Tiles BRAM | DSP | WNS / WHS (ns) | Evidencia |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| VWW, 16 bloques, K=8, mapeo automático | 5.767 | 3.867 | 7 | 0 | −0,450 / +0,014 | [Timing](results/vww16-auto-f939e261f5/timing-routed.rpt) · [Recursos](results/vww16-auto-f939e261f5/utilization-routed.rpt) |
| VWW, 16 bloques, K=8, DSP | 4.199 | 3.170 | 7 | 16 | +0,909 / +0,020 | [Timing](results/vww16-dsp-e99e6f8a42/timing-routed.rpt) · [Recursos](results/vww16-dsp-e99e6f8a42/utilization-routed.rpt) · [Bitstream](results/vww16-dsp-e99e6f8a42/xlr8ml-integrated.bit) |
| GEMM, K=4, DSP | 2.768 | 2.638 | 7 | 16 | +1,156 / +0,019 | [Timing](results/gemm-dsp-d7c2037a7e/timing-routed.rpt) · [Recursos](results/gemm-dsp-d7c2037a7e/utilization-routed.rpt) · [Bitstream](results/gemm-dsp-d7c2037a7e/xlr8ml-integrated.bit) |
| Eco, K=8, DSP | 4.197 | 3.170 | 5 | 16 | +0,835 / +0,012 | [Timing](results/echo-dsp-e0295f56e1/timing-routed.rpt) · [Recursos](results/echo-dsp-e0295f56e1/utilization-routed.rpt) · [Bitstream](results/echo-dsp-e0295f56e1/xlr8ml-integrated.bit) |

El mapeo automático incumplió setup en 23 destinos. El peor camino va de `issue_phase` al acumulador del arreglo. Se reutilizó el atributo DSP probado en la [síntesis aislada de la tesela](../../experiments/kalagi_os4x4/README.md). Vivado generó los bitstreams de eco, GEMM y VWW con cero errores DRC. Las dos corridas VWW usaron revisiones distintas de la fuente del firmware durante el desarrollo. Las huellas de cada binario y de su imagen IMEM acompañan sus reportes.

## Verificación funcional del top

Con el mismo top de la implementación y UART rápido de simulación, Vivado XSim verificó los vectores de referencia. Los totales de ciclos de este banco se registran con la configuración de CPU del IP empaquetado. El banco original de operadores habilita multiplicación y desplazamiento rápidos y usa otra configuración de CPU.

| Vector | Resultado |
| --- | --- |
| Eco de 4 a 1.024 bytes, siete repeticiones por tamaño | 42 casos exactos, 2.443 palabras en cada sentido. [Log XSim](results/xsim-echo-b4ef44e4dc/simulation.log) |
| GEMM, K=4 | 144 acumulados INT32 exactos y 11 ciclos de arreglo por caso. [Log XSim](results/xsim-gemm-97d73c1840/simulation.log) |
| VWW, K=8, primer bloque | 64 salidas INT8 exactas y huella `fff65272`. [Log XSim](results/xsim-vww1-952f0f6900/simulation.log) |
| VWW, K=8, 16 bloques | 1.024 salidas INT8 exactas y huella `1060897a`. C registró 708.203 ciclos y AXI 376.015. [Log XSim](results/xsim-vww16-d581e76559/simulation.log) |

## Estimación posimplementación de potencia

La estimación usa el netlist funcional del checkpoint VWW con DSP y la misma IMEM de 16 bloques con UART físico. El SAIF registra **229,790 µs** del primer bloque, entre la primera dirección AXI de carga de A y la última respuesta de lectura de acumulados. El banco comprobó 44 respuestas de escritura y 68 de lectura. La ventana incluye la requantización intercalada con las lecturas. Termina antes de la requantización posterior a la última lectura y excluye el arranque, el kernel de referencia y UART. [Ventana XSim](results/power-vww-f7c64b5e57/xsim-window.log) · [Guía SAIF de Vivado](https://docs.amd.com/r/2024.2-English/ug900-vivado-logic-simulation/Generating-SAIF-Dumping)

Vivado anotó **5.969 de 9.292 redes (64 %)**. A 25 °C de ambiente, reportó **105 mW** en el FPGA, con 21 mW dinámicos y 84 mW estáticos. Multiplicados por la ventana dan **24,1 µJ** totales y 4,8 µJ dinámicos estimados. El modelo de potencia completa la actividad de las redes sin anotación. La simulación funcional prescinde de retardos SDF. Estas cifras caracterizan esa ventana de XSim en el FPGA. [Potencia](results/power-vww-f7c64b5e57/power-vww.rpt) · [Anotación](results/power-vww-f7c64b5e57/annotation.log) · [Huellas del checkpoint y SAIF](results/power-vww-f7c64b5e57/power-inputs.sha256)

## Repetición y orden de prueba en la Nexys

Desde PowerShell en esta carpeta, con Docker Desktop, Python 3.10 o posterior y Vivado 2024.2. El lanzador deja la copia y la evidencia en la carpeta temporal que imprime. `-Simulate` selecciona UART rápido y comprueba la salida de XSim. El flujo de bitstream compila con UART físico.

### Inspeccionar conexiones en Vivado GUI sin guardar proyectos `.xpr`

No hace falta conservar proyectos `.xpr`: teniendo las fuentes y [build-integrated.tcl](build-integrated.tcl), Vivado puede regenerar cualquier corrida y sus reportes desde cero. El diseño integrado no usa *Block Design* (`.bd`), sino RTL puro conectado en [xlr8ml_nexys_top.vhd](xlr8ml_nexys_top.vhd).

Para ver en Vivado GUI qué módulos y buses quedaron conectados (en memoria, sin crear ni guardar un `.xpr` en disco), ejecuta desde PowerShell en esta carpeta:

```powershell
& 'C:\Xilinx\Vivado\2024.2\bin\vivado.bat' -mode batch -nojournal -nolog -source .\open-schematic.tcl -tclargs 8
```

Usa `8` para VWW/Eco (`K_DEPTH=8`) o `4` para GEMM (`K_DEPTH=4`). Esto carga las fuentes, elabora el RTL y abre la ventana gráfica mostrando el esquemático de `xlr8ml_nexys_top` ([script Tcl](open-schematic.tcl)). Si alguna vez quieres revisar el *timing* o el *Device view* ya enrutado sin recompilar, puedes abrir el archivo `xlr8ml-integrated-routed.dcp` que deja `run-integrated.ps1` en la carpeta que imprime al final (`Results in ...`).

```powershell
.\run-integrated.ps1 -Firmware Echo -Simulate
.\run-integrated.ps1 -Firmware Gemm -Simulate
.\run-integrated.ps1 -Firmware Vww -Blocks 1 -Simulate
.\run-integrated.ps1 -Firmware Vww -Blocks 16 -Simulate
.\run-integrated.ps1 -Firmware Echo
.\run-integrated.ps1 -Firmware Gemm
.\run-integrated.ps1 -Firmware Vww -Blocks 16
.\estimate-vww-power.ps1 -BuildDir <carpeta-temporal-VWW>
```

Las consultas del 28 y 29 de noviembre de 2026 encontraron **cero destinos JTAG**. La programación y las mediciones con la Nexys requieren que Hardware Manager detecte la placa. [Consulta JTAG del 28](results/jtag-2026-11-28.log) · [Primera consulta del 29](results/jtag-2026-11-29.log) · [Consulta del 29 a las 12:33](results/jtag-2026-11-29-final.log) · [Última consulta del 29](results/jtag-2026-11-29-1335.log) · [Tcl de consulta](check-jtag.tcl)

1. Confirmar el dispositivo `xc7a100t` y el banner del bitstream [de diagnóstico](neorv32_profiler_base.bit), con UART a 19200 baudios, 8N1.
2. Ejecutar eco, GEMM y VWW en ese orden con sus bitstreams y reiniciar la CPU para cada captura. El bitstream integrado arranca el firmware directamente desde IMEM.
3. Validar cada captura UART con `python .\validate-board.py echo ruta.log`, `python .\validate-board.py gemm ruta.log` o `python .\validate-board.py vww ruta.log` para 16 bloques.
4. Guardar la captura, la huella del bitstream, la configuración del core, memoria y reloj, los ciclos brutos y la calibración vacía de firmware. Comparar los ciclos de placa con la corrida XSim del mismo top y firmware.

