# Evaluación de PULPissimo v7.0.0 en Nexys A7-100T

Reportes reales de Vivado 2024.2 para evaluar **PULPissimo v7.0.0** sobre `xc7a100tcsg324-1` (movidos desde `docs/00_Proyecto_y_Guias/Material_de_consulta/PULPissimo_v7.0.0_Nexys/`).

| Variante | Etapa | LUT | FF | BRAM | DSP | Timing / Estado |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| Oficial (`576 KiB` L2) | Síntesis | 56.016 | 41.164 | **144** | 12 | Falla `UTLZ-1` (`144 > 135` BRAM disponibles en Artix-7 100T). |
| Recortada (`l2_24k`, `24 KiB` L2) | Enrutado | **53.748** (84,78 %) | 41.097 | 6 | 12 | `WNS = +2,306 ns` (TCK, 10/5 MHz), **`WHS = −0,276 ns`** (`154` violaciones de *hold*), `9.334` endpoints sin restricción; XSim atascado en `0 ps`. |

- Instructivo de reproducción (referencia `576 KiB`): [reproducir.md](reproducir.md)
- Detalle, parches y reportes de la variante `24 KiB`: [l2_24k/README.md](l2_24k/README.md)
- Diagnóstico del bloqueo de simulación XSim: [experiments/soc_echo_common/results/pulpissimo-xsim/README.md](../../experiments/soc_echo_common/results/pulpissimo-xsim/README.md)
- Decisión arquitectónica frente a NEORV32 e Ibex: [docs/01_Arquitectura_y_Decisiones.md](../../docs/01_Arquitectura_y_Decisiones.md)
