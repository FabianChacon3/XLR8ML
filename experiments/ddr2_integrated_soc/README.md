# Integración dual-clock posruteo: `NEORV32 + AFib v2 (100 MHz)` ↔ `XPM CDC` ↔ `DDR2 MIG + Burst DMA (81,25 MHz)`

Este experimento cierra la brecha de integración completa del subsistema DDR2 que había quedado como suma orientativa (`12.356 LUT`) en [`ddr2_burst_dma`](../ddr2_burst_dma/README.md). Conecta el SoC de producción actualizado (`AFib v2`, `PRELOAD_FAST v2` multicanal + Auto-Tile) corriendo a **`100 MHz`** con el controlador **MIG 7 Series (`MT47H64M16HR`, 128 MiB DDR2)** y el motor **Burst DMA** corriendo en `ui_clk = 81,25 MHz`, mediante un puente asíncrono **XPM CDC** (`3 × xpm_fifo_async` + `xpm_cdc_single`) y sincronización de reset (`xpm_cdc_async_rst`).

> **Alcance de la evidencia:**
> - **P&R estático posruteo en Vivado 2024.2 (`xc7a100tcsg324-1`):** cierre de temporización completo (`WNS = +0,177 ns`, `WHS = +0,032 ns`, `0` advertencias críticas, `0` errores) y auditoría `report_cdc`.
> - **Simulación conductual dual-clock en Vivado XSim 2024.2:** calibración completa de MIG con el modelo Micron DDR2, precarga de pesos y verificación bit-exacta del streaming multicapa con **doble búfer (*ping-pong*)** cruzando el puente CDC.
> - **Pendiente:** validación física en la Digilent Nexys A7-100T (los puertos externos `gpio_o[31:0]` y `mode_i[1]` no tienen `LOC`/`IOSTANDARD` de placa asignados todavía en `nexys_ddr2_soc.xdc`, lo que dispara `NSTD-1`/`UCIO-1` únicamente como chequeo previo a *bitstream*).

![Resumen de área posruteo y streaming dual-clock DDR2](results/ddr2_integrated_summary.png)

---

## 1. Arquitectura integrada (`xlr8ml_ddr2_soc_top.sv`)

- **Generación de reloj:** un único oscilador de `100 MHz` (pin `E3`) alimenta un `MMCME2_BASE` que genera `clk_100` (`100 MHz`, dominio CPU/`AFib v2` + `sys_clk_i` del MIG) y `clk_200` (`200 MHz`, `clk_ref_i` del MIG).
- **Puente CDC ([`ddr2_axi_cdc_bridge.sv`](ddr2_axi_cdc_bridge.sv)):**
  - `u_req_fifo` (`80 b × 16`, distribuida, `clk_100 → ui_clk`): solicitudes AXI4-Lite hacia `ddr2_burst_mmio`.
  - `u_rsp_fifo` (`35 b × 16`, distribuida, `ui_clk → clk_100`): respuestas `B`/`R` hacia NEORV32.
  - `u_dmem_fifo` (`46 b × 32`, distribuida, `ui_clk → clk_100`): flujo directo DDR2 → puerto B de `DMEM` compartida (arbitrado contra `cpu_spad_busy` para dar prioridad a `Conv1D`/`+Vec`).
  - `u_calib_sync` (`xpm_cdc_single`, `2 FF`): `init_calib_complete` de `ui_clk` a `clk_100`.
  - `u_cpu_rst_sync` (`xpm_cdc_async_rst`, `2 FF`): sincroniza `sys_resetn & mmcm_locked` al dominio `clk_100`.
- **Pre-registro de `REG_SHAPE` en [`xlr8ml_axi_conv1d_target_v2.vhd`](../afib_multichannel_autotile/xlr8ml_axi_conv1d_target_v2.vhd):** al escribir `0x00c`, se pre-registran `cfg_len_out_r`, `cfg_total_out_words_r`, `cfg_total_in_words_r` y `cfg_w_words_r`, rompiendo la cadena combinacional de `14` niveles hacia `at_w_wr_idx_reg[1]/R` sin añadir ciclos de latencia (llevando el `WNS` de `−0,166 ns` a **`+0,177 ns`**).

---

## 2. Área posruteo real vs suma orientativa previa (`xc7a100tcsg324-1`)

| Bloque / Métrica | LUT | FF | BRAM36 eq. | DSP48E1 | `%` LUT Artix-7 |
|---|---:|---:|---:|---:|---:|
| Suma orientativa previa (`AFib v1 + subsistema`) | `12.356` | `12.215` | `24,5` | `72` | `19,49 %` |
| `u_soc` (`xlr8ml_nexys_top` + `AFib v2` + `NEORV32`) | `14.428` | `11.661` | `26,5` | `84` | `22,76 %` |
| `u_ddr2` (`MIG 4.677 LUT` + `DMA 411 LUT`) | `5.089` | `4.847` | `2,0` | `0` | `8,03 %` |
| `u_cdc` (`3 × xpm_fifo_async` + `xpm_cdc_single`) | `521` | `846` | `0,0` | `0` | `0,82 %` |
| `u_cpu_rst_sync` (`xpm_cdc_async_rst`) | `1` | `2` | `0,0` | `0` | `<0,01 %` |
| **Total real enrutado (`xlr8ml_ddr2_soc_top`)** | **`20.034`** | **`17.356`** | **`28,5`** | **`84`** | **`31,60 %`** |

> La suma orientativa previa (`12.356 LUT`) subestimaba en **`~7.678 LUT`** el sistema integrado real con `AFib v2` (`PRELOAD_FAST v2` multicanal + Auto-Tile) y el puente CDC; aun así, **`68,4 %` de las LUT**, **`78,9 %` de la BRAM** y **`65,0 %` de los DSP** de la Artix-7 permanecen libres.

### Cierre de temporización ([`results/impl/timing-routed.rpt`](results/impl/timing-routed.rpt))

| Métrica | Valor | Estado |
|---|---:|---|
| `WNS` (setup global) | **`+0,177 ns`** (`TNS = 0,000 ns`, `0 / 50.822` endpoints) | **MET** |
| `WHS` (hold global) | **`+0,032 ns`** (`THS = 0,000 ns`, `0 / 50.820` endpoints) | **MET** |
| `WPWS` (pulse width) | **`+0,206 ns`** (`TPWS = 0,000 ns`, `0 / 18.875` endpoints) | **MET** |

### Auditoría CDC ([`results/impl/cdc-routed.rpt`](results/impl/cdc-routed.rpt))

| Par de relojes | `CDC-1` / `CDC-13` (Crítico) | `CDC-15` (Warning) | `CDC-8` (Warning) | `CDC-3` / `CDC-9` (Info) | Lectura |
|---|---:|---:|---:|---:|---|
| `clk_pll_i (81,25 MHz) ↔ clk_100_raw (100 MHz)` | **`0`** | `81 + 80 = 161` | `0` | `4 + 3 = 7` | **Limpio** (`CDC-15` esperados en RAM distribuida de `xpm_fifo_async`) |
| `input port clock → clk_100_raw` | **`2`** *(antes `728`)* | `0` | `0` | `1` | `xpm_cdc_async_rst` eliminó `726/728`; solo quedan `mode_i[1]` y `uart0_rxd_i` (*false path*) |
| `input port clock → clk_200_raw / clk_pll_i` | `0` | `0` | `2` | `0` | Sincronizadores internos del MIG |
| `mem_refclk / clk_pll_i → clk_pll_i / clk_200_raw` | `0` | `0` | `0` | `3` | Internos del MIG |

---

## 3. Simulación dual-clock de streaming multicapa con doble búfer (`results/sim/simulation.log`)

Carga evaluada ([`firmware/ddr2_doublebuf_main.c`](firmware/ddr2_doublebuf_main.c) + [`tb_ddr2_doublebuf.sv`](tb_ddr2_doublebuf.sv)): `3` capas consecutivas `Conv1D(L=16, C_in=16 → C_out=16, K=16)` con **`3 × 4.096 B` de pesos** + `256 B` de entrada alojados en DDR2 (modelo Micron), usando dos búferes *ping-pong* `w_buf[0/1]` en DMEM.

| Métrica | Valor (ciclos @ `100 MHz`) | Notas |
|---|---:|---|
| Carga inicial entrada (`256 B`, DDR2 → DMEM directo) | `327` (`3,27 µs`) | `DDR2_DBL_STAGE=IN_DMA_OK` |
| Modo secuencial (`DMA k → Conv k`, 3 capas) | **`35.115`** (`351,15 µs`) | `dma=7.568`, `conv=16.914` |
| Modo doble búfer (*ping-pong* DMA `k+1` ‖ Conv `k`) | **`30.362`** (`303,62 µs`) | **`−4.753` ciclos (`−13,54 %`, `1,16×`)** |
| `dma_busy_cyc` total (HW monitor) | `24.743` | Incluye precarga + entrada + `6 × 4 KiB` |
| `conv_busy_cyc` total (HW monitor) | `7.296` | `6 × 1.216` ciclos con Port B activo |
| **`overlap_cyc` (DMA y Conv1D simultáneos)** | **`2.272`** | `2 × 1.136` ciclos de solapamiento real entre `81,25` y `100 MHz` |
| Paridad bit-exacta (`hash_seq == hash_dbl`) | **`PASS` (`gpio=0x80000001`)** | `DDR2_DBL_PASS=1` |

> **Nota menor de formato UART:** `neorv32_uart0_printf` no soporta el modificador de ancho `%08x`, por lo que imprimió literal `0x%08x` y mostró `hash` como entero decimal con signo (`-1475823267` = `0xa808b95d`); la comparación `match = (h_seq == h_dbl)` ocurrió en C y quedó verificada por `gpio=0x80000001` y `DDR2_DBL_PASS=1`.

---

## 4. Reproducción

```powershell
# 1. Implementación posruteo + CDC + DRC (100 MHz <-> 81,25 MHz)
.\experiments\ddr2_integrated_soc\run.ps1 -Mode impl

# 2. Simulación dual-clock con doble búfer (MIG Micron + XPM CDC)
.\experiments\ddr2_integrated_soc\run.ps1 -Mode sim -Runtime 5ms

# 3. Regenerar figura comparativa
python .\experiments\ddr2_integrated_soc\plot_summary.py
```
