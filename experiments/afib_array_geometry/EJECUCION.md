# Cierre de ejecución

Camino A, 29 de diciembre de 2026. La consolidación final utilizó exclusivamente evidencia existente. Se mantienen A como referencia canónica y A/B/C/D como estudio de geometría. No se promovió D al SoC principal, no se implementó 8×8 y no se iniciaron nuevas corridas de Vivado durante este cierre.

La [tabla completa](README.md#comparación-final) y el [CSV consolidado](results/consolidated/comparison.csv) contienen las 12 combinaciones de variante y red. La [verificación](results/consolidated/verified.json) contrasta CPU, CFU, firmware y restricciones por red, teselas únicas, acumulados INT32, cada byte de salida y setup/hold posruteo. La cobertura comprende 648 capas de convolución entre las cuatro variantes.

| Tarea | Estado y evidencia |
| --- | --- |
| T01 | Cerrada. Fallos previos reproducidos en [A](results/manual/before/A/169a054d/simulation.log), [B](results/manual/before/B/e641d7ab/simulation.log) y [C](results/manual/before/C/cc366107/simulation.log). |
| T02 | Cerrada. 120 casos manuales por variante. [B](results/manual/after/B/7c365115/simulation.log) y [C en XSim directo](results/manual/after/C/89023586/standalone.log). C reutilizó la instantánea elaborada tras un error del lanzador al leer su registro. [Certificado](results/manual/after/C/89023586/standalone_validated.json). El modelo de direcciones pasó 1.571.903 comprobaciones. |
| T03 | Cerrada. Alineación [32×2](results/alignment32.log), 8.250 teselas y 528.000 acumulados, y [16×4](results/alignment.log), 4.400 y 264.000. Reinicio en cinco fases en [B](results/reset/B/0a7591c4/simulation.log) y [C](results/reset/C/9710cfcf/simulation.log), incluido RUN. |
| T04 | Cerrada. [Campaña final A/B/C](results/campaigns/f680af4a/campaign.json) más las tres redes D. Paridad por capa INT32/INT8 y logits sin errores en las muestras ensayadas. |
| T05 | Cerrada. [Comparación de fases](results/campaigns/f680af4a/phase_comparison.csv) y [nueve perfiles de firmware](results/firmware_campaigns/91524f9e/runs.json). Se conservaron perturbación y límites de las ventanas. |
| T06 | Cerrada. Matriz explícita, huellas de CPU/firmware/XDC, contadores completos, diez pruebas del validador y archivos de fuentes por corrida. [Archivo A/B/C](results/campaigns/f680af4a/source_archives.json) y [archivo D](results/consolidated/source_archives.json). El registro en Git se deja al flujo de revisión del usuario. |
| T07 | Cerrada. [P&R A/B/B sin agrupamiento/C](results/implementation_campaigns/f7a4054f/runs.json) y [D](results/D/impl_unified/78ecb9e3/validated.json). Todas las configuraciones tienen márgenes positivos a 100 MHz y cero errores de enrutado. |
| T08 | Cerrada. D implementa selección 32×2 ↔ 16×4 con 64 multiplicadores. [Unidad](results/adaptive-unit.log), [bordes](results/adaptive-edges.log), tres redes y P&R validados. D reduce CNN4 a 272.445 ciclos. |
| T09 | Cerrada por decisión. Se descarta implementar 8×8 en esta ronda según [DECISION_GEOMETRIA.md](DECISION_GEOMETRIA.md). Solo existe su estimación analítica. |
| T10 | Pendiente. [Consulta de hardware](results/hardware-check.log) con cero destinos JTAG. Validación física y energía requieren tarjeta e instrumentación. |

Las pruebas originales del [motor](results/unit/0033ee43/simulation.log) y de transporte de [B](results/edges/B/13540bd0/simulation.log) y [C](results/edges/C/89f6497c/simulation.log) también pasaron.

B conserva la latencia de A y reduce tráfico. En CNN4 elimina exactamente 6.176 ciclos de escritura coincidentes con el motor ocupado. Los 155 ciclos de escritura fuera de esa coincidencia son iguales en A y B. En HAR elimina 896 ciclos coincidentes y deja los mismos 100 fuera de esa ventana. El resultado negativo permite separar reducción de accesos y aceleración observada.

El perfil instrumentado de A mide 51.700 ciclos de copia y 13.520 de configuración en CNN4. En HAR mide 11.331 y 2.291. Dense sigue siendo el mayor componente de HAR, unos 43.833 ciclos. La motivación del DMA DDR2 es aliviar preparación/transporte para modelos cuyo conjunto de pesos exceda DMEM. La integración existente no constituye una medición de estas mismas inferencias con ese DMA.

Los intervalos de CPU, motor y DMA pueden superponerse. El firmware instrumentado agrega 2.659 ciclos a CNN4 A y 292 a HAR A. En CNN4, la suma de las cuatro fases instrumentadas es 196.102 ciclos y la ventana Conv1D instrumentada, 202.422. Los 6.320 restantes incluyen trabajo fuera de esos límites de fase, como llamadas y almacenamiento del perfil. No se atribuye ese residuo exclusivamente al bus.

La implementación C de la comparación final completó sus informes enrutados y abortó al exportar un checkpoint opcional. Sus márgenes +0,237/+0,084 ns y sus 13.689 LUT se verificaron en los informes originales. No se presenta como una corrida con salida limpia. D sí cuenta con `validated.json` y salida limpia. Los intentos fallidos anteriores permanecen archivados y excluidos del consolidado.

Los recursos P&R son del SoC con CNN1 y CFU Z2_xcfu. Las latencias XSim usan la CFU dot4 común por red. La normalización de rendimiento declara ambas configuraciones y el denominador del SoC completo. No se deriva potencia o energía física de estos datos.

Se preservan los registros, manifiestos, CSV, informes y ZIP de fuentes dentro de `results/`. La limpieza autorizada elimina únicamente `w/` y `__pycache__/`, tras verificar exclusiones y respaldos. La referencia histórica y el RTL fuera de esta carpeta permanecen intactos. El cierre de documentación también sincroniza `experiments/design_matrix/`, el README raíz y `docs/02_Resultados_y_Auditoria.md`.

