# `afib_high_util` — Nivel A: Alta Utilización de Roofline en `Conv1D` (Aislado)

Experimento **100 % aislado** que eleva la utilización del techo Roofline DMEM (`12,11 GOP/s` @ `30,28 OP/B`, `32 bits @ 100 MHz`) **sin cambiar reloj, ancho de bus DMEM ni la ISA base de `NEORV32`**, y sin modificar ningún archivo previo del repositorio.

## Mejoras arquitectónicas implementadas (Nivel A)

1. **A1 — `PRELOAD` por palabra + doble banco `win0/win1` + transición sin *stall* (`conv1d_sliding_tile_fast.sv`):**
   - `C_in = 1`: carga 4 muestras/ciclo desde `act_ram` (`32 bits`).
   - `C_in = 2`, `K ≥ 2`: carga 2 pasos temporales × ambos canales (`ic=0, 1`) por ciclo en bancos duales `win0`/`win1` y encadena `ic=0 → ic=1` dentro de `RUN` con **0 ciclos de *stall***.
   - *Fallback* automático al `PRELOAD` byte a byte original para `C_in ≥ 4` o `K = 1`.
2. **A2 — Recuantización paralela `4×` + *ping-pong* entre tiles (`xlr8ml_axi_conv1d_target.vhd`):**
   - 4 instancias de `xlr8ml_vww_requant` en *lockstep* (`+12 DSP48E1`): `75 → 27` ciclos por tile (`35.492 → 13.076` ciclos en 19 capas, **`2,71×`**).
   - *Ping-pong* con interbloqueos seguros (`core_start_pending` espera `packing='0'`; `core_done_pending` espera `spad_writing='0'`): oculta **`16.309` ciclos** (`55.408` suma serial → **`39.099` ciclos** *wall-clock* real).
3. **A3 — DMA de pesos desde DMEM (`REG_SPAD_W = 0x01c`, bit 3 de `REG_LAYER_START = 0x0f`):**
   - Carga los pesos de las 19 capas directamente desde Puerto B de `shared_dmem` en solo **`315` ciclos** totales, eliminando `296` escrituras MMIO de pesos (`−277` escrituras netas tras las `19` de `REG_SPAD_W`: `682 → 405`).

## Resultados verificados (XSim + Lint + P&R Vivado 2024.2 @ 100 MHz)

**Paridad bit-exacta en todas las variantes:** `logits = [46, 1, 1]`, `hash_final = 7bed1c03`, `dense_parity_errors = 0`, `cfu_vectors = 8` (en `high_util_cfu`), `layers = 19`, `tiles = 467`.

### Escalera causal E2E (`CNN1`, `results/ablation_summary.csv`)

| Variante | Ciclos E2E | Latencia | *Speedup* vs C puro | *Speedup* vs Var C | MMIO `R/W` | LUT / FF / BRAM / DSP | `WNS / WHS` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| C puro (`NEORV32 -O3`) | `20.792.081` | `207,92 ms` | `1,00×` | `0,014×` | `0 / 0` | — | — |
| Var A (`+Vec` CPU) | `2.736.133` | `27,36 ms` | `7,60×` | `0,106×` | `5.521 / 953` | — | — |
| Var B (`+Vec` MMIO) | `726.437` | `7,26 ms` | `28,62×` | `0,400×` | `15.267 / 14.386` | — | — |
| Var C (`+Vec` DMEM) | `290.621` | `2,91 ms` | `71,54×` | `1,000×` | `7.355 / 1.130` | `7.567 / 7.550 / 22,5 / 72` | `+0,069 / +0,027 ns` |
| `C + AutoTile` (sin CFU) | `252.907` | `2,53 ms` | `82,21×` | `1,149×` | `7.148 / 682` | — | — |
| `C + AutoTile + Xcfu dot4` | `184.802` | `1,85 ms` | `112,51×` | `1,573×` | `7.148 / 682` | `8.037 / 7.673 / 22,5 / 72` | `+0,138 / +0,035 ns` |
| **`C + Nivel A` (sin CFU)** | **`170.623`** | **`1,71 ms`** | **`121,86×`** | **`1,703×`** | **`3.711 / 405`** | — | — |
| **`C + Nivel A + Xcfu dot4`** | **`103.732`** | **`1,04 ms`** | **`200,44×`** | **`2,802×`** | **`3.711 / 405`** | **`10.382 / 8.937 / 22,5 / 84`** | **`+0,036 / +0,014 ns`** |

### Progreso en el Roofline (`Conv1D`, techo DMEM = `12,11 GOP/s` @ `30,28 OP/B`)

| Etapa `Conv1D` (19 capas) | Ciclos | `GOP/s` | `%` del techo DMEM |
| :--- | :---: | :---: | :---: |
| Per-tile (`467` despachos CPU) | `181.245` | `1,01` | `8,4 %` |
| Auto-Tile (`19` despachos RTL) | `143.528` | `1,28` | `10,6 %` |
| **Nivel A E2E residual\*** | **`50.712`** | **`3,62`** | **`29,9 %`** |
| **Nivel A RTL (`autotile_cyc`, *ping-pong*)** | **`39.099`** | **`4,70`** | **`38,8 %`** |
| **Nivel A MAC core (`compute_cyc`)** | **`27.195`** | **`6,76`** | **`55,8 %`** |

\* `total_cycles − rtl_vd_total_cycles − dense_cfu_cycles = 103.732 − 38.151 − 14.869 = 50.712` cyc (incluye todo el *overhead* CPU de la red completa).

### Signoff de implementación (`impl-high-util-cfu`)
- **Recursos (`xc7a100tcsg324-1`):** `10.382` LUT (`16,38 %`), `8.937` FF (`7,05 %`), `22,5` BRAM (`16,67 %`), `84` DSP48E1 (`35,00 %`).
- **Timing @ `100 MHz`:** `WNS = +0,036 ns`, `TNS = 0,000 ns` (`0 / 27.480` fallos), `WHS = +0,014 ns`, `THS = 0,000 ns`, `WPWS = +3,750 ns`.
- **Lint / DRC:** `0` errores de lint (`415` mensajes benignos), `0` errores DRC, solo `3` *warnings* `TIMING-18` (E/S sin delay externo).
- **Bitstream:** `results/impl-high-util-cfu/xlr8ml-high-util-cfu.bit`.

## Artefactos
- `results/ablation_summary.csv`
- `results/roofline_high_util.png`
- `results/ablation_e2e_and_conv1d.png`

## Alcance de evidencia
Resultados validados en **simulación conductual XSim** y **análisis estático pos-routing Vivado 2024.2**. Siguen pendientes: medición física en la tarjeta **Digilent Nexys A7-100T** y estimación de potencia posimplementación con `.saif` de `high_util_cfu`.
