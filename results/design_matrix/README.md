# Matriz comparativa de diseños y metodología en XLR8ML

Consolidado de todas las configuraciones implementadas en `xc7a100tcsg324-1` (`100 MHz`) y verificadas en Vivado 2024.2 / XSim (ver datos completos en [design_matrix.csv](design_matrix.csv)):

| Diseño | LUT | FF | BRAM | DSP | WNS / WHS (ns) | Cierre | Resultado medido |
| --- | ---: | ---: | ---: | ---: | --- | --- | --- |
| NEORV32 Base (`tg-test`, placed) | 1.689 | 1.116 | 4 | 4 | +0,975 / +0,037 | Sí | MCU base sin acelerador |
| Echo + GEMM K=8 (DSP) | 4.197 | 3.170 | 5 | 16 | +0,835 / +0,012 | Sí | 42 casos de eco (`2.443` palabras) |
| GEMM 4×4 K=4 (DSP) | 2.768 | 2.638 | 7 | 16 | +1,156 / +0,019 | Sí | 144 INT32 (`491` vs. `823` C) |
| VWW16 Auto (sin DSP) | 5.767 | 3.867 | 7 | 0 | **−0,450** / +0,014 | No | Inviable en setup (`23` rutas) |
| VWW16 K=8 INT32 (DSP) | 4.199 | 3.170 | 7 | 16 | +0,909 / +0,020 | Sí | `376.015` cic (`105 mW` SAIF) |
| VWW16 4-Bank Resident-B | 8.312 | 3.986 | 7 | 16 | +0,754 / +0,025 | Sí | −13,9 % latencia op (`146.227` cic) |
| VWW576 Packed INT8 (DSP) | 4.954 | 4.991 | 7 | 20 | +0,848 / +0,024 | Sí | `82.097` SoC (`1,57 M` capa 1×1) |
| Conv 3×3 8×4 inicial | — | — | — | — | **−2,836** / +0,035 | No | Inviable antes de segmentación |
| Conv 3×3 8×4 Packed (DSP) | 24.713 | 9.486 | 7 | 36 | +0,096 / +0,039 | Sí | `731.064` cic Bloque A (`11,82×`) |
| **AFib Conv1D 16×2 (64K/Fast)** | **4.400** | **4.934** | **22,5** | **40** | **+0,580 / +0,054** | **Sí** | **`3,67 M` (`36,75 ms`) E2E · `125 mW` SAIF** |
| Ref. PULPissimo 24 KiB (§6.3) | 53.748 | 41.097 | 6 | 12 | N/A / **−0,276** | No | Violación hold; XSim en 0 ps |

## Figuras comparativas generadas
- [01_metodologia_pareto_xlr8ml.png](01_metodologia_pareto_xlr8ml.png) — Auditoría metodológica Área–Retardo–Potencia–Verificabilidad y proyección real en Nexys A7-100T.
- [02_matriz_recursos_y_timing_nexys.png](02_matriz_recursos_y_timing_nexys.png) — Ocupación LUT por jerarquía, BRAM/DSP y márgenes WNS/WHS a 100 MHz.
- [03_evolucion_latencia_y_potencia.png](03_evolucion_latencia_y_potencia.png) — Evolución de ciclos 2D vs. 1D (`CNN1`/`CNN4`) y potencia SAIF posimplementación.

Regenerar gráficas: `python .\results\design_matrix\plot_design_matrix.py`
