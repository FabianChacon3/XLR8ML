# DMA AXI4 por ráfagas entre BRAM y DDR2

Experimento independiente para la Nexys A7-100T. Conserva como referencia el banco que mide CPU y DMA interno de NEORV32 con transacciones de una palabra. En la revisión de NEORV32 fijada por el proyecto, el DMA interno solicita accesos individuales al bus del procesador. El motor de este experimento es RTL propio y emite las ráfagas directamente hacia la interfaz AXI4 del MIG. [Transporte DDR2 anterior](../ddr2_transport/README.md) · [Documentación del DMA de NEORV32](https://github.com/stnolting/neorv32/blob/6232d44cea38da68de3ac8e28c527fc7de2d77c4/docs/datasheet/soc_dma.adoc)

> **Actualización posterior (21 dic. 2026):** la integración completa dual-clock (`NEORV32 + AFib v2 @ 100 MHz ↔ XPM CDC ↔ MIG + Burst DMA @ 81,25 MHz`) ya se enrutó y simuló en [`ddr2_integrated_soc`](../ddr2_integrated_soc/README.md): **`20.034 LUT` (`31,60 %`)**, `17.356 FF`, `28,5 BRAM`, `84 DSP`, **`WNS = +0,177 ns`**, **`WHS = +0,032 ns`**, **`0` CDC críticos entre relojes**, y doble búfer *ping-pong* multicapa con **`−13,54 %`** (`35.115 → 30.362` ciclos, `2.272` ciclos de solapamiento real DMA ‖ Conv1D).

## Arquitectura

```mermaid
flowchart LR
    CPU["NEORV32"] <-->|XBUS a AXI4, una palabra| CTRL["Registros MMIO"]
    CPU <-->|carga y lectura local| BRAM["Búfer BRAM de 8 KiB"]
    CTRL --> DMA["Maestro AXI4 propio"]
    BRAM <--> DMA
    DMA -.->|Modo directo| DMEM["Scratchpad de 64 KiB"]
    DMEM <-->|Puerto B| CONV["Conv1D"]
    DMA <-->|INCR, hasta 32 palabras| MIG["AMD MIG 7 Series 4.2"]
    MIG <-->|DDR2 x16| DDR["DDR2 de 128 MiB"]
```

MIG usa el preset de Digilent Nexys A7-100T D.0, revisión 1.3. La placa tiene **128 MiB de DDR2 física** (134.217.728 bytes, 1 Gibit) en el chip Micron MT47H64M16HR. El lanzador verifica el SHA-256 del preset y cambia la interfaz AXI a 32 bits. El bus físico DDR2 conserva sus 16 bits. El offset DDR2 de 27 bits cubre `0x0000000–0x07FFFFFF`. Los 8 KiB de BRAM del DMA son el búfer de paso y limitan el tamaño de una orden. El RTL trabaja en `ui_clk` de MIG y habilita los registros al completar la calibración. El banco aplica 100 MHz al reloj de sistema y 200 MHz al de referencia. El proyecto de ejemplo de MIG aporta el modelo Micron y usa calibración simulada `FAST`. [Manual de Digilent, §3.1](https://digilent.com/reference/_media/reference/programmable-logic/nexys-a7/nexys-a7_rm.pdf#page=11) · [Preset de Digilent](https://github.com/Digilent/vivado-boards/blob/d8d43ed9f3f7e367ee3de82782ed601d88305677/new/board_files/nexys-a7-100t/D.0/1.3/mig.prj) · [AMD UG586](https://docs.amd.com/r/en-US/ug586_7Series_MIS/Example-Design?contentId=KeguzPbMeXab6jlrUHStYw)

El motor mueve palabras alineadas de 32 bits en ambos sentidos. Acepta una orden de hasta 8 KiB. Cada dirección AXI inicia una ráfaga `INCR` de hasta 32 palabras, limitada por la cuenta restante y la frontera de 4 KiB. Hay una sola transacción pendiente por vez. La escritura espera `BRESP` y alterna lectura síncrona de BRAM con entrega de cada palabra. En lectura puede almacenar un beat por ciclo cuando MIG lo entrega. El motor señala error ante descriptor inválido, respuesta AXI de error o `RLAST` fuera de secuencia. Si una transacción falla, pueden quedar palabras ya transferidas. [Especificación AMBA AXI4](https://documentation-service.arm.com/static/6425706579edab6d64fb6f54#page=46)

## Mapa del host

| Dirección | Uso |
|---|---|
| `0xE0000000` al escribir | Bit 0 arranca. Bit 1 selecciona BRAM → DDR2 si vale 1, o DDR2 → BRAM si vale 0. Bit 2 limita a una palabra por transacción. Bit 3 selecciona DDR2 → DMEM en la variante con el puerto directo habilitado y requiere bit 1 a cero. |
| `0xE0000000` al leer | Bits 0 `BUSY`, 1 `DONE`, 2 `ERROR`. Una orden nueva actualiza `DONE` y `ERROR`. |
| `0xE0000004` | Offset en bytes desde el inicio de DDR2. |
| `0xE0000008` | Offset en bytes desde el inicio del búfer BRAM. Con bit 3, offset alineado desde `0x80000000`, el inicio de DMEM. |
| `0xE000000C` | Número de bytes de la orden, mayor que cero y múltiplo de cuatro. |
| `0xE0002000–0xE0003FFF` | Ventana del búfer BRAM. |

La CPU programa una orden con escrituras de palabra y sondea el estado. Tras `DONE` sin `ERROR`, los datos están en el destino indicado por la orden. Mientras el motor tiene un descriptor activo, los accesos del host al búfer y las escrituras a los registros reciben `SLVERR`. La prueba desde NEORV32 muestra cómo preparar los datos y transferirlos a DDR2 y de vuelta a otra región del búfer. [Firmware de comprobación](firmware/main.c)

## Área en Vivado 2024.2

| Diseño | Etapa | LUT | Registros de slice | BRAM36 equivalentes | DSP |
|---|---|---:|---:|---:|---:|
| `AFib-MaxEff32` | Posruteo | 6.350 | 7.140 | 22,5 | 72 |
| `AFib-MaxEff32` con scratchpad | Posruteo | 6.957 | 7.220 | 22,5 | 72 |
| MIG DDR2 con AXI de 32 bits | Síntesis aislada | 5.256 | 4.811 | 0 | 0 |
| DMA AXI4, MMIO y búfer | Síntesis aislada | 344 | 265 | 2 | 0 |
| MIG + DMA, MMIO y búfer | Síntesis del subsistema | 5.399 | 4.995 | 2 | 0 |
| AFib con scratchpad + subsistema DDR2 | Suma orientativa | 12.356 | 12.215 | 24,5 | 72 |
| Artix-7 de la Nexys A7-100T | Capacidad | 63.400 | 126.800 | 135 | 240 |

La síntesis aislada atribuye 332 LUT y 62 FF al motor. En la síntesis conjunta, la jerarquía atribuye 5.054 LUT al MIG y 344 al DMA con sus registros y búfer. El subsistema ocupa además 47 IOB, un MMCM, una PLL y recursos dedicados de la PHY. Las secciones de cajas negras están vacías. Si se suma el subsistema al AFib con scratchpad, el presupuesto orientativo es 19,5 % de LUT, 18,1 % de BRAM y 30 % de DSP. El área definitiva y los márgenes de reloj se obtendrán del posruteo del SoC integrado. [Matriz de diseños AFib](../../results/design_matrix/README.md) · [Scratchpad posruteado](../afib_scratchpad/README.md#evidencia) · [Jerarquía del DMA](results/area-vivado-2024.2/dma-only-hierarchy.rpt) · [Síntesis del subsistema](results/link-area-83d66012dd/mig-and-dma-utilization.rpt)

La repetición con `-Action link-area` reprodujo los 5.399 LUT, 4.995 registros, dos BRAM36 y cero DSP. [Síntesis repetida](results/link-area-fd9c015857/mig-and-dma-utilization.rpt)

## Resultados en XSim

Las dos modalidades usan el mismo motor, el mismo búfer y el mismo MIG. El reloj `ui_clk` midió 12.307 ps por ciclo en el modelo. Cada fila corresponde a una ida y vuelta. La tabla expresa el tiempo en ciclos activos del DMA y cuenta las transacciones de dirección por sentido.

| Bytes por sentido | AXI | Transacciones por sentido | Ciclos BRAM → DDR2 | Ciclos DDR2 → BRAM | Ciclos de ida y vuelta |
|---:|---|---:|---:|---:|---:|
| 256 | Una palabra | 64 | 578 | 1.858 | 2.436 |
| 256 | Hasta 32 palabras | 2 | 142 | 116 | 258 |
| 1.024 | Una palabra | 256 | 2.317 | 7.429 | 9.746 |
| 1.024 | Hasta 32 palabras | 8 | 569 | 480 | 1.049 |

La ida y vuelta necesitó **9,44 veces menos ciclos a 256 B** y **9,29 veces menos a 1.024 B**. La mayor reducción se dio al leer DDR2. A 1.024 B, ocho solicitudes de lectura sustituyeron a 256. En escritura, la lectura síncrona del búfer ocupa un ciclo adicional por palabra en este motor. [Mediciones por dirección](results/sim-5c69987934/transfers.csv)

En el cruce desde `0x0FF8`, el monitor verificó tres ráfagas por sentido, de 2, 32 y 3 palabras. La corrida con firmware en NEORV32 también cruzó el límite de 4 KiB y recuperó las ocho palabras esperadas. [Registro del banco de ráfagas](results/sim-5c69987934/vivado.log) · [Registro de la prueba desde NEORV32](results/cpu-7d0fcd90d1/vivado.log)

El banco previo midió **5.257 ciclos** a 256 B con el DMA interno y DDR2, incluyendo configuración, arranque y sondeo desde firmware. El factor de mejora de la tabla usa las ventanas de actividad del motor propio. [Mediciones del banco anterior](../ddr2_transport/results/xsim-ddr2-daecd89d49/summary.csv)

## CNN1 con entrada en DDR2

El banco conserva la configuración de AFib `32×2`, `PIPE_DSP=1`, `+Vec` y el scratchpad compartido de 64 KiB. Conv1D accede a las activaciones mediante el segundo puerto de DMEM. Su ventana deslizante usa las BRAM del acelerador para el búfer circular y los pesos de capa. El firmware genera los pesos localmente con la misma semilla y la CPU calcula la capa densa. La variable experimental es la carga de una entrada de 2.049 muestras INT8, que ocupa 513 palabras al alinearla. [Arquitectura y control AFib](../afib_scratchpad/README.md) · [RTL de Conv1D](../afib_1d/conv1d_sliding_tile.sv)

| Modo | Residencia inicial de la entrada | Carga incluida en E2E |
|---|---|---|
| `bram` | DMEM | Entrada lista al arrancar el contador. |
| `single` | DDR2 | DMA por palabra al búfer y copia por CPU a DMEM. |
| `burst` | DDR2 | DMA por ráfagas al mismo búfer y la misma copia a DMEM. |
| `direct` | DDR2 | DMA por ráfagas directo a DMEM por el puerto compartido con Conv1D. |

La CPU arranca con un reloj simulado de 12.307 ps de período. En los modos DDR2, el banco detiene el reloj con la primera escritura a los registros del DMA pendiente. Calibra MIG, precarga las muestras en el modelo Micron y reanuda la CPU con `ui_clk` del mismo período. El contador `mcycle` permanece detenido durante la preparación. En la ventana medida, el firmware programa el DMA y sondea su estado. En los modos con búfer intermedio también copia el bloque a DMEM y el banco verifica 513 lecturas de esa ventana. Una vez que el bloque está en DMEM, CPU y acelerador vuelven al reloj simulado y el banco detiene el modelo de DDR2. Conv1D ejecuta la misma red en todos los modos. El oráculo Python comprueba Red 1, los logits y las huellas de etapas fuera de la ejecución de NEORV32.

La comparación inicial midió los tres modos de referencia.

| Entrada | Transacciones AXI de lectura DDR2 | Petición DMA (ciclos) | Carga a DMEM (ciclos) | CNN1 E2E (ciclos) | Tiempo E2E |
|---|---:|---:|---:|---:|---:|
| BRAM | 0 | 0 | 0 | 1.171.282 | 14,415 ms |
| DDR2 por palabra | 513 | 14.962 | 27.830 | 1.199.127 | 14,758 ms |
| DDR2 por ráfagas | 17 | 1.060 | 13.928 | 1.185.225 | 14,587 ms |

Las ráfagas ahorraron **13.902 ciclos (0,171 ms)** frente a DDR2 por palabra, un **1,16 % del tiempo total de CNN1**. La carga completa a DMEM cayó **49,95 %**. La petición al DMA, incluida su programación y sondeo, cayó **92,92 %**. La copia del búfer del DMA a DMEM consumió **12.868 ciclos** en ambos casos. Traer la entrada desde DDR2 por ráfagas añadió **1,19 %** al tiempo del control con la entrada residente en BRAM. [BRAM](results/cnn1-8051dbbdbf/status.txt) · [DDR2 por palabra](results/cnn1-bb48964791/status.txt) · [DDR2 por ráfagas](results/cnn1-60cf778b9a/status.txt)

Las tres corridas usaron 181.245 ciclos en Conv1D y produjeron los logits `[46, 1, 1]` y `stage_xor=a8a444b4`. El control BRAM de esta comparación usa el reloj de MIG y la comprobación de Red 1 fuera del firmware. El resultado histórico del scratchpad usa 100 MHz e incluye el cálculo de la huella de la referencia en C dentro de su ventana E2E.

En el CNN1 medido, la entrada residente en BRAM dio la menor latencia. Cuando la entrada reside en DDR2, las ráfagas amortizan el costo de las solicitudes de lectura. El interés de DDR2 para redes mayores es su capacidad para alojar pesos y tensores que exceden la BRAM. Este ensayo sólo movió la entrada de CNN1, de modo que la ganancia con pesos y activaciones en DDR2 sigue por medir.

### Carga directa al scratchpad

En modo `direct`, el DMA escribe cada palabra que devuelve MIG directamente en el búfer de entrada de Conv1D en DMEM. La CPU configura el descriptor, espera `DONE` y lanza la inferencia. El banco exige **513 escrituras directas con dirección y datos exactos** y **cero lecturas de la CPU al búfer intermedio**. Se mantienen el límite de 8 KiB por descriptor y la alineación de 32 bits. El DMA rechaza los destinos que desbordan los 64 KiB de DMEM. [Motor y destino](ddr2_burst_mmio.sv) · [Firmware](../afib_scratchpad/firmware/main.c) · [Banco de pruebas](cnn1_ddr2_tb.sv)

Conv1D tiene prioridad de acceso al puerto compartido. Si está ocupado, el DMA mantiene pendiente el beat de lectura hasta poder escribirlo. El firmware usa el destino sólo después de `DONE` sin error. Durante la transferencia directa, el DMA y el scratchpad usan el mismo `ui_clk`. El modo mide la carga de la entrada de CNN1 y conserva los pesos locales. Una integración con Conv1D a 100 MHz requiere validar el cruce de reloj y el enrutado del conjunto. [Multiplexor del puerto](prepare_cnn1.py)

Se repitieron el control BRAM y la carga por ráfagas con copia, con el mismo firmware y período de 12.307 ps que el modo directo.

| Modo | Lecturas AXI de DDR2 | Lecturas CPU del búfer | Petición DMA (ciclos) | Carga a DMEM (ciclos) | CNN1 total (ciclos) | CNN1 total |
|---|---:|---:|---:|---:|---:|---:|
| `bram` | 0 | 0 | 0 | 0 | 1.171.282 | 14,415 ms |
| `burst` | 17 | 513 | 1.080 | 13.961 | 1.185.258 | 14,587 ms |
| `direct` | 17 | 0 | 1.075 | 1.139 | 1.172.436 | 14,429 ms |

La carga directa redujo **91,84 %** los ciclos de carga y **1,08 %** el tiempo total frente a `burst`, un ahorro de 12.822 ciclos (0,158 ms). Frente a la entrada ya residente en BRAM, añadió 1.154 ciclos (0,014 ms, 0,10 %). Conv1D usó 181.245 ciclos en los tres casos. El oráculo confirmó los logits `[46, 1, 1]` y `stage_xor=a8a444b4`. [BRAM](results/cnn1-b40d0afa68/status.txt) · [DDR2 con copia](results/cnn1-a1f36d655f/status.txt) · [DDR2 directo](results/cnn1-75e1bfc2ca/status.txt)

En síntesis aislada del DMA, habilitar el puerto directo pasó de **337 a 435 LUT** y de **265 a 266 registros**. Ambas configuraciones conservaron las dos BRAM36 del búfer de paso y cero DSP. Estas cifras corresponden al módulo `ddr2_burst_mmio`. El Tcl del ensayo directo recibe la ruta de `experiments/ddr2_burst_dma` y genera los informes en el directorio de trabajo de Vivado. [DMA sin puerto directo](results/dma-area-f4ade97f87/dma-only-utilization.rpt) · [DMA con puerto directo](results/dma-direct-area-f13c6f22ec/utilization.rpt) · [Tcl de síntesis](results/dma-direct-area-f13c6f22ec/synth.tcl)

```powershell
$run = '.\experiments\ddr2_burst_dma\run.ps1'
foreach ($mode in 'bram', 'single', 'burst', 'direct') {
    & $run -Action cnn1 -Cnn1Mode $mode
}
```

## Reproducción

Desde PowerShell en la raíz del repositorio, con Vivado 2024.2. La acción `cpu` usa además Vitis 2024.2 y Git para Windows. Para reproducir con una copia local del preset original, pasar `-MigPreset <ruta-a-mig.prj>`.

```powershell
.\experiments\ddr2_burst_dma\run.ps1
.\experiments\ddr2_burst_dma\run.ps1 -Action cpu
.\experiments\ddr2_burst_dma\run.ps1 -Action dma-area
.\experiments\ddr2_burst_dma\run.ps1 -Action mig-area
.\experiments\ddr2_burst_dma\run.ps1 -Action link-area
```

El lanzador genera el proyecto en un directorio temporal. Al completar una acción, deja en `results/` los resultados y hashes de origen. El banco principal mueve 256 B y 1.024 B por sentido en ambos modos, y 148 B desde el offset DDR2 `0x0FF8` para comprobar la división en 2, 32 y 3 palabras. Valida cada palabra devuelta, cuenta direcciones, beats y respuestas, y prueba cuatro descriptores inválidos. Mide ciclos de `BUSY` del motor y deja fuera de esa ventana la preparación de BRAM, la programación por MMIO y el chequeo. La corrida registrada tomó aproximadamente 12 minutos de simulación, además de la generación y compilación del proyecto. La acción `cpu` ejecuta una ida y vuelta de 32 B programada por firmware, también con cruce de 4 KiB.
