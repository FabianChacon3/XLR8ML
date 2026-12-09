# Transporte de `+Vec` en AFib CNN1: CPU frente a MMIO y DMEM compartido

Experimento comparativo sobre el SoC integrado NEORV32 + Conv1D (`AFib-MaxEff32`, scratchpad 32×2, `PIPE_DSP=1`, `AFIB_VEC_EN=true`, 100 MHz, GCC de Vitis 2024.2 con `-O3`, semilla `0x20261201`) para medir el costo del transporte de activaciones en las operaciones vectoriales y de *pooling* (`PreAct ReLU`, `MaxPool`, `AvgPool` y `Residual Add`).

Todas las variantes comparten el mismo motor Conv1D con scratchpad en DMEM de doble puerto (`0x80000000–0x8000FFFF`) y la misma capa densa final en CPU; únicamente cambia quién ejecuta y cómo transporta los 35 operadores `+Vec`:

- **Variante A (`-Variant cpu`)**: la CPU NEORV32 ejecuta `PreAct ReLU`, `MaxPool`, `AvgPool` y `Residual Add` en C sobre DMEM.
- **Variante B (`-Variant mmio`)**: el acelerador `+Vec` ejecuta los 35 operadores recibiendo y devolviendo palabras de 32 bits por registros MMIO sobre AXI4.
- **Variante C (`-Variant dmem`)**: la CPU configura únicamente operación, direcciones DMEM y longitud por MMIO; el motor `+Vec` lee y escribe activaciones directamente por el segundo puerto de la DMEM compartida (`xlr8ml_shared_dmem.vhd`), reutilizando `vec_resadd_stage1/2`, `max2_hw`, `avg2_hw` y `xlr8ml_vww_requant`. Las variantes A y B se conservan intactas como opciones seleccionables.

> **Alcance de la evidencia:** los conteos de ciclos y transacciones provienen de simulación conductual en **Vivado XSim 2024.2** a 100 MHz; la ocupación y el cierre temporal provienen de síntesis, ubicación y enrutado (**P&R**) estático en **Vivado 2024.2** para `xc7a100tcsg324-1`. **No hay validación física en placa Nexys A7-100T** (no se dispone de tarjeta física; queda pendiente en laboratorio).

### Índice rápido de documentación y pruebas

| Documento / Evidencia | Qué contiene | Enlace |
|---|---|---|
| **Este README (Secciones 1–8)** | Control histórico, CNN1 instrumentado (A/B/C), contraste CNN4, bordes RTL (`dmem-edges`), Vivado lint/P&R/DRC/metodología (`dmem-lint`, `dmem-impl`), VWW/DS-CNN y logs diagnósticos | [README.md](README.md) · [summary.csv](results/summary.csv) |
| **Estudio de seguimiento (medición mínima + cruce + cuello de botella)** | CNN1 mínimo sin contadores SW (4 casos: `c_pure`, A, B, C), barrido de punto de cruce de 46 puntos (`residual_add` y `preact_relu`), gráfica y análisis Conv1D/Dense | [README_MINIMAL_SWEEP.md](README_MINIMAL_SWEEP.md) · [minimal-summary.csv](results/minimal-summary.csv) · [sweep.csv](results/sweep-crossover/sweep.csv) |
| **Pruebas de bordes RTL** | 83 casos / 1.024 B (`wstrb` colas 1–3 B, canarios `0xA5`, rechazos `SLVERR`) | [tb_vec_dmem_edges.vhd](tb_vec_dmem_edges.vhd) · [Log](results/dmem-edges/simulation.log) |
| **Scripts de ejecución y validación** | Reproducción completa en XSim/Vivado 2024.2, oráculo Python y gráfica | [run.ps1](run.ps1) · [validate.py](validate.py) · [plot_crossover.py](plot_crossover.py) |

---

## 1. Control histórico B (ventana separada)

El control histórico reproducido a partir de `experiments/afib_scratchpad` (`commit df154d7f767c6c4bb552c24f8e8075fa987b731f`, sin instrumentación por palabra y con huellas FNV intermedias dentro de la ventana cronometrada) se mantiene archivado aparte y **no se mezcla** con la nueva ventana limpia instrumentada:

| Control histórico | Ventana | Total E2E (ciclos) | Latencia @ 100 MHz | Conv1D (ciclos) | Fuera de Conv1D (ciclos) | Logits / `stage_xor` | Evidencia |
|---|---|---:|---:|---:|---:|---|---|
| `mmio-historical` | Histórica (incluye huellas intermedias; sin instrumentación por palabra) | `1.253.126` | 12,53 ms | `181.245` | `1.071.881` | `[46, 1, 1]` / `a8a444b4` | [Log](results/mmio-historical/simulation.log) · [Manifiesto](results/mmio-historical/manifest.txt) |

---

## 2. Resultados CNN1 E2E en ventana limpia (XSim 2024.2 @ 100 MHz)

En la ventana limpia ([main.c](firmware/main.c)), cada operador ejecuta la ruta cronometrada y luego verifica byte a byte contra la ruta alternativa, restando verificación, huellas FNV y UART mediante `total_e2e = t_end - t_start - verify_cycles`. El validador ([validate.py](validate.py)) exige en todas las corridas:

1. Coincidencia exacta con el oráculo Python (`logits=[46, 1, 1]`, `h_final=2079136771`, `stage_xor=a8a444b4`).
2. Inventario completo de **55 registros `AFIB_OP`**: 19 `Conv1D`, 9 `MaxPool`, 8 `AvgPool`, 9 `PreAct ReLU`, 9 `Residual Add` y 1 `Dense`.
3. **Cero errores de paridad byte a byte** (`AFIB_PARITY=0`).
4. **Reconciliación exacta** entre los contadores MMIO del firmware (`AFIB_MMIO_SW`) y los contadores RTL del periférico (`AFIB_RTL_COUNTS`).

### 2.1 Comparativa global A vs B vs C (ventana limpia)

| Variante | Total E2E (ciclos) | Latencia @ 100 MHz | Aceleración vs A | Aceleración vs B | Conv1D (19 ops) | `+Vec` total (35 ops) | Dense (1 op) | Misc/RNG | MMIO elegido (R / W) | `+Vec` MMIO (R / W) | Evidencia |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| **A (`cpu`)** | `2.927.600` | 29,28 ms | 1,00× | 0,60× | `232.275` (7,93 %) | `2.465.133` (84,20 %) | `83.428` (2,85 %) | `146.764` | `3.286 / 953` | `0 / 0` | [CSV](results/cpu-final/cycles.csv) · [Log](results/cpu-final/simulation.log) · [Manifiesto](results/cpu-final/manifest.txt) |
| **B (`mmio`)** | `1.769.755` | 17,70 ms | 1,65× | 1,00× | `232.275` (13,12 %) | `1.308.408` (73,93 %) | `83.428` (4,71 %) | `145.644` | `13.032 / 14.386` | `9.746 / 13.433` | [CSV](results/mmio-final/cycles.csv) · [Log](results/mmio-final/simulation.log) · [Manifiesto](results/mmio-final/manifest.txt) |
| **C (`dmem`)** | **`513.539`** | **5,14 ms** | **5,70×** | **3,45×** | `232.275` (45,23 %) | **`50.182`** (9,77 %) | `83.428` (16,25 %) | `147.654` | **`4.969 / 1.130`** | **`1.683 / 177`** | [CSV](results/dmem-final/cycles.csv) · [Log](results/dmem-final/simulation.log) · [Manifiesto](results/dmem-final/manifest.txt) |

Resumen consolidado en CSV: [summary.csv](results/summary.csv).

### 2.2 Diagnóstico del transporte MMIO en B (criterio > 10 % para crear C)

En la variante B (`mmio-final`), el subgrupo de 35 operadores `+Vec` consumió **`1.308.408` ciclos (`73,93 %` del E2E)**:

- **`move_in` (escrituras MMIO palabra a palabra)**: `464.013` ciclos (`26,22 %` del E2E).
- **`move_out_wait_compute` (lecturas MMIO y espera)**: `390.182` ciclos (`22,05 %` del E2E).
- **Subtotal directo de transferencia MMIO (`move_in + move_out_wait`)**: **`854.195` ciclos = `48,27 %` del E2E**.
- **`other` (control de bucle por palabra e instrumentación dentro de los 35 operadores)**: `451.845` ciclos (`25,53 %` del E2E).
- **`setup` de registros**: `2.368` ciclos (`0,13 %` del E2E).
- **Tráfico MMIO de `+Vec`**: `9.746` lecturas y `13.433` escrituras (`23.179` transacciones AXI4).

Como el transporte MMIO superó ampliamente el umbral del 10 % (**48,27 %** solo en transferencia directa y **73,93 %** incluyendo el bucle por palabra; incluso en el control histórico sin instrumentación, los operadores fuera de Conv1D representaban el **85,5 %**), se implementó la **Variante C (`-Variant dmem`)**.

### 2.3 Desglose por tipo de operador en CNN1

| Operación | Instancias | A (`cpu`) ciclos | B (`mmio`) ciclos | C (`dmem`) ciclos | C núcleo RTL | Aceleración C / B | Aceleración C / A |
|---|---:|---:|---:|---:|---:|---:|---:|
| `conv1d` | 19 | `232.275` | `232.275` | `232.275` | `59.063` | 1,00× | 1,00× |
| `maxpool` | 9 | `425.040` | `343.213` | **`11.108`** | `8.482` | **30,90×** | **38,26×** |
| `avgpool` | 8 | `295.408` | `270.840` | **`8.757`** | `6.431` | **30,93×** | **33,73×** |
| `preact_relu` | 9 | `717.070` | `326.205` | **`14.814`** | `10.393` | **22,02×** | **48,40×** |
| `residual_add` | 9 | `1.027.615` | `368.150` | **`15.503`** | `12.845` | **23,75×** | **66,28×** |
| `dense` (CPU) | 1 | `83.428` | `83.428` | `83.428` | 0 | 1,00× | 1,00× |
| **Subtotal `+Vec`** | **35** | **`2.465.133`** | **`1.308.408`** | **`50.182`** | **`38.151`** | **26,07×** | **49,12×** |

Con la variante C (`dmem`):
- Los 35 operadores `+Vec` bajan de `1.308.408` a **`50.182` ciclos** (**−96,16 %**, **26,07×** frente a MMIO y **49,12×** frente a CPU), pasando de ser el **73,93 %** del E2E a solo el **9,77 %**.
- Las escrituras MMIO de `+Vec` se reducen de `13.433` a **`177`** (**−98,68 %**) y las lecturas de `9.746` a **`1.683`** (**−82,73 %**, mayormente sondeos de estado `DONE`).
- **Ganador claro:** **Variante C (`dmem`)**, con **`513.539` ciclos (5,14 ms @ 100 MHz)**, reduciendo la latencia E2E en **−70,98 % frente a B (`mmio`)** y **−82,46 % frente a A (`cpu`)**. Incluso frente a la ventana histórica no instrumentada (`1.253.126` ciclos), C es **2,44× más rápida**.

---

## 3. Contraste de operador CNN4 (`residual_add(65,16)`)

El modo `-Workload CNN4` evalúa únicamente el operador aislado `residual_add(65, 16)` (1.040 bytes, semilla `0x73000004`, huella esperada `0af3b3cd`, paridad cero). **Es un contraste de operador, no una inferencia CNN4 completa.**

| Variante (CNN4 `residual_add`) | Ciclos totales | Setup | `move_in` | `move_out_wait` | Núcleo RTL | `other` | MMIO R / W | Sondeos | Aceleración vs A | Aceleración vs B | Evidencia |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| **A (`cpu`)** | `104.551` | 0 | 0 | 0 | 0 | `104.551` | `0 / 0` | 0 | 1,00× | — | [CSV](results/cpu-cnn4-final/cycles.csv) · [Log](results/cpu-cnn4-final/simulation.log) |
| **B (`mmio`)** | `37.231` | 0 | `14.820` | `10.400` | 0 | `12.011` | `260 / 520` | 0 | 2,81× | 1,00× | [CSV](results/mmio-cnn4-final/cycles.csv) · [Log](results/mmio-cnn4-final/simulation.log) |
| **C (`dmem`)** | **`1.556`** | `72` | `0` | `1.412` | `1.300` | `72` | **`57 / 4`** | `56` | **67,19×** | **23,93×** | [CSV](results/dmem-cnn4-final/cycles.csv) · [Log](results/dmem-cnn4-final/simulation.log) |

Las tres variantes reprodujeron la huella exacta `0af3b3cd` con `parity_errors = 0` y reconciliación exacta entre `AFIB_MMIO_SW` y `AFIB_RTL_COUNTS`.

---

## 4. Arquitectura de la Variante C (`dmem`) y pruebas de bordes

El bloque `+Vec` en [xlr8ml_axi_conv1d_target.vhd](xlr8ml_axi_conv1d_target.vhd) añade cinco registros en `0xF0000120–0xF0000130` (sin interferir con los registros Conv1D ni con los registros MMIO de la Variante B):

| Offset | Registro | Dirección | Descripción |
|---|---|---|---|
| `+0x120` | `REG_VDMEM_SRC_A` | W | Dirección base en DMEM (`0x8000xxxx`, alineada a 4 B) del operando A. |
| `+0x124` | `REG_VDMEM_SRC_B` | W | Dirección base en DMEM (`0x8000xxxx`, alineada a 4 B) del operando B (`residual_add`). |
| `+0x128` | `REG_VDMEM_DST` | W | Dirección base destino en DMEM (`0x8000xxxx`, alineada a 4 B). |
| `+0x12C` | `REG_VDMEM_CTRL` / `STATUS` | W / R | Escritura inicia operación (`[2:0]=op`: `0=PreAct`, `1=ResAdd`, `2=MaxPool`, `3=AvgPool`; `[3]=flag` (`ch==1` o `stride==2`); `[23:8]=count`). Lectura devuelve `bit0=done`, `bit1=busy`. |
| `+0x130` | `REG_VDMEM_CYCLES` | R | Ciclos RTL exactos de la última operación DMEM `+Vec`. |

Características clave:
- **Reutilización aritmética 100 %**: reutiliza `vec_resadd_stage1`, `vec_resadd_stage2`, `max2_hw`, `avg2_hw` y la instancia única de `xlr8ml_vww_requant` (cero DSP adicionales).
- **Escritura parcial por byte (`wstrb`)**: usa habilitaciones de byte (`0001`, `0011`, `0111`, `1111`) del puerto B de `xlr8ml_shared_dmem` para colas de 1 a 3 bytes sin sobrescribir bytes adyacentes.
- **Banco dedicado de bordes** ([tb_vec_dmem_edges.vhd](tb_vec_dmem_edges.vhd)): verificó en XSim **83 casos y 1.024 bytes** (`VEC_DMEM_EDGES_PASS,83,1024`) cubriendo longitudes `1, 2, 3, 4, 5, 6, 7, 8, 9, 15, 16, 17, 33` (colas de 1–3 B, longitudes pares/impares, `stride=1` y `stride=2`, extremos INT8 `−128..127`), preservación íntegra de bytes canario (`0xA5`) tras el final de cada tensor y 5 rechazos `SLVERR` por direcciones desalineadas, fuera de rango o `count=0`. [Log de bordes](results/dmem-edges/simulation.log)

---

## 5. Síntesis, P&R, lint, DRC y metodología en Vivado 2024.2 (100 MHz)

Implementación completa sobre `xc7a100tcsg324-1` (Nexys A7-100T) con [build.tcl](build.tcl) y firmware `dmem`:

| Métrica posruteo (`xc7a100tcsg324-1` @ 100 MHz) | Scratchpad histórico (`afib_scratchpad`, MMIO `+Vec`) | Variante C (`dmem-impl`, DMEM `+Vec` + A/B) | Delta |
|---|---:|---:|---:|
| Slice LUTs | `6.957` (10,97 %) | **`7.567`** (11,94 %) | `+610` |
| Slice Registers (FF / Latches) | `7.220` / 0 | **`7.550`** (5,95 %) / **0** | `+330` / `0` |
| Block RAM Tile (RAMB36 + RAMB18) | `22,5` (22 + 1) | **`22,5`** (22 + 1, 16,67 %) | **`0`** |
| DSP48E1 | `72` (30,00 %) | **`72`** (30,00 %) | **`0`** |
| WNS / TNS (100 MHz) | `+0,748 ns` / `0,000 ns` | **`+0,069 ns`** / **`0,000 ns`** | Met (0 fallos / 25.022 endpoints) |
| WHS / THS (100 MHz) | `+0,020 ns` / `0,000 ns` | **`+0,027 ns`** / **`0,000 ns`** | Met (0 fallos) |
| WPWS | — | **`+3,750 ns`** | Met |

- **RTL Lint (`synth_design -lint` + parser AMD `parse_lint_report.py`)**: `0` errores y **cero advertencias nuevas** en la lógica de la Variante C (`xlr8ml_axi_conv1d_target.vhd` conserva solo el aviso preexistente de `act_push` inactivo en modo scratchpad). [Reporte lint](results/dmem-lint/lint.rpt) · [Resumen parseado](results/dmem-lint/lint-summary.txt)
- **DRC posruteo (`report_drc`)**: `0` errores, `0` advertencias críticas (`77` advertencias estándar: `CFGBVS-1`, `DPOP-1/2` del multiplicador NEORV32, `REQP-1839`, `PDRC-132..144`). [Reporte DRC](results/dmem-impl/drc-routed.rpt)
- **Metodología nativa (`report_methodology`)**: `0` errores, `0` advertencias críticas, `14` advertencias (`7 SYNTH-6`, `4 SYNTH-10`, `3 TIMING-18` en puertos externos `resetn_0`, `uart0_rxd_i_0`, `uart0_txd_o_0`), ninguna atribuida al nuevo motor DMEM `+Vec`. [Reporte de metodología](results/dmem-impl/methodology-routed.rpt)
- **Otros informes posruteo**: [Utilización](results/dmem-impl/utilization-routed.rpt) · [Jerarquía](results/dmem-impl/utilization-hierarchical.rpt) · [Temporización](results/dmem-impl/timing-routed.rpt) · [Estado de ruteo](results/dmem-impl/route-status.rpt) · [RAM](results/dmem-impl/ram-routed.rpt) · [Bitstream](results/dmem-impl/xlr8ml-integrated.bit)

---

## 6. Contexto de cargas complementarias: VWW y DS-CNN

- **Visual Wake Words (VWW — evidencia histórica en imágenes 2D)**: en [experiments/vww_axi/README.md](../vww_axi/README.md) se validó la capa `CONV_2D` puntual 1×1 `[1,48,48,8] -> [1,48,48,16]` del MobileNetV1 INT8 de MLPerf Tiny (36.864 salidas exactas verificadas contra LiteRT 2.4.1 `BUILTIN_REF`, huella `8487faf0`). Al igual que en AFib, cuando el cómputo MAC se acelera en hardware, el transporte AXI/MMIO y el postproceso/requantización en CPU pasan a dominar la latencia: mover la requantización INT8 empaquetada al periférico redujo los ciclos de la capa de `5.910.391` a `1.569.168` (−73,5 %, versión segmentada a 100 MHz). La presente Variante C extiende la misma lección a los operadores elementwise/pooling de AFib eliminando el cuello de botella MMIO mediante acceso directo a DMEM.
- **DS-CNN (trabajo futuro)**: queda reservado exclusivamente como candidato de **operador *pointwise* 1×1 futuro** reutilizando el flujo de teselas/requantización y el transporte por scratchpad. No se ha portado la red DS-CNN completa ni se ha inventado una carga 1D equivalente.

---

## 7. Registros de diagnóstico archivados (no mezclados con resultados finales)

Los ensayos intermedios fallidos o truncados se conservan únicamente como diagnóstico:
- `results/cpu-run1`, `results/mmio-run1`: fallo de compilación/elaboración en XSim por selección `dut.c1d_*` antes de migrar a nombres externos VHDL-2008 (`<<signal dut.c1d_writes : natural>>`).
- `results/cpu-run2`, `results/mmio-run2`: interrumpidos con `^C` durante la compilación.
- `results/cpu-run3-90ms`, `results/mmio-run3-90ms`: simulaciones válidas que completaron las 14.386 escrituras MMIO antes de 89 ms, pero se truncaron a 90 ms antes del volcado UART completo (que finaliza alrededor de los 105 ms); motivaron el ajuste del horizonte de CNN1 a 115 ms en [run.ps1](run.ps1) y [xlr8ml_board_tb.vhd](xlr8ml_board_tb.vhd).

---

## 8. Reproducción

Desde la raíz del worktree con Vivado/Vitis 2024.2, Git para Windows y Python en `PATH`:

```powershell
# CNN1 E2E (A, B, C)
.\experiments\afib_vec_transport\run.ps1 -Variant cpu  -Simulate -OutputDir .\experiments\afib_vec_transport\results\cpu-final
.\experiments\afib_vec_transport\run.ps1 -Variant mmio -Simulate -OutputDir .\experiments\afib_vec_transport\results\mmio-final
.\experiments\afib_vec_transport\run.ps1 -Variant dmem -Simulate -OutputDir .\experiments\afib_vec_transport\results\dmem-final

# Contraste de operador CNN4 residual_add(65,16)
.\experiments\afib_vec_transport\run.ps1 -Variant cpu  -Workload CNN4 -Simulate -OutputDir .\experiments\afib_vec_transport\results\cpu-cnn4-final
.\experiments\afib_vec_transport\run.ps1 -Variant mmio -Workload CNN4 -Simulate -OutputDir .\experiments\afib_vec_transport\results\mmio-cnn4-final
.\experiments\afib_vec_transport\run.ps1 -Variant dmem -Workload CNN4 -Simulate -OutputDir .\experiments\afib_vec_transport\results\dmem-cnn4-final

# Lint RTL (Vivado 2024.2 + parser AMD) e implementación física 100 MHz (P&R, DRC, report_methodology, bitstream)
.\experiments\afib_vec_transport\run.ps1 -Variant dmem -Lint -OutputDir .\experiments\afib_vec_transport\results\dmem-lint
.\experiments\afib_vec_transport\run.ps1 -Variant dmem       -OutputDir .\experiments\afib_vec_transport\results\dmem-impl
```

---

## 9. Estudio de seguimiento: medición mínima de CNN1, punto de cruce y siguiente cuello de botella

Los resultados sin instrumentación por palabra (4 casos: `c_pure`, A, B y C con dos lecturas de `mcycle`), el barrido aislado de 46 puntos de `residual_add` y `preact_relu` con su gráfica de cruce, y el diagnóstico del siguiente cuello de botella de la Variante C se documentan en **[README_MINIMAL_SWEEP.md](README_MINIMAL_SWEEP.md)** y se consolidan en **[results/minimal-summary.csv](results/minimal-summary.csv)** y **[results/sweep-crossover/sweep.csv](results/sweep-crossover/sweep.csv)**.
