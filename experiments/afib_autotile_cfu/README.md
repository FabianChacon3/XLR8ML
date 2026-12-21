# `afib_autotile_cfu`: Auto-Tiling por capa estilo HWPE + `Xcfu dot4` en `AFib CNN1`

Experimento aislado sobre `AFib CNN1` (`AFib-MaxEff32`, scratchpad `32×2`, `PIPE_DSP=1`, `AFIB_VEC_EN=true`, `100 MHz`, `xc7a100tcsg324-1`, Vivado/Vitis 2024.2, semilla `0x20261201`). **Ningún archivo existente del repositorio fue modificado.**

> **Alcance de la evidencia:** los ciclos, transacciones AXI y paridades bit a bit provienen de simulación conductual **Vivado XSim 2024.2 @ 100 MHz**. La ocupación, temporización, DRC y metodología provienen de síntesis, ubicación y enrutado (**P&R**) estático en **Vivado 2024.2** sobre `xc7a100tcsg324-1`. **No existe validación física en placa Nexys A7-100T** (queda pendiente al disponer de la tarjeta).

---

## 1. Arquitectura Auto-Tile de 2 etapas (inspirada en PULP `hwpe-stream`)

Para eliminar el despacho manual de **467 teselas** por la CPU (el principal cuello restante dentro de `Conv1D`), se añadió un generador de teselas por capa directamente en [`xlr8ml_axi_conv1d_target.vhd`](xlr8ml_axi_conv1d_target.vhd) activado por el registro `REG_LAYER_START` (`offset = 0x018`), manteniendo 100 % retrocompatibilidad con `REG_START` (`0x000`) y con `+Vec` DMEM (`0x120–0x130`).

### FSM pipelineada (`AT_IDLE → AT_CALC → AT_LAUNCH → AT_WAIT_TILE`)
La primera implementación en 1 sola etapa (`AT_CALC`) concentró 19 niveles lógicos (`CARRY4=8, LUT=11`) en la ruta `at_out_pos_reg[4] → core_start_reg/D` y falló el cierre a `100 MHz` (`WNS = −1,639 ns`, `106` endpoints). Precomputando `at_end_offset_r` al aceptar la capa y dividiendo `AT_CALC` en **2 etapas registradas**:
- **`REG_LAYER_START` (`0x018`):** valida direcciones/bounds contra `16.384` palabras usando registros ya latcheados (`cfg_len_in`, `cfg_cin_log2`, `cfg_stride2`, `spad_input_next`, `spad_output_next`) y registra `at_end_offset_r`.
- **`AT_CALC` (etapa 1):** suma de índice de fin de ventana con clamp a `cfg_len_in` (`at_need_end_r`) y cálculo de `at_valid_r = min(at_len_out - at_out_pos, AFIB_LANES)`.
- **`AT_LAUNCH` (etapa 2):** calcula `need_words`, `in_words` y lanza `spad_inputs`, `spad_outputs`, `core_out_pos` y `core_start` (sin divisores ni multiplicadores).
- **`AT_WAIT_TILE`:** al terminar `spad_writing`, avanza `at_out_pos += AFIB_LANES` hasta completar la capa; solo entonces pone `operation_active = '0'` y `done_sticky = '1'`.

**Resultado del split:** `+1` ciclo/tesela (`+467` ciclos exactos en RTL, `+525` E2E incluyendo alineación de polling = `+0,28 %`) y **cierre limpio a 100 MHz (`WNS = +0,138 ns`, `WHS = +0,035 ns`)** con apenas **`+68 LUT` y `+44 FF`** sobre `impl-dmem-cfu`.

---

## 2. Ablación causal completa (ventana limpia sin RNG sintético)

Fuente: [`results/ablation_summary.csv`](results/ablation_summary.csv). Todas las variantes verifican paridad exacta contra el oráculo Python (`logits = [46, 1, 1]`, `hash_final = 7bed1c03`).

| Variante | E2E `CNN1` (ciclos) | Latencia @ 100 MHz | Acel. vs C puro | Acel. vs Var C | `RTL_R / RTL_W` | LUT / FF / BRAM / DSP | WNS / WHS (ns) |
|---|---:|---:|---:|---:|---|---:|---|
| `C puro` (NEORV32 `-O3`) | `20.792.081` | `207,92 ms` | `1,00×` | `0,014×` | `0 / 0` | — | — |
| `A`: Conv1D SPAD + Vec CPU | `2.736.133` | `27,36 ms` | `7,60×` | `0,106×` | `5.521 / 953` | — | — |
| `B`: Conv1D SPAD + Vec MMIO | `726.437` | `7,26 ms` | `28,62×` | `0,400×` | `15.267 / 14.386` | — | — |
| `C`: Conv1D SPAD + Vec DMEM | `290.621` | `2,91 ms` | `71,54×` | `1,000×` | `7.355 / 1.130` | `7.567` / `7.550` / `22,5` / `72` | `+0,069` / `+0,027` |
| `C + diag` (`dmem_baseline`, `jal`) | `290.624` | `2,91 ms` | `71,54×` | `1,000×` | `7.355 / 1.130` | *(mismo RTL)* | — |
| `C + Xcfu dot4` *(con `divu`*)* | `243.242` | `2,43 ms` | `85,48×` | `1,195×` | `7.355 / 1.130` | `7.969` / `7.629` / `22,5` / `72` | `+0,220` / `+0,035` |
| **`C + AutoTile` (sin CFU)** | **`252.907`** | **`2,53 ms`** | **`82,21×`** | **`1,149×`** | **`7.148 / 682`** | — | — |
| **`C + AutoTile + Xcfu dot4`** | **`184.802`** | **`1,85 ms`** | **`112,51×`** | **`1,573×`** | **`7.148 / 682`** | **`8.037` / `7.673` / `22,5` / `72`** | **`+0,138` / `+0,035`** |

*\*En `sim-dmem-cfu` (sin Auto-Tile), la heurística IPA-CP de GCC 13.3.0 emitió un `divu` dentro de `conv1d_hw_min` (~`+21k` ciclos). Al usar Auto-Tile RTL ese bucle desaparece por completo.*

### Diagnóstico exacto RTL de `autotile_cfu` (`AFIB_RTL_DIAG`)
- **`layers = 19`**, **`tiles = 467`**, **`RTL_W = 682`** (`−448` escrituras MMIO, `−39,6 %`).
- **`autotile_cycles_o = 111.245`** ciclos exactos en hardware (`60,2 %` del E2E total `184.802`):
  - `compute_cycles_o = 59.063` (MAC puro, `32,0 %` del E2E)
  - `requant_cycles_o = 35.492` (requantización serial, `19,2 %` del E2E)
  - `spad_in_cycles_o = 7.635` (`4,1 %` del E2E)
  - `spad_out_cycles_o = 7.187` (`3,9 %` del E2E)
  - **Overhead interno total de la FSM Auto-Tile en las 19 capas / 467 teselas:** solo **`1.868` ciclos (`4,0` ciclos/tesela = `1,0 %` del E2E)**.
- **`Dense(1026→3)`:** `83.448` ciclos en C → **`14.869` ciclos con `Xcfu dot4`** (`5,61×`, `−82,2 %`, `0` errores de paridad, `8/8` vectores CFU, `8,0 %` del E2E).
- **`+Vec` DMEM (35 ops):** `~38.151` ciclos núcleo RTL (`20,6 %` del E2E).
- **Residual de `setup` por capa, `polling` y orquestación CPU:** `~20.537` ciclos (`11,1 %` del E2E).
- **Aditividad:** frente a `dmem_baseline` (`290.624`), `AutoTile` ahorra **`37.717`** ciclos y `Xcfu dot4` ahorra **`68.579`** ciclos; la combinación ahorra **`105.822` ciclos (`−36,41 %`)**.

---

## 3. Roofline empírico actualizado y gráficas de ablación

![Roofline empírico actualizado con Auto-Tile + Xcfu dot4](results/roofline_autotile.png)

![Escalera de ablación E2E e impacto dentro de Conv1D](results/ablation_e2e_and_conv1d.png)

- **`Conv1D` (`30,28 OP/B`):** sube de **`1,014 GOP/s`** (`per-tile`, `467` despachos) a **`1,280 GOP/s`** (`Auto-Tile`, `19` despachos, **`+26,3 %`**), acercándose al límite de su núcleo MAC (`3,111 GOP/s`). El control/setup/polling estimado sobre `181.245` ciclos cae de `71.868` a `34.151` ciclos (**`−52,5 %`**).
- **`Dense(1026→3)` (`1,50 OP/B`):** salta de `0,0074` a **`0,0414 GOP/s`** (`5,61×`) usando el puerto A de DMEM + `Xcfu dot4` sin DSPs adicionales.
- **`+Vec` (`0,76 OP/B`):** permanece en `46,0 %` E2E / `60,5 %` RTL del techo físico de DMEM (`400 MB/s`).

---

## 4. Implementación posruteo en Vivado 2024.2 (`xc7a100tcsg324-1` @ 100 MHz)

| Métrica | `dmem-impl` (Var C) | `impl-dmem-cfu` (+`Xcfu`) | **`impl-autotile-cfu` (Final)** | Delta vs Var C |
|---|---:|---:|---:|---:|
| **Slice LUTs** | `7.567` (11,94 %) | `7.969` (12,57 %) | **`8.037` (12,68 %)** | **`+470` (`+6,2 %`)** |
| **Slice Registers (FF / Latches)** | `7.550` / `0` | `7.629` / `0` | **`7.673` (6,05 %) / `0`** | **`+123` / `0`** |
| **Block RAM Tile** | `22,5` (16,67 %) | `22,5` (16,67 %) | **`22,5` (16,67 %)** | **`0`** |
| **DSP48E1** | `72` (30,00 %) | `72` (30,00 %) | **`72` (30,00 %)** | **`0`** |
| **WNS / TNS (100 MHz)** | `+0,069` / `0,000 ns` | `+0,220` / `0,000 ns` | **`+0,138` / `0,000 ns`** | **Met** (`0` fallos / `25.398` endpoints) |
| **WHS / THS (100 MHz)** | `+0,027` / `0,000 ns` | `+0,035` / `0,000 ns` | **`+0,035` / `0,000 ns`** | **Met** (`0` fallos) |
| **WPWS** | `+3,750 ns` | `+3,750 ns` | **`+3,750 ns`** | **Met** |

- **RTL Lint** ([`lint.rpt`](results/lint-autotile-cfu/lint.rpt)): `0` errores, `399` mensajes totales (idénticos al baseline + 2 señales de diagnóstico `c1d_layers` y `c1d_autotile_cycles` leídas solo por el testbench).
- **DRC posruteo** ([`drc-routed.rpt`](results/impl-autotile-cfu/drc-routed.rpt)): `0` errores, `0` advertencias críticas (`84` estándar).
- **Metodología** ([`methodology-routed.rpt`](results/impl-autotile-cfu/methodology-routed.rpt)): `0` errores, `0` advertencias críticas, las mismas `14` advertencias preexistentes (`7 SYNTH-6`, `4 SYNTH-10`, `3 TIMING-18`).
- **Bitstream generado:** [`results/impl-autotile-cfu/xlr8ml-autotile-cfu.bit`](results/impl-autotile-cfu/xlr8ml-autotile-cfu.bit).

---

## 5. Reproducción

Desde la raíz del repositorio en PowerShell:

```powershell
# 1. Simulaciones XSim (ablación factorial 2x2)
.\experiments\afib_autotile_cfu\run.ps1 -Variant autotile     -Simulate -OutputDir .\experiments\afib_autotile_cfu\results\sim-autotile
.\experiments\afib_autotile_cfu\run.ps1 -Variant autotile_cfu -Simulate -OutputDir .\experiments\afib_autotile_cfu\results\sim-autotile-cfu

# 2. Lint RTL e implementación posruteo a 100 MHz + bitstream
.\experiments\afib_autotile_cfu\run.ps1 -Variant autotile_cfu -Lint -OutputDir .\experiments\afib_autotile_cfu\results\lint-autotile-cfu
.\experiments\afib_autotile_cfu\run.ps1 -Variant autotile_cfu       -OutputDir .\experiments\afib_autotile_cfu\results\impl-autotile-cfu

# 3. Análisis Roofline empírico y gráficas de ablación
python -B .\experiments\afib_autotile_cfu\analyze_autotile_roofline.py
```
