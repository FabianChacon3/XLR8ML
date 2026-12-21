# Diagnóstico RTL de Conv1D, Roofline empírico y co-ejecución híbrida con `Xcfu` (`dot4`)

Experimento aislado sobre `AFib CNN1` (`AFib-MaxEff32`, scratchpad `32×2`, `PIPE_DSP=1`, `AFIB_VEC_EN=true`, 100 MHz, `xc7a100tcsg324-1`, Vivado/Vitis 2024.2, semilla `0x20261201`) **sin modificar ningún archivo previo del repositorio** (`experiments/afib_vec_transport/`, `experiments/vww_axi/`, `board/`, `results/`, `docs/` y `vendor/` permanecen intactos).

> **Alcance de la evidencia:** los ciclos y paridades provienen de simulación conductual **Vivado XSim 2024.2 @ 100 MHz**. La utilización, temporización, DRC y metodología provienen de síntesis, ubicación y enrutado (**P&R**) estático en **Vivado 2024.2** para `xc7a100tcsg324-1`. **No existe validación física en placa Nexys A7-100T** (queda pendiente al disponer de la tarjeta).

---

## 1. ¿Qué hace NEORV32 (`Xcfu`) y qué hace el acelerador?

`Xcfu` **ya existía y estaba validada** en [`experiments/vww_axi/rtl/neorv32_cpu_alu_cfu.vhd`](../vww_axi/rtl/neorv32_cpu_alu_cfu.vhd) (`dot4`, opcode `custom-0 = 0x0b`, `funct3=0`, `funct7=0`, 1 ciclo registrado, `298 LUT / 65 FF / 0 DSP / 0 BRAM` en síntesis aislada). En [`experiments/afib_vec_transport/xlr8ml_nexys_top.vhd`](../afib_vec_transport/xlr8ml_nexys_top.vhd) estaba desactivada (`RISCV_ISA_Xcfu => false`).

En este experimento híbrido (`dmem_cfu`), se habilita `CFU_EN => true` para repartir `CNN1` según la intensidad operacional de cada fase:

| Unidad | Operadores asignados | Interfaz de datos | Por qué conviene aquí |
|---|---|---|---|
| **Acelerador DMEM (`Conv1D 32×2` + `+Vec`)** | **19 capas `Conv1D`** + **35 operadores `+Vec`** (`9 MaxPool`, `8 AvgPool`, `9 PreAct ReLU`, `9 Residual Add`) | Puerto B de `xlr8ml_shared_dmem` (`400 MB/s @ 100 MHz`, *zero-copy*) | Aprovecha paralelismo espacial y acceso continuo en BRAM; sin pasar datos por MMIO. |
| **NEORV32 + `Xcfu` (`dot4`)** | Orquestación/control de capas + **`Dense(1026→3)`** | Puerto A de DMEM (`lw` alineados de 32 bits, 4 pares INT8/instrucción) | `Dense(1026→3)` tiene baja intensidad operacional (`1,50 OP/B`, `0,75 MAC/B`) sin reuso de pesos entre neuronas. Con `dot4` se evitan 4 accesos escalares `lb` por ciclo y no se añaden DSPs ni lógica al acelerador Conv1D. |

**Detalle de alineación resuelto:** `flat_len = 1026 = 256×4 + 2` (la fila `c=1` empieza en el byte 1026, no alineado a 4 B). Para evitar excepciones de alineación en RV32, [`firmware/main.c`](firmware/main.c) pre-empaqueta los pesos en `dense_w_packed[3][257]` antes de `t_start` (con los bytes 2–3 de la palabra 256 en cero) y enmascara la cola con `0x0000FFFF` antes de `dot4`.

---

## 2. Desglose exacto de `Conv1D` abierto por `AFIB_RTL_DIAG`

Se añadieron únicamente dos contadores pasivos (`spad_in_cycles_o` y `spad_out_cycles_o`) en [`xlr8ml_axi_conv1d_target.vhd`](xlr8ml_axi_conv1d_target.vhd), sin alterar ninguna transición de estado ni latencia. En las **19 capas / 467 teselas** de `CNN1`:

| Componente dentro de `Conv1D` | Ciclos (467 teselas) | % de `181.245` ciclos (`Conv1D` sin instr.) | % de `290.624` ciclos (`E2E` limpio) | Origen |
|---|---:|---:|---:|---|
| **MAC puro (`compute_cycles_o`)** | `59.063` | `32,6 %` | `20,3 %` | `AFIB_RTL_DIAG` |
| **Requantización serial (`requant_cycles_o`)** | `35.492` | **`19,6 %`** | **`12,2 %`** | `AFIB_RTL_DIAG` (`467 × 76` cyc exactos) |
| **`spad_in` (DMEM → *ring buffer*)** | `7.635` | `4,2 %` | `2,6 %` | `AFIB_RTL_DIAG` (`spad_in_cycles_o`) |
| **`spad_out` (empaquetado → DMEM)** | `7.187` | `4,0 %` | `2,5 %` | `AFIB_RTL_DIAG` (`spad_out_cycles_o`) |
| **Control CPU + `setup` + cálculo de ventana + `polling`/AXI** | `~71.868` | **`39,7 %`** | **`24,7 %`** | Residual: `181.245 − 109.377` |
| **Total `Conv1D` (sin instrumentación por tesela)** | **`181.245`** | **`100,0 %`** | **`62,4 %`** | Referencia `mmio-historical` (mismo HW) |

Además, en el total de la red (`7.355` lecturas y `1.130` escrituras MMIO), los monitores AXI midieron `w_srv_cycles = 3.390` (`3,0 cyc/W`) y `r_srv_cycles = 7.355` (`1,0 cyc/R`).

**Conclusión directa:** optimizar la requantización serial de `Conv1D` ofrece un techo limitado (`35.492` ciclos = **12,2 %** del E2E limpio, coherente con la intuición de priorizar otros frentes). En cambio, el bloque dominante restante es el **control CPU por tesela (`~71,9k` ciclos = 39,7 % de `Conv1D`)** seguido por **`Dense(1026→3)` (`83,5k` ciclos)**, que es exactamente lo que ataca `Xcfu dot4`.

---

## 3. Resultados XSim 2024.2 @ 100 MHz (`dmem_baseline` vs. `dmem_cfu`)

La ventana mínima `[t_start, t_end]` elimina el RNG sintético (pesos y parámetros de cuantización pre-cargados en DMEM antes de `t_start`) y mide solo los 55 operadores de `CNN1`. `AFIB_DENSE_COMPARE` se ejecuta **después** de `t_end` para aislar `Dense(1026→3)` y comprobar paridad byte a byte.

| Variante | E2E `CNN1` (ciclos) | Latencia @ 100 MHz | `Dense(1026→3)` SW (ciclos) | `Dense(1026→3)` `Xcfu` (ciclos) | Errores paridad / Vectores CFU | `RTL_R / RTL_W` | Logits / `h_final` | Evidencia |
|---|---:|---:|---:|---:|---|---:|---|---|
| **`dmem_baseline`** (`CFU_EN=false`) | `290.624`* | `2,906 ms` | `83.511` | — | `0` / `0` | `7.355 / 1.130` | `[46, 1, 1]` / `7bed1c03` | [CSV](results/sim-dmem-baseline/summary.csv) · [Log](results/sim-dmem-baseline/simulation.log) |
| **`dmem_cfu`** (`CFU_EN=true`) | **`243.242`** | **`2,432 ms`** | `83.448` | **`14.869`** | **`0` / `8`** | `7.355 / 1.130` | `[46, 1, 1]` / `7bed1c03` | [CSV](results/sim-dmem-cfu/summary.csv) · [Log](results/sim-dmem-cfu/simulation.log) |

- **Aceleración aislada en `Dense(1026→3)`:** **`83.448 → 14.869` ciclos (`−68.579` ciclos, `−82,18 %`, `5,61×`)**.
- **Aceleración E2E medida en `CNN1`:** **`290.624 → 243.242` ciclos (`−47.382` ciclos, `−16,30 %`, `1,19×`)** frente a `dmem_baseline` (y **`85,5×`** frente a `c_pure = 20.792.081` ciclos).

> **Observación de compilador documentada en `main.asm` (dos detalles exactos):**
> 1. **`dmem_baseline` (`290.624`) vs. `minimal-dmem-clean` (`290.621`):** exactamente `+3` ciclos porque invocar `dense_3` una segunda vez en `AFIB_DENSE_COMPARE` evitó que GCC 13.3.0 la inlineara (`jal 3c0 <dense_3.constprop.0>`). Esto deja a `dense_3` y `dense_3_cfu` en igualdad de condiciones de llamada.
> 2. **Brecha entre ahorro aislado (`−68.579`) y E2E medido (`−47.382`) en `dmem_cfu` (`~21,2k` ciclos):** al inspeccionar [`results/sim-dmem-cfu/main.asm`](results/sim-dmem-cfu/main.asm) en `0x334–0x350`, el cambio en la heurística IPA-CP de GCC 13.3.0 (tras añadir `dense_3_cfu` y `pack_dense_weights`) impidió propagar la constante `c_in == 2` en `conv1d_hw_min.constprop.0`, emitiendo **`divu a7, a3, s1`** y dos **`mul`** por cada una de las 467 teselas (en lugar de `srli` + `and` como en `dmem_baseline`). Sin ese `divu` accidental (`~45 cyc × 467 ≈ 21k`), el E2E proyectado con la misma `conv1d_hw_min` sería **`~222.045` ciclos (`2,22 ms`, `−23,6 %`)**. Los binarios y el bitstream no se alteraron para mantener 100 % trazabilidad entre simulación e implementación.

---

## 4. Roofline empírico en Nexys A7-100T

![Roofline empírico de XLR8ML en Nexys A7-100T](results/roofline_nexys.png)

![Progresión E2E limpia de CNN1 y desglose exacto de Conv1D](results/e2e_and_conv1d_breakdown.png)

### 4.1 Techos medidos y *Ridge Points* (`OP/Byte`; `1 MAC = 2 OP`)

Fuente: [`results/roofline_ceilings.csv`](results/roofline_ceilings.csv).

| Unidad de cómputo | Pico (`GOP/s`) | Enlace | Ancho de banda (`MB/s`) | *Ridge Point* (`OP/B`) | *Ridge Point* (`MAC/B`) |
|---|---:|---|---:|---:|---:|
| `AFib-MaxEff32 (32×2)` | `12,80` | DMEM Puerto B (`100 MHz`) | `400,0` | `32,00` | `16,00` |
| `AFib-MaxEff32 (32×2)` | `12,80` | DDR2 Burst DMA (`81,25 MHz`, `1 KiB` RD) | `173,3` | `73,84` | `36,92` |
| `AFib-MaxEff32 (32×2)` | `12,80` | AXI4 MMIO CPU (`100 MHz`, `1 KiB` WR) | `15,9` | `803,75` | `401,88` |
| `AFib-MaxEff16 (16×2)` | `6,40` | DMEM Puerto B (`100 MHz`) | `400,0` | `16,00` | `8,00` |
| `VWW 4×4` | `3,20` | DMEM Puerto B (`100 MHz`) | `400,0` | `8,00` | `4,00` |
| `VWW 4×4` | `3,20` | AXI4 MMIO CPU (`100 MHz`, `1 KiB` WR) | `15,9` | `200,94` | `100,47` |
| `NEORV32 + Xcfu dot4` | `0,40` | DMEM Puerto A (`100 MHz`) | `400,0` | `1,00` | `0,50` |

### 4.2 Posición de cada operador en la curva

Fuente: [`results/roofline_metrics.csv`](results/roofline_metrics.csv).

| Punto medido | `OI (OP/B)` | Ciclos @ 100 MHz | `GOP/s` efectivos | Techo activo | % del techo activo | Región / Diagnóstico |
|---|---:|---:|---:|---|---:|---|
| **`Conv1D` MAC core (`32×2`)** | `30,28` | `59.063` | `3,1110` | `DMEM+AFib32` (`12,11`) | `25,7 %` | Cerca del *ridge point* (`32 OP/B`); limitado por relleno/borde y latencia de ventana. |
| **`Conv1D` Scratchpad (sin instr.)** | `30,28` | `181.245` | `1,0138` | `DMEM+AFib32` (`12,11`) | `8,4 %` | La caída de `3,11 → 1,01 GOP/s` proviene de control CPU (`39,7 %`) y requant (`19,6 %`). |
| **`+Vec` CPU (Var A)** | `0,76` | `2.465.133` | `0,0028` | `DMEM` (`0,30`) | `0,9 %` | Fuertemente *memory-bound* en L1 con código escalar. |
| **`+Vec` MMIO (Var B)** | `0,76` | `1.308.408` | `0,0053` | `MMIO` (`0,012`) | `44,3 %` | Atrapado bajo el techo MMIO (`15,9 MB/s`). |
| **`+Vec` DMEM (Var C, E2E / RTL)** | `0,76` | `50.182` / `38.151` | `0,1390` / `0,1828` | `DMEM` (`0,30`) | `46,0 %` / `60,5 %` | Al quitar MMIO salta `26×` y roza el techo real de DMEM (`400 MB/s`). |
| **`Dense(1026→3)` C escalar** | `1,50` | `83.511` | `0,0074` | `DMEM+Xcfu` (`0,40`) | `1,8 %` | Subutiliza completamente el puerto A de DMEM. |
| **`Dense(1026→3)` `Xcfu dot4`** | `1,50` | `14.869` | **`0,0414`** | `DMEM+Xcfu` (`0,40`) | **`10,4 %`** | Salta `5,61×` en el plano *memory/issue-bound* sin usar DSPs. |
| **`VWW 1×1` AXI INT32 (576 blq)** | `2,46` | `5.910.391` | `0,0100` | `MMIO+VWW4x4` (`0,039`) | `25,5 %` | Penalizado por retorno INT32 sobre AXI4 MMIO. |
| **`VWW 1×1` AXI INT8 pipe (576 blq)** | `3,55` | `1.569.168` | `0,0376` | `MMIO+VWW4x4` (`0,057`) | `66,5 %` | Sube `OI` (`2,46 → 3,55 OP/B`) y alcanza `66,5 %` del techo MMIO. |
| **`VWW 1×1` CFU `dot4` (16 blq)** | `9,85` | `174.408` | `0,0094` | `DMEM+Xcfu` (`0,40`) | `2,4 %` | Frenado por requantización en CPU dentro del lazo de VWW. |

**Lectura arquitectónica principal:** en `CNN1`, **`+Vec` ya está cerca del techo físico de DMEM** (`60,5 %` RTL), **`Conv1D` tiene su `OI = 30,28 OP/B` pegada al *ridge point* (`32 OP/B`)** pero cae al `8,4 %` del techo principalmente por **despacho/control CPU por tesela** (`~71,9k` ciclos), y **`Dense(1026→3)`** pasó de `1,8 %` a `10,4 %` del techo `DMEM+Xcfu` con apenas **`+402 LUT` y `0 DSP`**.

---

## 5. Síntesis, P&R, lint, DRC y metodología (Vivado 2024.2 @ 100 MHz)

Implementación sobre `xc7a100tcsg324-1` (Nexys A7-100T) comparada frente al diseño de referencia `dmem-impl` archivado en `experiments/afib_vec_transport/`:

| Métrica posruteo (`xc7a100tcsg324-1` @ 100 MHz) | `dmem-impl` (`CFU_EN=false`) | `impl-dmem-cfu` (`CFU_EN=true`) | Delta |
|---|---:|---:|---:|
| **Slice LUTs** | `7.567` (11,94 %) | **`7.969`** (12,57 %) | **`+402`** (`+5,3 %`) |
| **Slice Registers (FF / Latches)** | `7.550` / `0` | **`7.629`** (6,02 %) / **`0`** | **`+79`** / `0` |
| **Block RAM Tile (RAMB36 + RAMB18)** | `22,5` (22 + 1) | **`22,5`** (22 + 1, 16,67 %) | **`0`** |
| **DSP48E1** | `72` (30,00 %) | **`72`** (30,00 %) | **`0`** |
| **WNS / TNS (100 MHz)** | `+0,069 ns` / `0,000 ns` | **`+0,220 ns`** / **`0,000 ns`** | **Met** (0 fallos / 25.264 endpoints) |
| **WHS / THS (100 MHz)** | `+0,027 ns` / `0,000 ns` | **`+0,035 ns`** / **`0,000 ns`** | **Met** (0 fallos) |
| **WPWS** | `+3,750 ns` | **`+3,750 ns`** | **Met** |

Desglose jerárquico en [`results/impl-dmem-cfu/utilization-hierarchical.rpt`](results/impl-dmem-cfu/utilization-hierarchical.rpt): `afib_target.conv1d` `5.793 LUT / 6.240 FF / 1,5 BRAM / 68 DSP`; `soc` (`neorv32_vivado_ip` con `Xcfu`) `2.188 LUT / 1.385 FF / 21 BRAM / 4 DSP`.

- **RTL Lint** ([`lint.rpt`](results/lint-dmem-cfu/lint.rpt)): `0` errores; solo avisos heredados de NEORV32 (`INFER-4`, `RESET-3`), `ASSIGN-10` informativo sobre bits no decodificados de `inst_i` en `neorv32_cpu_alu_cfu`, `act_push` preexistente en `xlr8ml_axi_conv1d_target` y las dos señales de diagnóstico `c1d_spad_in/out_cycles` usadas solo por el testbench.
- **DRC posruteo** ([`drc-routed.rpt`](results/impl-dmem-cfu/drc-routed.rpt)): `0` errores, `0` advertencias críticas (`85` estándar: `CFGBVS-1`, `CHECK-3`, `DPOP-1/2`, `PDRC-132..146`, `REQP-1839`).
- **Metodología** ([`methodology-routed.rpt`](results/impl-dmem-cfu/methodology-routed.rpt)): `0` errores, `0` advertencias críticas, `14` advertencias (`7 SYNTH-6`, `4 SYNTH-10`, `3 TIMING-18`, idénticas a `dmem-impl`).
- **Bitstream generado:** [`results/impl-dmem-cfu/xlr8ml-roofline-cfu.bit`](results/impl-dmem-cfu/xlr8ml-roofline-cfu.bit).

---

## 6. Reproducción

Desde la raíz del repositorio en PowerShell (Vivado/Vitis 2024.2 y Python 3.12 con `numpy` y `matplotlib`):

```powershell
# 1. Simulaciones XSim (control con diagnóstico RTL + híbrido Xcfu)
.\experiments\afib_roofline_cfu\run.ps1 -Variant dmem_baseline -Simulate -OutputDir .\experiments\afib_roofline_cfu\results\sim-dmem-baseline
.\experiments\afib_roofline_cfu\run.ps1 -Variant dmem_cfu      -Simulate -OutputDir .\experiments\afib_roofline_cfu\results\sim-dmem-cfu

# 2. Lint RTL e implementación posruteo a 100 MHz para dmem_cfu
.\experiments\afib_roofline_cfu\run.ps1 -Variant dmem_cfu -Lint -OutputDir .\experiments\afib_roofline_cfu\results\lint-dmem-cfu
.\experiments\afib_roofline_cfu\run.ps1 -Variant dmem_cfu       -OutputDir .\experiments\afib_roofline_cfu\results\impl-dmem-cfu

# 3. Análisis Roofline empírico y generación de CSV + gráficas
python -B .\experiments\afib_roofline_cfu\analyze_roofline.py
```
