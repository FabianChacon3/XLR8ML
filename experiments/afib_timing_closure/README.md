# `afib_timing_closure` — Cierre de Timing, Robustez de Hold e Histogramas de Slacks

Experimento **100 % aislado** que diagnostica la ruta crítica real de `afib_high_util` (Nivel A + `Xcfu dot4`), aplica correcciones RTL sin cambiar la latencia (`103.732` ciclos idénticos), endurece **Hold** frente a desfase de datos/reloj y documenta los **histogramas completos de Setup y Hold Slack** antes y después (`N ≈ 26.400` endpoints `sys_clk_pin`).

## Diagnóstico de `impl-before` (ruta crítica original)

| Familia de ruta crítica | Slack (`WNS`/`WHS`) | Niveles | Causa raíz |
| :--- | :---: | :---: | :--- |
| `stored_data_reg → vd_running_cycles_reg/R` | **`+0,036 ns`** | `14` | Doble `ceil(/2)` encadenado + suma/comparación `integer` de 32 bits en `REG_VDMEM_CTRL` alimentando directamente `/R` |
| `stored_data_reg → vd_pa_words_to_read_reg` | `+0,054 ns` | `17` | Misma cadena de 6 `CARRY4` en `REG_VDMEM_CTRL` |
| `cfg_len_in_reg → at_w_rem / at_w_addr / at_w_wr_idx` | `+0,135 – 0,225 ns` | `13` | `len_out_v → total_out_words_v` + comparación `integer` de 32 bits en `REG_LAYER_START` |
| `FSM_sequential_state_reg → win1_reg` | `+0,184 ns` | `1` | *High fanout* sobre los 672 FFs de `win1` |
| `requantizer_3/exponent_0_reg → left_shift_1_reg` | **`+0,014 ns` (Hold)** | `0` | Ruta FF-a-FF corta con *clock skew* `+0,266 ns` (`9` endpoints `< 0,05 ns`, `53` `< 0,10 ns`) |

## Cambios aplicados (`impl-after`, 0 ciclos de latencia agregada)

1. **RTL ([xlr8ml_axi_conv1d_target.vhd](xlr8ml_axi_conv1d_target.vhd)):**
   - Reemplazo de `ceil(ceil(n/2)/2)` por la identidad exacta `ceil(n/4)` (`shift_right(n + 3, 2)`) en `REG_VDMEM_CTRL` (`0x12c`) y `REG_LAYER_START` (`0x018`).
   - Comparaciones de límites `<= 16384` en `unsigned(15 downto 0)` en lugar de `integer` de 32 bits.
   - Desacoplo del reset de `vd_running_cycles` respecto a la decodificación AXI (`else vd_running_cycles <= (others => '0');` cuando `vd_busy = '0'`).
2. **XDC ([nexys_timed.xdc](nexys_timed.xdc)):**
   - Restricciones explícitas para pines asíncronos externos (`resetn_0`, `uart0_rxd_i_0`, `uart0_txd_o_0`), eliminando los `3` *warnings* `TIMING-18`.
3. **Flujo P&R ([build.tcl](build.tcl)):**
   - `opt_design -directive Explore`, `place_design -directive Explore`, `phys_opt_design -directive AggressiveExplore`.
   - ***Guardband* de Hold `+60 ps`** (`set_clock_uncertainty -hold 0.060`) durante `route_design -directive Explore` (`guarded_hold = +0,044 ns`), restaurado a `0,000 ns` para *signoff*.

## Comparativa cuantitativa: Antes vs. Después (`results/timing_summary_comparison.csv`)

| Métrica (`xc7a100tcsg324-1` @ 100 MHz) | `impl-before` | `impl-after` | Mejora |
| :--- | :---: | :---: | :---: |
| **Endpoints síncronos `sys_clk_pin`** | `26.431` | `26.387` | — |
| **Setup `WNS` (peor ruta)** | `+0,036 ns` | **`+0,157 ns`** | **`4,36×`** |
| **`F_max` estimada** | `100,36 MHz` | **`101,60 MHz`** | `+1,24 MHz` |
| **Setup percentil `p0,1`** | `+0,141 ns` | **`+0,374 ns`** | **`2,65×`** |
| **Endpoints Setup `< 0,50 ns`** | `195` | **`74`** | **`−62,1 %`** |
| **Profundidad lógica máxima** | `17` niveles | **`14` niveles** | `−3` niveles |
| **Hold `WHS` (robustez al desfase)** | `+0,014 ns` | **`+0,104 ns`** | **`7,43×`** |
| **Endpoints Hold `< 0,050 ns`** | `9` | **`0`** | **`−100 %`** |
| **Endpoints Hold `< 0,100 ns`** | `53` | **`0`** | **`−100 %`** |
| **Warnings `TIMING-18`** | `3` | **`0`** | **`−100 %`** |
| **Recursos (LUT / FF / BRAM / DSP)** | `10.382 / 8.937 / 22,5 / 84` | `10.688 / 8.940 / 22,5 / 84` | `+2,9 %` LUT / `+0,03 %` FF |
| **Nueva ruta crítica #1 Setup** | `stored_data → vd_running_cycles/R` | `stride2_r → w_reg_reg[1][7]_rep` (`9` lvl) | Movida fuera de AXI decode |

## Verificación funcional y de calidad
- **`sim-after` (XSim):** **`PASS` bit-exacto e idéntico en ciclos** — `total_cycles = 103.732`, `logits = [46, 1, 1]`, `hash_final = 7bed1c03`, `dense_parity_errors = 0`, `cfu_vectors = 8`, `RTL_R/W = 3711 / 405`.
- **`lint-after`:** `0` errores (`415` mensajes benignos, idéntico al baseline).
- **DRC `impl-after`:** `0` errores.
- **Bitstream endurecido:** `results/impl-after/xlr8ml-high-util-timed.bit`.

## Artefactos
- `results/slack_histograms_before_after.png` (panel 2×2: Setup completo, zoom cola crítica, Hold `< 0,6 ns` y profundidad lógica vs. Slack).
- `results/timing_summary_comparison.csv`
- `results/impl-before/{setup_slacks,hold_slacks}.csv`, `results/impl-before/top30-{setup,hold}.rpt`
- `results/impl-after/{setup_slacks,hold_slacks}.csv`, `results/impl-after/top30-{setup,hold}.rpt`

## Alcance de evidencia
Resultados de simulación conductual XSim y análisis estático de timing pos-routing (`Slow/Fast Process Corners`) en Vivado 2024.2. Pendientes: validación física en la Digilent Nexys A7-100T y reporte `.saif` de potencia.
