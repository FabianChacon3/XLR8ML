# Scratchpad compartido de AFib

Variante experimental de `AFib-MaxEff32`, con 32 carriles, dos canales de salida, `PIPE_DSP=1` y `+Vec`. Comparte los 64 KiB de DMEM existentes en `0x80000000–0x8000FFFF` como BRAM de doble puerto. NEORV32 usa un puerto y Conv1D usa el otro para traer activaciones y devolver resultados. El firmware sigue cargando los pesos y configurando el acelerador por MMIO. El build conecta el puerto adicional sobre una copia temporal de NEORV32. [Memoria compartida](xlr8ml_shared_dmem.vhd) · [Conexión del puerto](prepare-scratchpad.py) · [AFib original](../afib_1d/README.md)

El firmware escribe las direcciones de entrada y salida en `+0x010` y `+0x014`. Los campos `START[25:20]` y `START[31:26]` indican las palabras nuevas de entrada y las posiciones válidas de salida. El periférico señala `DONE` tras escribir la última palabra. Usa dos habilitaciones de byte si queda una sola posición de dos canales. [Destino Conv1D](xlr8ml_axi_conv1d_target.vhd) · [Firmware](firmware/main.c)

## Evidencia

| Transporte de activaciones | Ciclos de Conv1D con despacho | Ciclos fuera de Conv1D | Ciclos de CNN1 | Latencia a 100 MHz |
|---|---:|---:|---:|---:|
| MMIO por palabra | 526.901 | 1.072.527 | 1.599.428 | 15,99 ms |
| DMEM dual-port | 181.245 | 1.071.881 | 1.253.126 | 12,53 ms |

Vivado XSim 2024.2, GCC 13.3 de Vitis con `-O3` y semilla `0x20261201`. Ambas corridas produjeron los logits `[46, 1, 1]` y `stage_xor=a8a444b4`. El scratchpad redujo **21,65 %** los ciclos de la inferencia y **65,60 %** los de Conv1D con despacho. [Control MMIO](results/afib-scratchpad-32x2/mmio-control.log) · [Simulación con scratchpad](results/afib-scratchpad-32x2/simulation.log)

El SoC completo con scratchpad ocupó **6.957 LUT, 7.220 registros, 22 BRAM36, una BRAM18 y 72 DSP48** tras el enrutado. La jerarquía atribuye 16 BRAM36 a la DMEM compartida, cuatro a la IMEM y 68 DSP a Conv1D con requantización. Los 64 KiB de DMEM ya existían en el control MMIO. Al compartir sus puertos, ambas variantes ocuparon 22,5 bloques BRAM36 equivalentes. El scratchpad cerró a 100 MHz con WNS de +0,748 ns y WHS de +0,020 ns. [Utilización posruteo](results/afib-scratchpad-32x2/utilization-routed.rpt) · [Jerarquía](results/afib-scratchpad-32x2/utilization-hierarchical.rpt) · [Temporización](results/afib-scratchpad-32x2/timing-routed.rpt) · [Bitstream](results/afib-scratchpad-32x2/xlr8ml-integrated.bit)

## Reproducción

Desde la raíz del proyecto, con Vivado y Vitis 2024.2, Git para Windows y Python en `PATH`. El lanzador imprime el directorio temporal que contiene los informes y el bitstream o la simulación validada.

```powershell
.\experiments\afib_scratchpad\run.ps1 -Simulate
.\experiments\afib_scratchpad\run.ps1
```

La ruta MMIO original sigue en el flujo de placa. El banco DDR2 reutiliza las fuentes de esta variante para aislar el costo de cargar la entrada de CNN1. [Flujo original](../../board/neorv32_bringup/README.md) · [CNN1 con entrada DDR2](../ddr2_burst_dma/README.md#cnn1-con-entrada-en-ddr2)

La comprobación del lanzador reubicado volvió a generar el bitstream y reprodujo el conteo posruteo, los márgenes de 100 MHz y los 1.253.126 ciclos con los mismos logits. [Utilización reproducida](results/area-recheck-113561d78f/utilization-routed.rpt) · [Jerarquía reproducida](results/area-recheck-113561d78f/utilization-hierarchical.rpt) · [Temporización reproducida](results/area-recheck-113561d78f/timing-routed.rpt) · [Simulación repetida](results/afib-scratchpad-32x2/simulation-recheck.log)
