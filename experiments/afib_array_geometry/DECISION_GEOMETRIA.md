# Decisión final de geometría

Camino A cerrado el 29 de diciembre de 2026. Se mantiene A como referencia canónica estable. C conserva el menor coste lógico y D el menor tiempo conjunto entre las variantes medidas. D permanece experimental. Las decisiones utilizan exclusivamente los registros existentes.

D confirmó la selección por capa que se había estimado. En CNN4 emplea 32×2 en las primeras once capas y 16×4 en las dieciocho restantes. Obtuvo 747 teselas, 86.021 ciclos de motor y 272.445 ciclos de inferencia, con cero diferencias por capa y en logits. Su P&R usa 15.775 LUT, 11.678 FF, 26,5 BRAM y 88 DSP, con WNS/WHS +0,149/+0,092 ns. El coste adicional frente a A es 1.040 LUT. [Simulación](results/D/cnn4_at/ac74e9bf/validated.json) · [P&R](results/D/impl_unified/78ecb9e3/validated.json)

Se cierra T09 descartando implementar 8×8 en esta ronda. El [modelo existente](results/geometry_estimate.csv) estima el trabajo siguiente, sin constituir una medición de ese arreglo.

| Red | Teselas 32×2 | Teselas 16×4 | Teselas 8×8 estimadas |
| --- | ---: | ---: | ---: |
| CNN1 | 467 | 915 | 1.811 |
| CNN4 | 779 | 1.067 | 1.855 |
| HAR | 56 | 56 | 56 |

Las capas estrechas de CNN1 y la primera parte de CNN4 dejan muchas vías de salida inactivas en un 8×8 fijo. En CNN4, el modelo asigna 5.667.840 posiciones de MAC a 8×8, frente a 3.671.040 de 32×2. La igualdad de 56 teselas en HAR permite formular una hipótesis de menor precarga, pero no demuestra menor latencia.

Ocho canales simultáneos requieren hasta ocho pesos INT8 por ciclo. El motor actual lee una palabra local de 32 bits, suficiente para cuatro pesos. Un 8×8 exigiría revisar bancos o puertos de pesos, recuantización y escritura de dos palabras por posición. No existe evidencia validada de ese cambio en este experimento. Se conserva el cálculo analítico y se evita presentar un resultado hipotético como implementado.

La preparación de pesos desde CPU consume 51.700 ciclos en CNN4 y 11.331 en HAR. Ese resultado enlaza con el [DMA DDR2 integrado](../ddr2_integrated_soc/README.md) para conjuntos de pesos que excedan DMEM. No se cuantifica una aceleración de estas mismas redes mediante DDR2. En HAR, Dense sigue consumiendo unos 43.833 ciclos.

La decisión de adopción conserva A, `v2 + VDMEM C≥4 + Z2_xcfu`. El estudio A/B/C/D se documenta como compromiso de área, latencia y tráfico. En área y las tres latencias, A/C/D forman la frontera y B aporta el control negativo. La única tarea pendiente del cierre es la validación física en Nexys A7-100T, incluida energía con instrumentación adecuada.
