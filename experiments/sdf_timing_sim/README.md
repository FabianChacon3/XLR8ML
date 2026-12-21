# `sdf_timing_sim` — Reset sincronizado (`xpm_cdc_async_rst`), netlist gate-level posruteo y diagnóstico SDF en XSim 2024.2

Este experimento evalúa la red de primitivas enrutada (`write_verilog -mode timesim` + `write_sdf`) del SoC de producción [`afib_real_e2e`](../afib_real_e2e/README.md) (`NEORV32 + AFib 32×2 + +Vec DMEM + Xcfu dot4`, `xc7a100tcsg324-1 @ 100 MHz`) usando el top dedicado [`xlr8ml_nexys_top_rstsync.vhd`](xlr8ml_nexys_top_rstsync.vhd) (**`xpm_cdc_async_rst` con `DEST_SYNC_FF => 4`**), sin alterar el top compartido por experimentos anteriores.

> **Alcance honesto de la evidencia:** los archivos temporales pesados (`xlr8ml-timesim.v`, `*.sdf`) viven únicamente en `%TEMP%` y **no** se guardan en el repositorio. En [`results/`](results/) quedan los reportes STA/utilización/CDC y los registros (`behav_control.log`, `timesim_func.log`, `timesim_max.log`, `timesim_min.log`, `summary.csv`). La validación física en la Digilent Nexys A7-100T sigue pendiente.

## 1. Cierre estático posruteo (STA + CDC) con `xpm_cdc_async_rst` y `-flatten_hierarchy full`

Según [`results/utilization-routed.rpt`](results/utilization-routed.rpt), [`results/timing-routed.rpt`](results/timing-routed.rpt) y [`results/cdc-routed.rpt`](results/cdc-routed.rpt):

| Métrica | Valor | Detalle |
|---|---:|---|
| **Slice LUTs** | `11.463` (`18,08 %`) | `11.419` lógica + `44` memoria (`24` LUTRAM, `20` SRL) |
| **Slice Registers (FF)** | `8.990` (`7,09 %`) | `0` latches |
| **Block RAM Tiles** | `22,5` (`16,67 %`) | `22 RAMB36 + 1 RAMB18` *(IMEM recortada a `4 RAMB36` por el binario pequeño de prueba)* |
| **DSPs (`DSP48E1`)** | `84` (`35,00 %`) | `AFib 32×2`, `PIPE_DSP=1` |
| **`WNS` (setup)** | **`+0,174 ns`** | `TNS = 0,000 ns` (`0 / 27.588` endpoints) |
| **`WHS` (hold)** | **`+0,090 ns`** | `THS = 0,000 ns` (`0 / 27.588` endpoints) |
| **`WPWS` (pulse width)** | **`+3,750 ns`** | `TPWS = 0,000 ns` (`0 / 9.185` endpoints) |
| **Auditoría CDC (`report_cdc`)** | **`All paths are Safely Timed.`** | `0` violaciones o advertencias CDC |

## 2. Resultados de simulación: RTL conductual vs. gate-level posruteo vs. diagnóstico SDF

| Corrida | Motor / Esquina | Warnings | Salida UART0 (`5 Mbaud`) | Resultado |
|---|---|---:|---|---|
| [`behav_control.log`](results/behav_control.log) | RTL conductual (ideal) | `0` | `SDF_RES,err=0,vh=fac4e471,ch=8f9824ab` + `END_SDF_VAL_OK!` | **`PASS` (`237.645,0 ns`)** |
| [`timesim_func.log`](results/timesim_func.log) | **Netlist enrutado (`--notimingchecks`, sin SDF)** | **`0`** | `SDF_RES,err=0,vh=fac4e471,ch=8f9824ab` + `END_SDF_VAL_OK!` | **`PASS` (`237.665,1 ns` — `+20 ns` exactos = 2 FF extra de `xpm_cdc_async_rst`)** |
| [`timesim_max.log`](results/timesim_max.log) *(corrida previa)* | SDF `-maxdelay` *(96 líneas `ipb` parcheadas)* | `1.739` | `105` chars limpios: `Store access fault MTVAL=0xF0000118` | Artefacto XSim (`INTERCONNECT = 0 ps`) |
| [`timesim_min.log`](results/timesim_min.log) *(corrida previa)* | SDF `-mindelay` *(96 líneas `ipb` parcheadas)* | `6.603` | Idéntica (`105` chars, `1.050` bits) | Artefacto XSim (`INTERCONNECT = 0 ps`) |

## 3. Diagnóstico cuantitativo definitivo del fallo SDF en **Vivado XSim 2024.2**

Incluso con **`xpm_cdc_async_rst (DEST_SYNC_FF => 4)`**, **`-flatten_hierarchy full`**, esquinas verdaderas `write_sdf -process_corner slow/fast`, `--transport_int_delays --pulse_r 0 --pulse_int_r 0 --pulse_e 0 --pulse_int_e 0` y compilando `xlr8ml-timesim.v` con **`xvlog` estándar** (sin `-sv`), el diagnóstico de `1 µs` produjo exactamente `recrem = 18`, `RAMD32/RAMS32 = 576`, `RAMB36 = 3`:

- **Prueba matemática de que XSim 2024.2 descarta `(INTERCONNECT ...)` sobre nombres escapados/jerárquicos a `0 ps`:**
  - En `timesim_max`, el flanco de reloj llega al FF en **`548.601 ps`** = `545.000 ps` (flanco) + `1.482 ps` (`IBUF`) + **`2.025 ps`** (`clk_0_IBUF_inst -> clk_0_IBUF_BUFG_inst`, *sin* `/`) + `96 ps` (`BUFG`) + **`0 ps`** (`BUFG -> FF`, aunque el SDF sí contiene `~1.730 ps`).
  - `WADR0` de `RAMD32` (`ipb_inst`) cambia en **`548.963 ps`** = `548.601 ps` + **`362 ps`** (exactamente el retardo interno `C → Q` de `FDRE`) + **`0 ps`** de interconexión (aunque el SDF sí contiene **`1.302 ps`** en esa red), disparando `362 ps < 538 ps`.
  - Del mismo modo, el SDF contiene **`2.730 ps`** en `packed_c[510]_i_1/O -> FSM_onehot_state_reg[0]/PRE`, pero XSim lo evalúa como **`0 ps`**, disparando `$recrem` artificiales (`303 ps < 389 ps`) que envenenaban `xbus2axi4_bridge` y causaban el `SLVERR` en `0xF0000118`.
- **Conclusión técnica:** la combinación de **STA posruteo limpio (`WNS = +0,174 ns`, `WHS = +0,090 ns`, `0` endpoints fallidos)** + **`report_cdc` limpio (`All paths are Safely Timed.`)** + **simulación funcional posruteo del netlist de primitivas (`timesim_func.log`: `PASS` bit-exacto)** valida correctamente la implementación en Vivado 2024.2 sin depender del bug de `INTERCONNECT` de XSim (el cual requeriría un simulador comercial como Questa/VCS para SDF completo). Nota: con `--nospecify`, `simprims_ver` deja `notifier = 1'bx` en `FDCE`; la bandera correcta sin SDF es `--notimingchecks`.

## Archivos y reproducción
- [`xlr8ml_nexys_top_rstsync.vhd`](xlr8ml_nexys_top_rstsync.vhd) · [`build.tcl`](build.tcl) · [`run.ps1`](run.ps1) · [`xlr8ml_sdf_tb.sv`](xlr8ml_sdf_tb.sv) · [`firmware/sdf_val_main.c`](firmware/sdf_val_main.c)
- [`results/summary.csv`](results/summary.csv) · [`results/timing-routed.rpt`](results/timing-routed.rpt) · [`results/utilization-routed.rpt`](results/utilization-routed.rpt) · [`results/cdc-routed.rpt`](results/cdc-routed.rpt)
- [`results/behav_control.log`](results/behav_control.log) · [`results/timesim_func.log`](results/timesim_func.log) · [`results/timesim_max.log`](results/timesim_max.log) · [`results/timesim_min.log`](results/timesim_min.log)
