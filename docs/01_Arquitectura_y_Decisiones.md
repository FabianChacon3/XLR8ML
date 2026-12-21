# Arquitectura y decisiones de diseño — XLR8ML

> Documento vivo que reúne la arquitectura del sistema, la elección de plataforma (`NEORV32-SoC` vs `PULPissimo-Ref` / `Ibex`), la exploración de extensiones ISA y la evolución desde `GEMM-4x4` hasta el acelerador unificado `v2 + VDMEM C≥4 + Z2_xcfu`. Para términos técnicos explicados desde cero, abre [00_Glosario_Desde_Cero.md](00_Glosario_Desde_Cero.md).

---

## 1. De qué trata XLR8ML y nomenclatura única

La tesis estudia **en qué tamaños y patrones de reutilización conviene delegar operadores TinyML a un acelerador desacoplado** sobre la Digilent Nexys A7-100T (`xc7a100tcsg324-1`, `100 MHz`), comparando siempre contra el mismo núcleo en software y manteniendo paridad **INT8/INT32 bit a bit (`0` errores)**.

| Nombre único | Qué designa exactamente | Evidencia principal |
| --- | --- | --- |
| **`NEORV32-SoC`** | SoC RISC-V elegido (`rv32im`, puente XBUS–AXI4 de `32 bits`, `100 MHz`, `6232d44c`) | [board/neorv32_bringup/](../board/neorv32_bringup/README.md) |
| **`PULPissimo-Ref`** | SoC alternativo evaluado y **descartado** (`84,78 %` LUT, `WHS −0,276 ns`, XSim en `0 ps`) | [board/pulpissimo_nexys_eval/](../board/pulpissimo_nexys_eval/README.md) |
| **`AXI-Echo`** | Bucle (*loopback*) AXI4 de `4–1.024 B` para medir latencia pura de bus (**no** es ECG) | [axi_echo](../experiments/axi_echo/README.md) · [soc_echo_common](../experiments/soc_echo_common/README.md) |
| **`GEMM-4x4`** | Arreglo sistólico *output-stationary* `4×4` adaptado de Kalagi et al. (2026) | [kalagi_os4x4](../experiments/kalagi_os4x4/README.md) · [axi_gemm](../experiments/axi_gemm/README.md) |
| **`VWW-1x1`** | Capa puntual `1×1` (Op. 2 de MobileNetV1 INT8, `[1,48,48,8]→[1,48,48,16]`) | [vww_axi](../experiments/vww_axi/README.md) |
| **`VWW-3x3`** | Capa densa `3×3` de entrada (Op. 0 de MobileNetV1 INT8, `18.432` salidas) | [conv_dataflows](../experiments/conv_dataflows/README.md) |
| **`ECG-AFib`** | Red 1D de fibrilación auricular en ECG (Fajardo et al., 2025: `CNN1` y `CNN4`) | [afib_1d](../experiments/afib_1d/README.md) · [afib_multichannel_autotile](../experiments/afib_multichannel_autotile/README.md) |
| **`HAR-1D-CNN`** | Red 1D de reconocimiento de actividad humana (UCI-HAR), tercera red de validación | [har_1d_cnn](../experiments/har_1d_cnn/README.md) |

---

## 2. Diagrama de nivel superior (`NEORV32-SoC` + acelerador XLR8ML)

```mermaid
flowchart LR
    subgraph SOC["Nexys A7-100T · FPGA (xc7a100tcsg324-1)"]
        Clock["Reloj y reset (xpm_cdc_async_rst)"] --> CPU["CPU NEORV32 (RV32IM + Zxcfu)"]
        IMEM["IMEM · programa"] --> CPU
        CPU <-->|Cargas y escrituras| DMEM["DMEM · 64 KiB de BRAM"]
        CPU <-->|XBUS| AXI["Puente AXI4 y selector"]
        AXI <-->|Registros MMIO| ACC["Conv1D + Vec/VDMEM · DSP y BRAM local"]
        DMEM <-.->|"Puerto B: Conv1D o Vec/VDMEM (C=1..16)"| ACC
        CPU --> UART["UART · resultados (19200 8N1)"]
        AXI -.->|Solo en banco DDR2| DMA["DMA propio · búfer BRAM 8 KiB"]
        DMA -.->|Modo directo, puerto B| DMEM
        DMA <-->|Ráfagas AXI4 (81,25 MHz)| MIG["Controlador MIG + XPM CDC"]
    end
    MIG <-->|Bus físico x16| DDR["DDR2 externa · 128 MiB"]
```

- **AFib MMIO original:** NEORV32 envía datos y órdenes por registros MMIO (`board/neorv32_bringup/xlr8ml_nexys_top.vhd`).
- **AFib con scratchpad:** `Conv1D` lee y escribe activaciones por el segundo puerto de `DMEM` (`experiments/afib_scratchpad/`).
- **AFib con `+Vec` / `VDMEM` compartido:** `Conv1D` y `+Vec` comparten el puerto B de `DMEM`; la versión unificada final (`experiments/afib_multichannel_autotile/`) extiende `VDMEM` a `C ∈ {1,2,4,8,16}` canales (`PreAct`, `MaxPool`, `AvgPool`, `ZeroPadding2D`, registro `REG_VDMEM_CTRL = 0x12c`) y mantiene compatibilidad hacia atrás cuando `bits[7:4]=0`.
- **Integración dual-clock con DDR2:** `experiments/ddr2_integrated_soc/` une `NEORV32 + AFib v2 (100 MHz)` ↔ `XPM CDC` ↔ `MIG + Burst DMA (81,25 MHz)` con búferes *ping-pong* `w_buf[0/1]`.
- **Reset sincronizado:** `experiments/sdf_timing_sim/xlr8ml_nexys_top_rstsync.vhd` incorpora `xpm_cdc_async_rst` (`DEST_SYNC_FF => 4`), dejando intacto el top original para los experimentos previos.

---

## 3. Decisión de plataforma: `NEORV32-SoC` vs `PULPissimo-Ref` vs `Ibex`

Para cumplir el **Plan TG sec. 6.3**, se contrastaron las dos plataformas en Vivado 2024.2 sobre el mismo chip `xc7a100tcsg324-1`:

| Criterio | `NEORV32-SoC` (elegido) | `PULPissimo-Ref` `v7.0.0` (descartado) |
| --- | --- | --- |
| Revisión / núcleo | `6232d44c` (`rv32im`, opcional `Xcfu` y DMA interno `IO_DMA_EN`) | `6b30c654` (`CV32E40P` + FPU activa, HWPE deshabilitado) |
| Recursos base (576 KiB L2 oficial) | — | **56.016 LUT, 41.164 FF, 144 BRAM, 12 DSP** → falla `UTLZ-1` (`144 > 135` BRAM) |
| Recursos base (**24 KiB** equivalentes) | **1.689 LUT (2,7 %), 1.116 FF, 4 BRAM, 4 DSP** (`IMEM 16K + DMEM 8K`) | **53.748 LUT (84,78 %), 41.097 FF, 6 BRAM, 12 DSP** (6 bancos × 4 KiB) |
| Reloj y cierre temporal | **100 MHz**, `WNS = +0,975 ns` | `10/5 MHz`, `WNS = +2,306 ns` (TCK), **`WHS = −0,276 ns`** (`154` fallos hold, `9.334` endpoints sin restricción) |
| Simulación en XSim 2024.2 | `15/15` corridas `AXI-Echo` exactas (`99` cic @ `4 B`, `12.594` cic @ `1.024 B`) | Elabora pero se detiene en **`0 ps`** durante la inicialización ([diagnóstico](../experiments/soc_echo_common/results/pulpissimo-xsim/README.md)) |
| Reportes archivados | [board/neorv32_bringup/](../board/neorv32_bringup/README.md) | [board/pulpissimo_nexys_eval/](../board/pulpissimo_nexys_eval/README.md) |

### ¿Por qué ni cambiar `CV32E40P` por `Ibex` salva a PULPissimo?
Del reporte jerárquico real enrutado (`board/pulpissimo_nexys_eval/l2_24k/utilizacion_jerarquica.rpt`, **53.748 LUT**):

| Subsistema dentro de `pulp_soc_i` (`l2_24k`) | LUT | FF | DSP |
| --- | ---: | ---: | ---: |
| `soc_peripherals_i` (incl. `i_udma = 18.208 LUT`, `u_evnt_gen = 3.426 LUT`) | 24.590 | 33.143 | 3 |
| `fc_subsystem_i` (`CV32E40P` + `fpnew_top = 4.659 LUT`) | 19.065 | 5.252 | 9 |
| `i_soc_interconnect_wrap` | 5.510 | 1.138 | 0 |
| Depuración JTAG (`i_dm_top` + `dmi_jtag` + `lint_jtag` + `jtag_tap`) | 4.479 | 1.392 | 0 |

- Aunque sustituyas `CV32E40P + FPU` (`19.065 LUT`) por el `Ibex` más mínimo (`~1.500–2.500 LUT`), la **infraestructura propia de PULPissimo retiene `~34.700 LUT`**, dejando el sistema en **`~36.200–37.500 LUT` (`57–59 %` de la FPGA)**, además de los fallos de *hold* y el atasco en `0 ps`.
- Usar **`Ibex` *standalone*** (`micro`/`small` con `RegFileFPGA`: `~1.500–2.500 LUT` core, `~2.000–3.500 LUT` SoC mínimo) tampoco ofrece ventaja de área frente a **`NEORV32-SoC`** (`1.661–1.984 LUT` con `64 KiB/64 KiB`).

---

## 4. Selección de extensiones ISA en `NEORV32`

La exploración sistemática `N0–N7` (`experiments/neorv32_isa_explore/`, mismo GCC 13.3.0, XSim + P&R Vivado 2024.2) y la evaluación `RV32IMC` (`experiments/afib_rvc_eval/`) justifican la configuración final del núcleo:

- **Activadas:** `M` + `FAST_MUL_EN` + `FAST_SHIFT_EN` + `FAST_MUL_REGS=1` y **`Zxcfu`** (`Xcfu`: acelera `dot4`, `Dense` `3,36×` y `z-score` `4,50×`).
- **Descartadas con evidencia:**
  - `RISCV_ISA_C` (`RV32IMC`): reduce `.text+.rodata` de `29.752 → 27.636 B` (`−7,1 %`), pero mantiene las **mismas `26,5 BRAM` (`8 RAMB36`)**, suma `+211 LUT` y empeora `+3,16 %` los ciclos de `z-score`.
  - `Zba`/`Zbb`/`Zicond` y `Zfinx`: no compensan el área/timing en el perfil entero `INT8/INT32` de XLR8ML.

---

## 5. Línea evolutiva del diseño (de `GEMM-4x4` al sistema unificado)

1. **Transporte base y contrato aritmético:** Sainz-Estébanez et al. (2024) + `AXI-Echo` midieron el costo de `XBUS–AXI4`; Kalagi et al. (2026) fijó `GEMM-4x4` (*output-stationary*); Shanker & Teo / ZTA-Q fijaron la verificación bit a bit `INT8/INT32` y Sabatini et al. el método para buscar el punto de cruce.
2. **Dataflows y capas `VWW` (`OS` vs `WS` vs `RS`):** `VWW-3x3` en hardware (`11,82×` vs C) costó **`24.713 LUT` (`39,0 %`)**, y `VWW-1x1` demostró que la requantización `INT8` en software consumía **`67,3 %`** del tiempo instrumentado; llevarla a hardware segmentado bajó los ciclos del SoC de `376.015 → 82.097` (`−78,2 %`).
3. **Salto end-to-end a `ECG-AFib` (Fajardo et al., 2025 + Colombo et al., 2026):** para estudiar inferencia completa bajo presupuesto estricto de área y `64 KiB`, se implementó `Conv1D K=16` deslizante en `1,5 BRAM` (`4.400 LUT`, `−82,2 %` LUT vs `VWW-3x3`). Al descubrir el cuello de **Amdahl** (`84,04 %` del tiempo en CPU fuera de `Conv1D`), se creó `+Vec` (`AFib-MaxEff16/32`), luego el *scratchpad* dual-port (`−21,65 %` E2E), `+Vec` sobre `DMEM`, el **Auto-Tile multicanal `VDMEM C≥4`** (`CNN4` y `HAR`), `Z2_xcfu` (`z-score`) y `DDR2` dual-clock con doble búfer.

---

## 6. Referentes bibliográficos principales

*(Los PDFs y las fichas completas por paper viven en la biblioteca hermana `TG_Lectures/Catalogo_y_Fichas/` fuera de este repositorio.)*

- **Kalagi et al. (2026):** ancla `GEMM-4x4` OS.
- **Sainz-Estébanez et al. (2024):** comparación `XBUS`/`Stream`/`CFS`/`CFU` en `NEORV32`.
- **Sabatini et al. (2026):** metodología de punto de cruce en FPGA (reproducida en `experiments/baseline_replicas/results/sabatini_kv260/`).
- **Colombo et al. (2026):** *Matching Architecture to Workload* (arXiv:2611.25947v1) — justifica el diseño híbrido frente a especialización pura.
- **Garofalo et al. (`PULP-NN` / `PULPissimo`):** primitiva `sdotp4` y plataforma alternativa evaluada.
- **Fajardo et al. (2025):** red médica real `ECG-AFib` (`CNN1` y `CNN4`).
- **Shanker & Teo (2026) / ZTA-Q (2026):** aritmética entera exacta `INT8/INT32` y requantización.
