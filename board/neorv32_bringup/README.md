# Arranque de NEORV32 en la Nexys A7-100T

Vivado 2024.2 abrió en solo lectura el proyecto `D:/TG_test/rtl/system_integration/neorv32_vivado_ip_work/neorv32_TG/neorv32_TG.xpr`. El proyecto usa `xc7a100tcsg324-1`, el wrapper `neorv32_wrapper`, un reloj de 100 MHz, reset activo bajo y UART0. El checkpoint enrutado reporta WNS de **+0,975 ns** a ese reloj. La instancia habilita `Zicntr` para el contador de ciclos y usa 16 KiB de IMEM y 8 KiB de DMEM. [Utilización del NEORV32 base](results/neorv32-base-tg-test/neorv32_wrapper_utilization_placed.rpt) · [Temporización base](results/neorv32-base-tg-test/neorv32_wrapper_timing_summary_routed.rpt) · [Huellas](results/neorv32-base-tg-test/reports.sha256)

## Bitstream de diagnóstico

Se generó [neorv32_profiler_base.bit](neorv32_profiler_base.bit) con Vivado 2024.2 desde el checkpoint `neorv32_TG.runs/impl_1/neorv32_wrapper_routed.dcp` del proyecto. Bitgen terminó con cero errores de DRC. Esta versión arranca desde la imagen IMEM del diseño existente (`BOOT_MODE_SELECT=2`). Su firmware contiene el banner `NEORV32 Bare-Metal TinyML Profiler`. La identificación por JTAG y la comprobación del banner en UART quedan pendientes en la placa. [Registro de Vivado](build-baseline.log) · [Huellas de los artefactos](baseline.sha256)

En la sesión de inspección, el servidor de hardware de Vivado arrancó y reportó **cero destinos JTAG**. Para la prueba física, conectar la Nexys encendida al puerto USB-JTAG con un cable de datos. Cargar el bitstream por JTAG y abrir su puerto serie a **19200 baudios, 8N1**. Pulsar el reset de CPU si hace falta volver a emitir el banner. El valor MAC y los ciclos de la prueba previa corresponden a GHDL. Se registrará por separado lo que devuelva la placa. [Inspección del proyecto y JTAG](inspect.log)

El proyecto original se abrió en modo lectura, que marcó sus dos IP como bloqueados en esa sesión. El [reporte de IP](ip-status.rpt) indica `Project read-only` para NEORV32 y la constante.

La inspección y el bitstream inicial se pueden repetir con [inspect.tcl](inspect.tcl) y [build-baseline.tcl](build-baseline.tcl).

## Prototipo integrado a 100 MHz

El lanzador compila en Docker la imagen de IMEM de 16 KiB. [build-integrated.tcl](build-integrated.tcl) extrae el NEORV32 de `vendor/neorv32-6232d44c.tar.gz`, carga la imagen compilada e instancia el wrapper AXI4 de esa revisión. El flujo se reproduce con el repositorio y las herramientas fijadas. Para contrastar el entorno original se puede pasar `-OriginalProject D:/TG_test` y usar sus fuentes `packaged_ip`. El [top](xlr8ml_nexys_top.vhd) reutiliza los pines de reloj, reset y UART de la Nexys. Usa 8 KiB de DMEM, `XBUS_EN=true`, Zicntr y las cachés desactivadas. El selector AXI admite un acceso de una palabra pendiente por dirección de transferencia. [Restricciones](nexys.xdc)

| Rango sin caché | Función |
| --- | --- |
| `0xf0000000–0xf00000ff` | Registro de control, A, B y acumulados para VWW y GEMM. En la compilación GEMM K=4, el rango implementado termina en `0xf000007f`. |
| `0xf0000100–0xf00001c3` | Parámetros de requantización, habilitados por `-PackedInt8`. En ese modo, cuatro palabras en `0xf0000080–0xf000008f` devuelven los 16 resultados INT8 de la tesela. |
| `0xf0000000–0xf00004c3`, modo `Conv` | Franja 3×3 8×4: activaciones en `+0x010`, pesos en `+0x100`, ocho palabras INT8 en `+0x300..+0x31c` y cuantización en `+0x400..+0x4c3`. |
| `0xf0000000–0xf0001fff`, modo `Afib` | Conv1D temporal 16×2 (`AFIB_1D=true`, IMEM/DMEM 64 KiB, `fast_mul`/`fast_shift`): registro/estado `+0x000..+0x00c`, salida INT8 `+0x300..+0x31c`, cuantización `+0x400..+0x4c3`, push de activaciones `+0x800..+0xbff`, pesos en BRAM `+0x1000..+0x1fff` (`AXI-Echo` deshabilitado en `AFIB_1D=true`). |
| `0xf0001000–0xf00013ff` | Memoria `AXI-Echo` de 1.024 bytes con habilitación de escritura por byte. El firmware `AXI-Echo` cambia la dirección base en su copia temporal. |

Los dos agentes AXI derivan del banco [`AXI-Echo` de referencia](../../experiments/axi_echo/README.md) y de [`GEMM-4x4` de referencia](../../experiments/axi_gemm/README.md). El SoC conserva un solo puente XBUS–AXI4. La ruta GEMM/VWW de placa usa el mapa base de esta réplica con el arreglo OS de 4×4. `AXI-Echo` se sintetizó como RAM distribuida. El reporte usa tiles físicos de BRAM de 36 Kib, con cada RAMB18 contado como medio tile.

| Implementación enrutada | LUT | FF | Tiles BRAM | DSP | WNS / WHS (ns) | Evidencia |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| VWW, 16 bloques, K=8, mapeo automático | 5.767 | 3.867 | 7 | 0 | −0,450 / +0,014 | [Timing](results/vww16-auto-f939e261f5/timing-routed.rpt) · [Recursos](results/vww16-auto-f939e261f5/utilization-routed.rpt) |
| VWW, 16 bloques, K=8, DSP | 4.199 | 3.170 | 7 | 16 | +0,909 / +0,020 | [Timing](results/vww16-dsp-e99e6f8a42/timing-routed.rpt) · [Recursos](results/vww16-dsp-e99e6f8a42/utilization-routed.rpt) · [Bitstream](results/vww16-dsp-e99e6f8a42/xlr8ml-integrated.bit) |
| VWW INT8 segmentado, 576 bloques, K=8, DSP | 4.954 | 4.991 | 7 | 20 | +0,848 / +0,024 | [Timing](results/vww576-packed-int8-dsp-479c7d12a9/timing-routed.rpt) · [Recursos](results/vww576-packed-int8-dsp-479c7d12a9/utilization-routed.rpt) · [Bitstream](results/vww576-packed-int8-dsp-479c7d12a9/xlr8ml-integrated.bit) |
| Conv 3×3 8×4, packed INT8, DSP | 24.713 | 9.486 | 7 | 36 | +0,096 / +0,039 | [Timing](results/conv-packed-int8-dsp-25276c471e/timing-routed.rpt) · [Recursos](results/conv-packed-int8-dsp-25276c471e/utilization-routed.rpt) · [Bitstream](results/conv-packed-int8-dsp-25276c471e/xlr8ml-integrated.bit) |
| Afib Conv1D 16×2, 64 KiB, fast MUL/SHIFT, DSP | 4.400 | 4.934 | 22,5 | 40 | +0,580 / +0,054 | [Timing](results/afib-conv1d-dsp-3cf9fe91ce/timing-routed.rpt) · [Recursos](results/afib-conv1d-dsp-3cf9fe91ce/utilization-routed.rpt) · [BRAM](results/afib-conv1d-dsp-3cf9fe91ce/ram-routed.rpt) · [Bitstream](results/afib-conv1d-dsp-3cf9fe91ce/xlr8ml-integrated.bit) |
| GEMM, K=4, DSP | 2.768 | 2.638 | 7 | 16 | +1,156 / +0,019 | [Timing](results/gemm-dsp-d7c2037a7e/timing-routed.rpt) · [Recursos](results/gemm-dsp-d7c2037a7e/utilization-routed.rpt) · [Bitstream](results/gemm-dsp-d7c2037a7e/xlr8ml-integrated.bit) |
| `AXI-Echo`, K=8, DSP | 4.197 | 3.170 | 5 | 16 | +0,835 / +0,012 | [Timing](results/echo-dsp-e0295f56e1/timing-routed.rpt) · [Recursos](results/echo-dsp-e0295f56e1/utilization-routed.rpt) · [Bitstream](results/echo-dsp-e0295f56e1/xlr8ml-integrated.bit) |

El mapeo automático incumplió setup en 23 destinos. El peor camino va de `issue_phase` al acumulador del arreglo. Se reutilizó el atributo DSP probado en la [síntesis aislada de la tesela](../../experiments/kalagi_os4x4/README.md). Vivado generó los bitstreams de `AXI-Echo`, `GEMM-4x4` y `VWW-1x1` con cero errores DRC. Las dos corridas VWW usaron revisiones distintas de la fuente del firmware durante el desarrollo. Las huellas de cada binario y de su imagen IMEM acompañan sus reportes.

## Verificación funcional del top

Con el mismo top de la implementación y UART rápido de simulación, Vivado XSim verificó los vectores de referencia. Los totales de ciclos de este banco se registran con la configuración de CPU del IP empaquetado. El banco original de operadores habilita multiplicación y desplazamiento rápidos y usa otra configuración de CPU.

> **Nota de configuración CPU (histórica):** en [xlr8ml_nexys_top.vhd](xlr8ml_nexys_top.vhd#L104), `CPU_FAST_MUL_EN => AFIB_1D` y `CPU_FAST_SHIFT_EN => AFIB_1D` dejaron el multiplicador y el *shifter* en modo **bit-serial (lento)** para los builds de placa de `VWW` y `GEMM`, y en modo **rápido (DSP + barrel shifter)** para `AFib`. En el barrido controlado de [neorv32_isa_explore](../../experiments/neorv32_isa_explore/README.md) (`N1` vs. `N2`), esa diferencia explica un factor **`2,65×`** en el agregado de kernels enteros (**`4,42×`** en `Dense(1026→3)` y **`2,89×`** en `z-score`).

| Vector | Resultado |
| --- | --- |
| `AXI-Echo` de 4 a 1.024 bytes, siete repeticiones por tamaño | 42 casos exactos, 2.443 palabras en cada sentido. [Log XSim](results/xsim-echo-b4ef44e4dc/simulation.log) |
| GEMM, K=4 | 144 acumulados INT32 exactos y 11 ciclos de arreglo por caso. [Log XSim](results/xsim-gemm-97d73c1840/simulation.log) |
| VWW, K=8, primer bloque | 64 salidas INT8 exactas y huella `fff65272`. [Log XSim](results/xsim-vww1-952f0f6900/simulation.log) |
| VWW, K=8, 16 bloques | 1.024 salidas INT8 exactas y huella `1060897a`. C registró 708.203 ciclos y AXI 376.015. [Log XSim](results/xsim-vww16-d581e76559/simulation.log) |

### Salida INT8 segmentada en el SoC

NEORV32 carga los operandos por el puente XBUS–AXI4 y arranca cada tesela de 4×4. El destino AXI usa el [mismo requantizador segmentado](../../experiments/axi_gemm/xlr8ml_vww_requant.vhd) del banco de referencia. Aplica sesgo, corrección de punto cero, escala y redondeo por canal, y saturación antes de devolver cuatro bytes por palabra. El firmware mide desde la configuración aplicable hasta la recuperación de las salidas. UART imprime fuera de la ventana.

Las dos corridas de XSim usaron NEORV32 `6232d44c`, la misma capa puntual con 16 bloques de cuatro píxeles, GCC `-O3` y copia por CPU. La referencia C registró 708.203 ciclos en las dos. Las 1.024 salidas por ruta coincidieron exactamente con la referencia cotejada con LiteRT y dieron la huella `1060897a`.

| Ruta en el SoC | Ciclos | Retorno útil | Lecturas AXI con sondeo | Evidencia |
| --- | ---: | ---: | ---: | --- |
| Acumulados INT32 y requantización en CPU | 376.015 | 4.096 B | 4.352 B | [Log XSim](results/xsim-vww16-int32-ce5db85fbf/simulation.log) |
| Requantización segmentada y retorno INT8 | 82.097 | 1.024 B | 1.792 B | [Log XSim](results/xsim-vww16-packed-int8-fc9c012623/simulation.log) |

La reducción de latencia fue **78,2 %**. La ruta INT8 incluye 769 ciclos y 196 B de escritura de configuración por canal. Los bytes útiles de retorno bajaron **75 %**. El total de lecturas incluye 64 sondeos de estado en la ruta INT32 y 192 en la ruta INT8. La diferencia de ciclos combina la requantización en RTL y el nuevo tráfico de retorno.

Los controles comprobaron 42 casos de `AXI-Echo` en el top con `PACKED_INT8=true` y 144 acumulados exactos de `GEMM-4x4` en la configuración K=4. El bitstream con UART físico contiene el firmware de 576 bloques. Vivado cerró setup y hold a 100 MHz y generó el bitstream con cero errores DRC. El cotejo integrado en XSim cubrió 16 bloques. Las 36.864 salidas de la capa completa se verificaron en el banco de operador. [`AXI-Echo`](results/xsim-echo-packed-int8-2dbecbc058/simulation.log) · [`GEMM-4x4`](results/xsim-gemm-bd7a942436/simulation.log) · [Capa completa en el banco de operador](../../experiments/vww_axi/README.md#requantización-segmentada) · [Huellas de implementación](results/vww576-packed-int8-dsp-479c7d12a9/artifacts.sha256)

### Convolución 3×3 8×4 con retorno INT8

`-Firmware Conv` selecciona `CONV_PACKED=true` en el top e instancia [xlr8ml_axi_conv_target.vhd](xlr8ml_axi_conv_target.vhd), generado desde el periférico VWW validado; el target GEMM original no cambia. El bitstream contiene el grupo 0 de la primera capa VWW, compilado con GCC `-O3` y UART físico. La funcionalidad completa se verificó en el banco de operador para ambos grupos y layouts: **18.432 salidas INT8 exactas por layout**, sin requantización CPU en AXI y con 18.432 B de retorno. La primera implementación sin registros de operandos falló setup con WNS −2,836 ns. El pipeline final conserva 28 ciclos del arreglo y 44 de requantización, y cerró **WNS +0,096 ns / WHS +0,039 ns** a 100 MHz con ruta completa y cero errores de Bitgen. [Resultados funcionales y OOC](../../experiments/conv_dataflows/README.md#requantización-int8-dentro-del-periférico) · [Timing inicial](results/conv-packed-int8-dsp-25276c471e/timing-initial-failed.rpt) · [Timing final](results/conv-packed-int8-dsp-25276c471e/timing-routed.rpt) · [Ruta](results/conv-packed-int8-dsp-25276c471e/route-status.rpt) · [Huellas](results/conv-packed-int8-dsp-25276c471e/artifacts.sha256)

La carpeta conserva el bitstream y los reportes, no un checkpoint Conv. Las regresiones del selector con `CONV_PACKED=false` comprobaron **144 acumulados GEMM exactos** y **1.024 salidas VWW INT8 exactas**, manteniendo los 82.097 ciclos de la referencia VWW anterior. [GEMM](results/xsim-gemm-75d358bf50/simulation.log) · [VWW packed](results/xsim-vww16-packed-int8-e2d2ca4d33/simulation.log)

### Acelerador Afib Conv1D 16×2 en el SoC (Bloque D)

`-Firmware Afib` selecciona `AFIB_1D=true` en [xlr8ml_nexys_top.vhd](xlr8ml_nexys_top.vhd), amplía `IMEM` y `DMEM` a **64 KiB**, habilita `CPU_FAST_MUL_EN` y `CPU_FAST_SHIFT_EN`, desactiva `echo_selected` (para dejar `0xF0001000–0xF0001FFF` a `weight_ram`) e instancia [xlr8ml_axi_conv1d_target.vhd](xlr8ml_axi_conv1d_target.vhd) con `conv1d_sliding_tile.sv` y `xlr8ml_vww_requant.vhd`. El diseño integrado cerró **4.400 LUT** (**−82,2 %** frente a los `24.713` LUT del SoC `Conv` 2D), **4.934 FF**, **40 DSP** (`32` arreglo + `4` requantizador + `4` CPU) y **22,5 tiles BRAM** (`16,67 %` de los `135` disponibles en la Nexys A7-100T: `16` DMEM, `4` IMEM recortado, `1` regfile CPU y `1,5` en el acelerador; quedan `112,5` tiles libres), con **WNS +0,580 ns / WHS +0,054 ns** a `100 MHz` y `0` errores de DRC ni de ruta. [Log P&R](results/afib-conv1d-dsp-3cf9fe91ce/vivado-integration.log) · [Huellas](results/afib-conv1d-dsp-3cf9fe91ce/artifacts.sha256)

En XSim sobre el SoC completo, el firmware encadenado [firmware_e2e](../../experiments/afib_1d/firmware_e2e/main.c) ejecutó toda la red **CNN1** (Fajardo et al., 2025: `19` capas `Conv1D` en acelerador + `MaxPool`/`AvgPool`/`PreAct ReLU`/`Residual Add`/`Dense` en NEORV32) con **0 discrepancias** frente a [validate_e2e.py](../../experiments/afib_1d/validate_e2e.py): `logits=[46, 1, 1]`, `stage_xor=a8a444b4`, `Red1 SW=1.830.710` vs. `HW=58.315` (**31,39×**) y **3.674.693 ciclos totales fin a fin (`36,75 ms` @ 100 MHz)** (`586.478` ciclos en acelerador = `15,96 %`, `3.088.215` ciclos CPU/resto). Como `write_checkpoint` en Vivado 2024.2 falla con este módulo mixto VHDL-2008/SystemVerilog (igual que en `Conv`), `build-integrated.tcl` exporta directamente el netlist funcional posruteo para capturar SAIF antes de cerrar Vivado: sobre **`34,330 µs`** de ventana activa (`53` escrituras, `84` lecturas AXI, **67 %** de redes anotadas = `8.561/12.739`, confianza `High`), reportó **125 mW totales** a `25 °C` (`40 mW` dinámicos — `23 mW` en `soc` y `18 mW` en `afib_target.conv1d` — y `85 mW` estáticos; **`4,29 µJ`** totales / **`1,37 µJ`** dinámicos en esa ventana). [Log XSim E2E](results/xsim-afib-cnn1-e2e-56a219dd99/simulation.log) · [Potencia Afib](results/afib-conv1d-dsp-3cf9fe91ce/power-afib.rpt) · [Ventana SAIF](results/afib-conv1d-dsp-3cf9fe91ce/xsim-window.log)

## Estimación posimplementación de potencia

La estimación usa el netlist funcional del checkpoint VWW con DSP y la misma IMEM de 16 bloques con UART físico. El SAIF registra **229,790 µs** del primer bloque, entre la primera dirección AXI de carga de A y la última respuesta de lectura de acumulados. El banco comprobó 44 respuestas de escritura y 68 de lectura. La ventana incluye la requantización intercalada con las lecturas. Termina antes de la requantización posterior a la última lectura y excluye el arranque, el kernel de referencia y UART. [Ventana XSim](results/power-vww-f7c64b5e57/xsim-window.log) · [Guía SAIF de Vivado](https://docs.amd.com/r/2024.2-English/ug900-vivado-logic-simulation/Generating-SAIF-Dumping)

Vivado anotó **5.969 de 9.292 redes (64 %)**. A 25 °C de ambiente, reportó **105 mW** en el FPGA, con 21 mW dinámicos y 84 mW estáticos. Multiplicados por la ventana dan **24,1 µJ** totales y 4,8 µJ dinámicos estimados. El modelo de potencia completa la actividad de las redes sin anotación. La simulación funcional prescinde de retardos SDF. Estas cifras caracterizan esa ventana de XSim en el FPGA. [Potencia](results/power-vww-f7c64b5e57/power-vww.rpt) · [Anotación](results/power-vww-f7c64b5e57/annotation.log) · [Huellas del checkpoint y SAIF](results/power-vww-f7c64b5e57/power-inputs.sha256)

## Repetición y orden de prueba en la Nexys

Desde PowerShell en esta carpeta, con Docker Desktop, Python 3.10 o posterior y Vivado 2024.2. El lanzador deja la copia y la evidencia en la carpeta temporal que imprime. `-Simulate` selecciona UART rápido y comprueba la salida de XSim. El flujo de bitstream compila con UART físico.

### Compilar el firmware y ejecutar Vivado

```powershell
.\run-integrated.ps1 -Firmware Echo -Simulate
.\run-integrated.ps1 -Firmware Gemm -Simulate
.\run-integrated.ps1 -Firmware Vww -Blocks 1 -Simulate
.\run-integrated.ps1 -Firmware Vww -Blocks 16 -Simulate
.\run-integrated.ps1 -Firmware Echo -PackedInt8 -Simulate
.\run-integrated.ps1 -Firmware Vww -Blocks 16 -PackedInt8 -Simulate
.\run-integrated.ps1 -Firmware Vww -Blocks 576 -PackedInt8
.\run-integrated.ps1 -Firmware Conv
.\run-integrated.ps1 -Firmware Afib -Simulate
.\run-integrated.ps1 -Firmware Afib
.\run-integrated.ps1 -Firmware Echo
.\run-integrated.ps1 -Firmware Gemm
.\run-integrated.ps1 -Firmware Vww -Blocks 16
.\estimate-vww-power.ps1 -BuildDir <carpeta-temporal-VWW>
```

### Regenerar el bitstream con el Tcl y la IMEM archivada

Desde PowerShell en la raíz del repositorio, usa el NEORV32 versionado y la IMEM de 576 bloques con UART físico. El Tcl configura `K_DEPTH=8` y `PACKED_INT8=true`, sintetiza, enruta y verifica los márgenes de setup y hold antes de escribir el bitstream. Las fuentes, los reportes y el checkpoint permiten repetir la implementación y revisarla en Vivado. [Tcl de implementación](build-integrated.tcl) · [Huella de la IMEM](results/vww576-packed-int8-dsp-479c7d12a9/firmware/image.sha256) · [Checkpoint](results/vww576-packed-int8-dsp-479c7d12a9/xlr8ml-integrated-routed.dcp)

```powershell
$project = (Get-Location).Path
$board = Join-Path $project 'board/neorv32_bringup'
$imem = Join-Path $board 'results/vww576-packed-int8-dsp-479c7d12a9/firmware/neorv32_imem_image.vhd'
$out = Join-Path ([IO.Path]::GetTempPath()) ('xlr8ml-tcl-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $out | Out-Null
Push-Location -LiteralPath $out
try {
    & 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat' -mode batch -nojournal `
        -source (Join-Path $board 'build-integrated.tcl') `
        -tclargs $board $project vendored 8 0 dsp vww true $imem
    if ($LASTEXITCODE -ne 0) { throw "Falló Vivado en $out" }
} finally {
    Pop-Location
}
Write-Output "Resultados en $out"
```

En Vivado GUI, `open_checkpoint` con la ruta al `.dcp` abre el diseño enrutado. Las conexiones RTL están en el top. Para el entorno original de `D:/TG_test`, el script de esquema acepta `-tclargs 8` para VWW y `AXI-Echo` o `-tclargs 4` para `GEMM-4x4`. [Top VHDL](xlr8ml_nexys_top.vhd) · [Tcl de esquema del entorno original](open-schematic.tcl)

### Programar y cotejar la placa

La consulta del 30 de noviembre de 2026 encontró **cero destinos JTAG**. La programación y las mediciones con la Nexys requieren que Hardware Manager detecte la placa. [Consulta JTAG del 30](results/jtag-2026-11-30-int8.log) · [Última consulta del 29](results/jtag-2026-11-29-1335.log) · [Tcl de consulta](check-jtag.tcl)

1. Confirmar el dispositivo `xc7a100t` y el banner del bitstream [de diagnóstico](neorv32_profiler_base.bit), con UART a 19200 baudios, 8N1.
2. Ejecutar `AXI-Echo`, `GEMM-4x4` y `VWW-1x1` en ese orden con sus bitstreams y reiniciar la CPU para cada captura. El bitstream integrado arranca el firmware directamente desde IMEM.
3. Validar cada captura UART con `python .\validate-board.py echo ruta.log`, `python .\validate-board.py gemm ruta.log`, `python .\validate-board.py vww ruta.log` para 16 bloques o `python .\validate-board.py afib ruta.log` para `CNN1` fin a fin. Para el firmware INT8 de capa completa, usar `python .\validate-board.py vww ruta.log ..\..\experiments\vww_axi\reference.json 576 --packed-int8`.
4. Guardar la captura, la huella del bitstream, la configuración del core, memoria y reloj, los ciclos brutos y la calibración vacía de firmware. Comparar los ciclos de placa con la corrida XSim del mismo top y firmware.

