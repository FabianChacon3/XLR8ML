# Geometría Conv1D consolidada

Experimento cerrado el 29 de diciembre de 2026 mediante el Camino A. Se reutilizó exclusivamente la evidencia validada. **A sigue siendo la referencia canónica estable del SoC, `v2 + VDMEM C≥4 + Z2_xcfu`.** Las variantes experimentales conservan sus fuentes dentro de esta carpeta. La promoción de D queda fuera de este cierre.

## Comparación final

| Variante | Geometría | LUT | FF | BRAM36 | DSP | WNS / WHS, ns | CNN1, ciclos | CNN4, ciclos | HAR, ciclos |
| --- | --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: |
| A, canónica | 32×2 | 14.735 | 11.635 | 26,5 | 88 | +0,183 / +0,088 | 103.686 | 292.458 | 72.168 |
| B, control negativo | 32×2, escrituras agrupadas | 15.048 | 12.131 | 26,5 | 88 | +0,151 / +0,093 | 103.686 | 292.458 | 72.168 |
| C, menor área | 16×4 | 13.689 | 10.754 | 26,5 | 88 | +0,237 / +0,084 | 129.936 | 290.799 | 69.459 |
| D, menor latencia conjunta | 32×2 ↔ 16×4 por capa | 15.775 | 11.678 | 26,5 | 88 | +0,149 / +0,092 | 103.686 | 272.445 | 69.459 |

Son promedios por muestra a 100 MHz en XSim. CNN1 excluye el preprocesamiento. Cada variante verifica tres muestras de CNN1, tres de CNN4 y seis de HAR. Los recursos corresponden al SoC completo enrutado con firmware CNN1 y CFU Z2_xcfu. Las simulaciones de redes usan la CFU dot4 común. Las comparaciones mantienen la misma configuración entre variantes dentro de cada modalidad. Las cifras de rendimiento normalizadas combinan estas ventanas declaradas y sirven como indicadores de este estudio.

Los 88 DSP incluyen 64 multiplicadores del motor y los recursos comunes de recuantización y CPU/CFU. La referencia A se conserva byte por byte en sus fuentes históricas. La validación de redes corresponde a Auto-Tile. La [auditoría original](AUDITORIA.md) conserva las limitaciones del despacho manual de A. Las correcciones de límites, finalización y alineación se comprobaron en las copias experimentales B/C. La cobertura de D comprende el motor, transporte Auto-Tile y las tres redes.

[CSV final y métricas normalizadas](results/consolidated/comparison.csv) · [Verificación de evidencia](results/consolidated/verified.json) · [Registro de cierre](EJECUCION.md)

![Comparación A/B/C/D](results/comparison.png)

## Tres conclusiones

**B es un resultado negativo limpio para latencia y área.** Reduce las escrituras Conv1D de CNN4 un 35,3 % y las de HAR un 50 %, con un cambio de latencia del 0 %. En CNN4, el 99,1 % de las escrituras de A coincidía con el motor ocupado. Las 6.176 escrituras eliminadas pertenecen a esa coincidencia. En HAR, la coincidencia inicial era del 94,4 % y también cubre todas las escrituras eliminadas.

| Red | Escrituras A / B | Coincidentes con motor ocupado A / B | Fuera de esa coincidencia A / B |
| --- | --- | --- | --- |
| CNN4 | 17.483 / 11.307 | 17.328 / 11.152 | 155 / 155 |
| HAR | 1.792 / 896 | 1.692 / 796 | 100 / 100 |

Los bytes útiles permanecen constantes. El monitor no detectó bloqueo por salida pendiente en estas capas. El control B sin agrupamiento usa 14.847 LUT, 11.625 FF y márgenes +0,235/+0,091 ns. Frente a ese mismo RTL, agrupar añade 201 LUT y 506 FF. [Perfil de fases](results/campaigns/f680af4a/phase_comparison.csv) · [P&R y control sin agrupamiento](results/implementation_campaigns/f7a4054f/runs.json)

**C minimiza área y D minimiza conjuntamente las latencias de las tres redes.** C ahorra 1.046 LUT, un 7,1 % frente a A, y penaliza CNN1 un 25,3 %. D conserva la latencia de CNN1, reduce CNN4 un 6,84 % y HAR un 3,75 % frente a A. Empata con A/B en CNN1 y con C en HAR. Requiere 1.040 LUT adicionales frente a A y ocupa el 24,9 % de las 63.400 LUT de la Artix-7. Su WNS es +0,149 ns. El selector escoge 32×2 para dos canales de salida y 16×4 para cuatro o más, conservando 64 multiplicadores y el firmware.

En el espacio de área y latencias de las tres redes, A/C/D forman la frontera de compromiso. B aporta el control de tráfico y queda dominado por A si se consideran exclusivamente área y latencia. Las 747 teselas y 86.021 ciclos de motor de D en CNN4 confirman el beneficio previsto por capa. [D CNN1](results/D/cnn1_reg/f5c1c7a4/validated.json) · [D CNN4](results/D/cnn4_at/ac74e9bf/validated.json) · [D HAR](results/D/har_at/5c775f16/validated.json) · [D P&R](results/D/impl_unified/78ecb9e3/validated.json)

**T05 identifica la copia CPU IMEM → DMEM como un coste importante de preparación de convoluciones.** El perfil instrumentado mide 51.700 ciclos en CNN4 y 11.331 en HAR por inferencia. La configuración añade 13.520 y 2.291 ciclos respectivamente. Reducir escrituras del puerto B deja ese trabajo de CPU intacto. Esto enlaza con la motivación del [DMA DDR2 integrado](../ddr2_integrated_soc/README.md) para alimentar pesos desde memoria externa cuando el conjunto no cabe en DMEM.

El alcance de esa conclusión importa. En CNN4, el motor completo consume 103.975 ciclos y el estado RUN, 57.360. En HAR, Dense consume unos 43.833 ciclos, por encima de los 11.331 de copia. La copia es un cuello de preparación/transporte, y los datos no permiten llamarla el mayor coste de toda inferencia en ambas redes. Tampoco demuestran todavía una aceleración de estas redes mediante DDR2.

La instrumentación de firmware añade 2.659 ciclos a CNN4 A y 292 a HAR A. La lectura consecutiva del contador cuesta tres ciclos. Los CSV conservan las ventanas medidas y su perturbación. Los contadores pasivos abarcan configuración y actividad del controlador, mientras que el contador de sondeo del firmware cubre el bucle completo. Algunas consultas de confirmación pueden quedar fuera de la ventana pasiva. Los intervalos superpuestos no se suman para explicar tiempo transcurrido.

## Evidencia y límites

- [Campaña A/B/C](results/campaigns/f680af4a/summary.csv) y [perfil de CPU/transporte](results/campaigns/f680af4a/phase_comparison.csv).
- [P&R A/B/B sin agrupamiento/C](results/implementation_campaigns/f7a4054f/runs.json). C tiene informes enrutados verificados independientemente. Vivado terminó con código −1 al exportar un checkpoint opcional después de generar los informes. Esa limitación se conserva explícita.
- [Unidad D](results/adaptive-unit.log), 4.400 teselas y 281.600 acumulados INT32. [Transporte D](results/adaptive-edges.log), 56 capas Auto-Tile y 83 casos vectoriales.
- [Fuentes archivadas A/B/C](results/campaigns/f680af4a/source_archives.json), [implementaciones](results/implementation_campaigns/f7a4054f/source_archives.json) y [D](results/consolidated/source_archives.json). Las huellas y los comandos reconstruidos desde parámetros efectivos permiten reproducir el estudio.
- [Decisión 8×8](DECISION_GEOMETRIA.md). Se cierra su evaluación y se descarta su implementación en esta ronda. No se creó una variante 8×8.

No hay medidas físicas de latencia, potencia ni energía de A/B/C/D. La única tarea abierta es T10, validación en la Digilent Nexys A7-100T, incluida energía si se dispone de instrumentación. La consulta archivada encontró cero destinos JTAG.

## Reproducir las figuras y la consolidación

Estos comandos leen evidencia existente y generan CSV/PNG, sin invocar Vivado.

```powershell
python -B experiments/afib_array_geometry/consolidate.py
python -B experiments/afib_array_geometry/plot_results.py
python -B experiments/design_matrix/build_design_matrix.py
python -B experiments/design_matrix/plot_design_matrix.py
```

Los lanzadores RTL quedan como herramientas de reproducción futura. Ejecutarlos constituye una nueva campaña y requiere una decisión posterior. Los directorios temporales `w/` y `__pycache__/` están excluidos por `.gitignore` y se retiran al cerrar. Los archivos dentro de `results/` se conservan. Los `workdir.txt` registran rutas temporales retiradas. Las fuentes correspondientes se consultan en `staged_sources.zip` y en sus manifiestos de archivo. [Plan cerrado](PLAN_DE_TRABAJO.md) · [Matriz actual](../design_matrix/README.md)

