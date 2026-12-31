# Matriz comparativa de diseños, versiones y eficiencia en XLR8ML

> [!WARNING]
> **PENDIENTE:** Regenerar esta matriz (`design_matrix.csv`, `plot_design_matrix.py` y las 4 gráficas PNG) para reportar únicamente la versión más optimizada y coherente (`v2 + VDMEM C≥4 + Z2_xcfu`: `14.735 LUT`, `11.635 FF`, `26,5 BRAM`, `88 DSP`, `WNS = +0,183 ns`, `WHS = +0,088 ns`). Hoy este archivo conserva intacta la matriz anterior con versiones intermedias mezcladas.

Consolidado por **familia de diseño** para evaluar no solo el cierre temporal (`WNS/WHS >= 0` a `100 MHz`), sino el **tradeoff entre recursos (`LUT`, `FF`, `BRAM`, `DSP`), tiempo y eficiencia** ([design_matrix.csv](design_matrix.csv)).

Esta matriz conserva las variantes MMIO de referencia y sus condiciones originales. Los estudios posteriores de [scratchpad](../afib_scratchpad/README.md), [`+Vec` por DMEM](../afib_vec_transport/README.md) y [latencia mínima de CNN1](../afib_vec_transport/README.md) se documentan por separado. Sus ventanas de medición difieren; consulta sus controles antes de comparar latencias.

## 1. Familia `VWW 1×1` (`K=8`, `16 bloques = 1.024 salidas` en Nexys A7-100T)

| Versión | Prioridad / Decisión | LUT (% FPGA) | BRAM | DSP | WNS / WHS (ns) | Ciclos (16 blq) | Eficiencia |
| --- | --- | ---: | ---: | ---: | --- | ---: | --- |
| `V0` (`vww16_auto`) | Evitar DSP (`0 DSP` en LUTs) | 5.767 (9,1 %) | 7 | 0 | **−0,450** / +0,014 | — | **Inviable** (`23` rutas fallan 100 MHz) |
| `V1` (`vww16_dsp`) | Baseline DSP + INT32 hacia CPU | 4.199 (6,6 %) | 7 | 16 | +0,909 / +0,020 | 376.015 | `2,72` sal./kcic (`0,65`/kLUT) · `105 mW` SAIF |
| `V2` (`vww16_res_b`) | 4 bancos pesos en registros LUT | 8.312 (13,1 %) | 7 | 16 | +0,754 / +0,025 | −13,9 % op* | `+98 % LUT` por solo `−13,9 %` ciclos op → baja eficiencia/LUT |
| **`V3` (`vww576_packed`)** | **Requantizador HW INT8 segmentado** | **4.954 (7,8 %)** | **7** | **20** | **+0,848 / +0,024** | **82.097** | **`12,47` sal./kcic (`2,52`/kLUT = `3,88×` vs. `V1`)** |

*\*El ahorro relativo de `V2` corresponde al barrido de residencia del banco de operador (`146.227` vs. `169.867` ciclos); los recursos post-route son del SoC Nexys.*

## 2. Familia Convolución `2D 3×3 → 1D` y versiones de `AFib Conv1D`

| Versión | Prioridad / Decisión | LUT (% FPGA) | FF | BRAM (% 135) | DSP (% 240) | WNS / WHS (ns) | Tiempo / E2E `CNN1` | Eficiencia, potencia SAIF y energía |
| --- | --- | ---: | ---: | ---: | ---: | --- | --- | --- |
| `C0` (`conv3x3_init`) | `3×3 8×4` sin segmentar | — | — | — | — | **−2,836** / +0,035 | — | **Inviable** @ 100 MHz |
| `C1` (`conv3x3_packed`) | `3×3 8×4` paralelo en registros LUT | 24.713 (39,0 %) | 9.486 | 7,0 (5,2 %) | 36 (15,0 %) | +0,096 / +0,039 | `731.064` cic (`3×3`) | Cumple por poco; `50 %` MACs ociosos si `C_out=2` |
| **`AFib-MinArea` (`afib_minarea_8x1`)** | **1D `8×1` compacto (`PIPE=0`, sin Vec)** | **3.291 (5,2 %)** | **3.323** | **22,5 (16,7 %)** | **16 (6,7 %)** | **+0,911 / +0,047** (`110,0 MHz`) | **`4.428.951` cic (`44,29 ms`)** | `22,58` inf/s (`6,86`/kLUT) · `121 mW` (`36` din) · **`5,36 mJ/inf`** |
| **`C2 / AFib-Bal` (`afib_conv1d`)** | **1D `16×2` deslizante BRAM (`64K`/`Fast`)** | **4.400 (6,9 %)** | **4.934** | **22,5 (16,7 %)** | **40 (16,7 %)** | +0,580 / +0,054 (`106,2 MHz`) | **`3.674.693` cic (`36,75 ms`)** | `27,21` inf/s (`6,18`/kLUT) · `125 mW` (`40` din) · **`4,59 mJ/inf`** |
| **`AFib-MaxEff16` (`afib_maxeff16_vec`)** | **`16×2` + `PIPE_DSP=1` + Vectorial/Pool** | **5.031 (7,9 %)** | **5.447** | **22,5 (16,7 %)** | **40 (16,7 %)** | +0,549 / +0,037 (`105,8 MHz`) | **`1.648.355` cic (`16,48 ms`)** | **`60,67` inf/s (`12,06`/kLUT = `1,95×` Bal)** · `128 mW` (`43` din) · **`2,11 mJ/inf`** (`-54 %`) |
| **`AFib-MaxEff32` (`afib_maxeff32_vec`)** | **`32×2` + `PIPE_DSP=1` + Vectorial/Pool** | **6.350 (10,0 %)** | **7.140** | **22,5 (16,7 %)** | **72 (30,0 %)** | +0,719 / +0,032 (`107,8 MHz`) | **`1.558.746` cic (`15,59 ms`)** | **`64,15` inf/s** (`10,10`/kLUT) · `133 mW` (`48` din) · **`2,07 mJ/inf`** |

*(Todas las versiones `AFib` verifican paridad bit a bit exacta contra el oráculo Python en XSim: `0` errores, logits `[46, 1, 1]`, `stage_xor = a8a444b4`, vs. `20.639.810` ciclos SW en NEORV32 `-O3`.)*

## 3. Auditoría de calidad (`vivado-rtl-lint` / DRC / Methodology) y lecciones de arquitectura

1. **Saneamiento `DPIP-1` / `DPOP-2` / `REQP-1840` y techo real de `f_max`:**
   - En `AFib-Bal`, `drc-routed.rpt` reportaba `70` avisos en el acelerador (`30` `DPIP-1`, `32` `DPOP-2` de acelerador y `8` `REQP-1840`) y el camino crítico estaba en `packing_reg -> requantizer/multiplier_0_reg[4]/CE` (fanout `116`, `WNS +0,580 ns`, `f_max = 106,16 MHz`).
   - En `AFib-MaxEff16` y `AFib-MaxEff32` (`PIPE_DSP=1`, `(* max_fanout = 8 *)`, reset síncrono y retiro del CE redundante en `xlr8ml_vww_requant`), los avisos DRC propios del acelerador caen a **`0`**, `synth_design -lint` cierra con `0` *Critical Warnings*, y `methodology-routed.rpt` mantiene solo `30` avisos heredados del SoC/BRAM (`SYNTH-6` ×23, `SYNTH-10` ×4, `TIMING-18` ×3).
   - **Costo real de `f_max`:** eliminar la lógica combinacional en DSP traslada la ruta crítica a la decodificación de registros AXI (`stored_addr -> quant_multiplier/CE` o `xbus2axi4_bridge/address -> rdata`) y deja el sistema acotado cerca de `105,8–110,0 MHz` porque el propio **CPU NEORV32** ya satura alrededor de `~110,1 MHz` en `xc7a100t-1`.
2. **Mínimo recurso vs. Energía por inferencia (`E = P_total · T_E2E`):**
   - `AFib-MinArea` (`8×1`) recorta `−60 %` de DSP (`40 → 16`), `−25,2 %` de LUTs (`4.400 → 3.291`), mejora `WNS` a `+0,911 ns` (`110,02 MHz`) e incluso sube `inf/s/kLUT` (`6,86` vs. `6,18`), pero su energía sube de **`4,59 → 5,36 mJ/inf`** (`+16,7 %`) porque la fuga estática fija de la Artix-7 (`85 mW`) penaliza alargar la inferencia de `36,75 → 44,29 ms`.
3. **Ataque al cuello de Amdahl (`84,04 %` CPU) y retorno decreciente en DSP:**
   - Co-acelerar `Residual Add` (`64*(a+b)+5*(a-b)` sin DSP extra), `MaxPool/AvgPool` y `PreAct ReLU` en streaming (`AFIB_VEC_EN`) recorta el tiempo no-Conv1D **`−65,6 %`** (`3.088.215 → 1.061.127` ciclos). Así, **`AFib-MaxEff16` (`40` DSP)** alcanza `2,23×` el rendimiento de `Bal` (`12,52×` vs. C), **duplica la eficiencia lógica (`12,06 inf/s/kLUT`)** y reduce la energía a **`2,11 mJ/inf` (`−54,1 %`)**.
   - Duplicar MACs en **`AFib-MaxEff32` (`40 → 72` DSP, `+80 %`)** solo recorta `89.609` ciclos (`+5,7 %` throughput E2E, `16,48 → 15,59 ms`, `2,07 mJ/inf`), reduciendo la eficiencia a `10,10 inf/s/kLUT`: tras acelerar `Conv1D`, las transferencias AXI palabra a palabra y el lazo CPU residual dominan el presupuesto total.

*(Otras configuraciones base registradas en `design_matrix.csv`: `NEORV32 Base tg-test` `1.689 LUT`, `Echo + GEMM K=8` `4.197 LUT`, `GEMM K=4` `2.768 LUT`, y referencia fuera de alcance `PULPissimo 24 KiB` `53.748 LUT` / `WHS −0,276 ns`.)*

## Figuras comparativas generadas
- [01_metodologia_pareto_xlr8ml.png](01_metodologia_pareto_xlr8ml.png) — Auditoría de la metodología Área–Retardo–Potencia–Verificabilidad y proyección en Nexys A7-100T.
- [02_matriz_recursos_y_timing_nexys.png](02_matriz_recursos_y_timing_nexys.png) — Ocupación LUT por jerarquía, BRAM/DSP y márgenes WNS/WHS a 100 MHz.
- [03_evolucion_latencia_y_potencia.png](03_evolucion_latencia_y_potencia.png) — Latencia 2D/1D, fracción CPU restante (Amdahl) y potencia SAIF.
- [04_tradeoff_familia_versiones.png](04_tradeoff_familia_versiones.png) — Tradeoff Recursos ↔ Tiempo ↔ Eficiencia entre versiones de `VWW 1×1` y `Conv 2D→1D`.

Regenerar gráficas: `python .\experiments\design_matrix\plot_design_matrix.py`
