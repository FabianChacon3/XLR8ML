# Matriz comparativa de diseños, versiones y eficiencia en XLR8ML

Consolidado por **familia de diseño** para evaluar no solo el cierre temporal (`WNS/WHS >= 0` a `100 MHz`), sino el **tradeoff entre recursos (`LUT`, `FF`, `BRAM`, `DSP`), tiempo y eficiencia** ([design_matrix.csv](design_matrix.csv)).

## 1. Familia `VWW 1×1` (`K=8`, `16 bloques = 1.024 salidas` en Nexys A7-100T)

| Versión | Prioridad / Decisión | LUT (% FPGA) | BRAM | DSP | WNS / WHS (ns) | Ciclos (16 blq) | Eficiencia |
| --- | --- | ---: | ---: | ---: | --- | ---: | --- |
| `V0` (`vww16_auto`) | Evitar DSP (`0 DSP` en LUTs) | 5.767 (9,1 %) | 7 | 0 | **−0,450** / +0,014 | — | **Inviable** (`23` rutas fallan 100 MHz) |
| `V1` (`vww16_dsp`) | Baseline DSP + INT32 hacia CPU | 4.199 (6,6 %) | 7 | 16 | +0,909 / +0,020 | 376.015 | `2,72` sal./kcic (`0,65`/kLUT) · `105 mW` SAIF |
| `V2` (`vww16_res_b`) | 4 bancos pesos en registros LUT | 8.312 (13,1 %) | 7 | 16 | +0,754 / +0,025 | −13,9 % op* | `+98 % LUT` por solo `−13,9 %` ciclos op → baja eficiencia/LUT |
| **`V3` (`vww576_packed`)** | **Requantizador HW INT8 segmentado** | **4.954 (7,8 %)** | **7** | **20** | **+0,848 / +0,024** | **82.097** | **`12,47` sal./kcic (`2,52`/kLUT = `3,88×` vs. `V1`)** |

*\*El ahorro relativo de `V2` corresponde al barrido de residencia del banco de operador (`146.227` vs. `169.867` ciclos); los recursos post-route son del SoC Nexys.*

## 2. Familia Convolución `2D 3×3 → 1D` y versiones de `AFib Conv1D`

| Versión | Prioridad / Decisión | LUT (% FPGA) | BRAM (% 135) | DSP (% 240) | WNS / WHS (ns) | Tiempo / E2E | Eficiencia y estado |
| --- | --- | ---: | ---: | ---: | --- | --- | --- |
| `C0` (`conv3x3_init`) | `3×3 8×4` sin segmentar | — | — | — | **−2,836** / +0,035 | — | **Inviable** |
| `C1` (`conv3x3_packed`) | `3×3 8×4` paralelo en registros LUT | 24.713 (39,0 %) | 7 (5,2 %) | 36 (15,0 %) | +0,096 / +0,039 | `731.064` cic (`3×3`) | Cumple por poco; `50 %` MACs ociosos si `C_out=2` |
| **`C2 / AFib-Bal` (`afib_conv1d`)** | **1D `16×2` deslizante BRAM + SoC `64K`/`Fast`** | **4.400 (6,9 %)** | **22,5 (16,7 %)** | **40 (16,7 %)** | **+0,580 / +0,054** | **`36,75 ms` E2E `CNN1`** | **`27,21` inf/s (`6,18`/kLUT) · `125 mW` SAIF · 100 % MAC** |
| *Plan `AFib-MinArea`* | *Reducir carriles (`8×2`/`8×1`) y DSP/mW* | *objetivo* | *objetivo* | *objetivo* | *objetivo ≥ 0* | *objetivo* | *Explorar extremo área/potencia mínima en el chat nuevo* |
| *Plan `AFib-MaxEff`* | *Pipeline DSP (`DPIP-1`) + cuello CPU `84 %`* | *objetivo* | *objetivo* | *objetivo* | *objetivo ≥ 0* | *objetivo* | *Explorar `f_max` / co-aceleración residual E2E* |

*(Otras configuraciones base registradas en `design_matrix.csv`: `NEORV32 Base tg-test` `1.689 LUT`, `Echo + GEMM K=8` `4.197 LUT`, `GEMM K=4` `2.768 LUT`, y referencia fuera de alcance `PULPissimo 24 KiB` `53.748 LUT` / `WHS −0,276 ns`.)*

## Figuras comparativas generadas
- [01_metodologia_pareto_xlr8ml.png](01_metodologia_pareto_xlr8ml.png) — Auditoría de la metodología Área–Retardo–Potencia–Verificabilidad y proyección en Nexys A7-100T.
- [02_matriz_recursos_y_timing_nexys.png](02_matriz_recursos_y_timing_nexys.png) — Ocupación LUT por jerarquía, BRAM/DSP y márgenes WNS/WHS a 100 MHz.
- [03_evolucion_latencia_y_potencia.png](03_evolucion_latencia_y_potencia.png) — Latencia 2D/1D, fracción CPU restante (Amdahl) y potencia SAIF.
- [04_tradeoff_familia_versiones.png](04_tradeoff_familia_versiones.png) — Tradeoff Recursos ↔ Tiempo ↔ Eficiencia entre versiones de `VWW 1×1` y `Conv 2D→1D`.

Regenerar gráficas: `python .\results\design_matrix\plot_design_matrix.py`
