# Matriz consolidada de XLR8ML

La referencia canónica estable sigue siendo **A, v2 + VDMEM C≥4 + Z2_xcfu**. Esta matriz utiliza únicamente la evidencia validada del [experimento de geometría](../afib_array_geometry/README.md), cerrada el 29 de diciembre de 2026. Contiene 12 filas, A/B/C/D sobre CNN1, CNN4 y HAR. Las versiones intermedias anteriores se conservan sin alteraciones en [historical/](historical/).

| Variante | LUT | FF | BRAM36 | DSP SoC | WNS / WHS, ns | CNN1, ciclos | CNN4, ciclos | HAR, ciclos |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: |
| A, referencia | 14.735 | 11.635 | 26,5 | 88 | +0,183 / +0,088 | 103.686 | 292.458 | 72.168 |
| B, agrupamiento | 15.048 | 12.131 | 26,5 | 88 | +0,151 / +0,093 | 103.686 | 292.458 | 72.168 |
| C, menor área | 13.689 | 10.754 | 26,5 | 88 | +0,237 / +0,084 | 129.936 | 290.799 | 69.459 |
| D, adaptativa | 15.775 | 11.678 | 26,5 | 88 | +0,149 / +0,092 | 103.686 | 272.445 | 69.459 |

A/C/D expresan el compromiso entre área y las tres latencias. B es un control negativo de latencia y área que reduce escrituras un 35,3–50 %. D empata la menor latencia de CNN1 y HAR y obtiene la menor de CNN4, por 1.040 LUT adicionales frente a A. La decisión de adopción conserva A y mantiene D como resultado experimental.

## Cómo interpretar las métricas normalizadas

Se cuenta un MAC como dos operaciones y se emplean los MAC útiles de Conv1D, excluyendo los productos sobre relleno. Todas las filas son INT8 denso con acumulación INT32. El reloj de cálculo es 100 MHz y hay 64 MAC físicos, con pico de 12,8 GOP/s.

Para una red con M MAC útiles, N ciclos de inferencia y f = 100 millones de ciclos/s, el CSV calcula lo siguiente.

- GOP/s Conv1D = 2 × M × f / N / 10⁹.
- GOP/s/DSP del SoC = GOP/s Conv1D / 88. Una columna adicional divide por los 64 DSP del motor.
- GOP/s/kLUT del SoC = GOP/s Conv1D / (LUT del SoC / 1.000).
- Utilización MAC durante inferencia = 100 × M / (64 × N).
- Las columnas de utilización durante motor y RUN sustituyen N por sus respectivos ciclos medidos.

El numerador comprende Conv1D y el denominador temporal incluye la inferencia completa, con control, operadores vectoriales y Dense. CNN1 excluye z-score. Por tanto, GOP/s representa trabajo útil de Conv1D amortizado sobre la inferencia. La utilización durante inferencia incorpora el tiempo de preparación y los demás operadores. La utilización durante RUN describe la ocupación útil del arreglo mientras calcula.

Los recursos son del SoC completo posruteo con CNN1 y CFU Z2_xcfu. Las latencias de las redes se midieron en XSim con CFU dot4. Se declara esa diferencia de configuración y se mantienen comparaciones homogéneas entre variantes dentro de cada modalidad. Estas razones normalizadas no equivalen a una medición física de una misma imagen de despliegue. Los 88 DSP incluyen CPU/CFU y recuantización. Las métricas de acelerador aislado de otros trabajos requieren ajustar el denominador antes de compararse.

## Valores normalizados de la evidencia

| Red | Variante | GOP/s Conv1D | GOP/s/DSP SoC | GOP/s/kLUT SoC | MAC efectivos en inferencia, % |
| --- | --- | ---: | ---: | ---: | ---: |
| CNN1 | A | 1,637 | 0,01860 | 0,1111 | 12,79 |
| CNN4 | A | 2,118 | 0,02406 | 0,1437 | 16,54 |
| HAR | A | 0,646 | 0,00734 | 0,0438 | 5,04 |
| CNN1 | B | 1,637 | 0,01860 | 0,1088 | 12,79 |
| CNN4 | B | 2,118 | 0,02406 | 0,1407 | 16,54 |
| HAR | B | 0,646 | 0,00734 | 0,0429 | 5,04 |
| CNN1 | C | 1,306 | 0,01484 | 0,0954 | 10,20 |
| CNN4 | C | 2,130 | 0,02420 | 0,1556 | 16,64 |
| HAR | C | 0,671 | 0,00762 | 0,0490 | 5,24 |
| CNN1 | D | 1,637 | 0,01860 | 0,1038 | 12,79 |
| CNN4 | D | 2,273 | 0,02583 | 0,1441 | 17,76 |
| HAR | D | 0,671 | 0,00762 | 0,0425 | 5,24 |

## Contraste con HMSA y HWSA

Los PDF proporcionados en `../TG_Lectures/` motivan los ejes de comparación. HMSA utiliza precisión mixta, empaquetado DSP y motores DSP/LUT heterogéneos. HWSA estudia sparsidad de pesos sobre XCVU9P a 200 MHz. Su página 12 define el pico como dos operaciones por MAC. XLR8ML aquí utiliza INT8 denso sobre Artix-7 a 100 MHz.

Para contrastar literatura 2025 se deben igualar precisión, tratamiento de ceros, operaciones ejecutadas o equivalentes densas, ventana de medición, frecuencia y alcance de DSP/LUT. El CSV conserva esos campos. No se inventan valores normalizados de los papers ni se afirma superioridad a partir de redes y plataformas distintas. Los documentos locales son `HMSA_precision_mixta_FPGA_2025.pdf`, página 1, y `HWSA_sparsity_pesos_CNN_2025.pdf`, páginas 1 y 12.

El perfil T05 identifica un coste de copia CPU IMEM → DMEM de 51.700 ciclos en CNN4 y 11.331 en HAR. Es una motivación de transporte para [ddr2_integrated_soc](../ddr2_integrated_soc/README.md) cuando los pesos no caben en DMEM. Dense conserva unos 43.833 ciclos en HAR. No se presenta la copia como el mayor coste de toda esa inferencia.

## Cierre de despliegue y potencia posruteo SAIF (`A/CNN1`)

Los recursos de la tabla superior (`14.735 LUT` para A) se mantienen homogéneos con la campaña de geometría `A/B/C/D`. El cierre independiente de producción y potencia ([afib_unified_signoff](../afib_unified_signoff/README.md)) añade `xpm_cdc_async_rst` y `CFGBVS/CONFIG_VOLTAGE` sobre esa misma referencia canónica **A (`v2 + VDMEM C≥4 + Z2_xcfu`, `SimUart=0`, `19200 8N1`)**:

- **Bitstream de despliegue:** `experiments/afib_unified_signoff/results/xlr8ml-unified-a-nexys.bit` (`SHA-256: 03113d7f59526948f87e636f7611a612ac24805684227f6764c7fd9a72dbaf7d`).
- **Implementación posruteo (`xc7a100tcsg324-1 @ 100 MHz`):** `14.754 LUT`, `11.634 FF`, `26,5 BRAM`, `88 DSP`, `WNS = +0,150 ns`, `WHS = +0,082 ns`, `0` errores de ruta/DRC/`CFGBVS-1`, CDC `All paths are Safely Timed.`.
- **Potencia y energía SAIF (`CNN1` real, `103.686` ciclos, `1.037,16 µs`):** **`166 mW`** total (`80 mW` dinámica + `85 mW` estática), **`0,172 mJ/inf`** total (`0,083 mJ` dinámica), **`9,86 GOP/s/W`**, **`5.810 inf/s/W`**, anotación `19.121/37.117` nets (`52 %`), **`Confidence Level: High`**.
- **Alcance:** el CSV refleja estos valores únicamente en la fila `geometry_A_cnn1_reg`. `CNN4`, `HAR` y las variantes `B/C/D` permanecen en `NA` para potencia/energía, y la medición física en la Digilent Nexys A7-100T sigue pendiente.

## Figuras y reproducción

- [01 · Fronteras área/latencia por red](01_metodologia_pareto_xlr8ml.png).
- [02 · Recursos y temporización A/B/C/D](02_matriz_recursos_y_timing_nexys.png).
- [03 · Latencia y preparación de pesos](03_evolucion_latencia_y_potencia.png). El nombre de archivo se conserva por compatibilidad. El título resume el dato SAIF de `A/CNN1` (`166 mW`, `0,172 mJ`) sin incluir medidas físicas en placa.
- [04 · GOP/s normalizados y utilización MAC efectiva](04_tradeoff_familia_versiones.png).

```powershell
python -B experiments/design_matrix/build_design_matrix.py
python -B experiments/design_matrix/plot_design_matrix.py
```

Los scripts leen [comparison.csv](../afib_array_geometry/results/consolidated/comparison.csv), [power_summary.csv](../afib_unified_signoff/results/power_summary.csv) y [xlr8ml-unified-a-nexys.sha256](../afib_unified_signoff/results/xlr8ml-unified-a-nexys.sha256) para producir [design_matrix.csv](design_matrix.csv) y cuatro PNG. No invocan herramientas FPGA. Los registros originales conservan la salvedad de C, cuyos informes enrutados se verificaron tras un fallo de exportación opcional. D tiene validación de implementación con salida limpia.

La única tarea activa del cierre es validar físicamente en Digilent Nexys A7-100T, incluyendo latencia y energía con instrumentación adecuada. No se promueve D al diseño principal y no se implementa 8×8.

