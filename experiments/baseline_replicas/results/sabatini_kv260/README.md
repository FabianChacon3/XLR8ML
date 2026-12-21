# Reproducción de Sabatini et al. en Kria KV260

Ejecutamos los scripts originales `analyze.py` y `make_figures.py` con Python 3.12.10 y las 5.400 mediciones de latencia de la revisión del 9 de noviembre de 2026. Se verificaron las 30 combinaciones de tamaño `N` e intensidad `K`. El cotejo con el repositorio dio coincidencia en **11 archivos**, cuatro CSV, un JSON de parámetros y seis tablas LaTeX. Se analizaron los datos publicados de la Kria con Cortex-A53. [Artículo](https://www.mdpi.com/3042-9013/1/3/12) · [Repositorio en la revisión usada](https://github.com/sab-anna/Offloading-Boundaries-CPU-FPGA/tree/4f81bf62293f1803fe7277b390659af608fb6eec)

- El mapa de los autores reproduce **cero cruces en 30 combinaciones** frente al mejor tiempo de cuatro núcleos. Al elegir el acelerador más rápido para cada combinación, la FPGA tardó entre **13,06 y 21,66 veces** el tiempo del CPU, de extremo a extremo.
- El ajuste de cómputo para P1 reproduce **5,00 ciclos de costo por elemento**, un ciclo por iteración interna y **1,55 µs de costo fijo**, con **0,04 %** de error relativo máximo sobre las 30 configuraciones usadas en el ajuste.
- El recálculo independiente usa la mediana de `t_e2e_ns` por configuración y campaña. Para cuatro núcleos selecciona la mejor mediana entre cinco campañas con afinidad. Frente a un núcleo, P1 tardó entre **4,50 y 7,13×** y P4 entre **3,33 y 81,73×** el tiempo del CPU en esta malla. La última comparación usa el tiempo total y conserva todos los tamaños, incluido `N=1024`.

Los rangos corresponden al microbenchmark y la plataforma de Sabatini. Para XLR8ML se reutiliza el diseño del barrido y la medición del tiempo total con el mismo operador en NEORV32. El banco de la Kria usa un núcleo sintético configurable por `N` y `K`.

## Archivos y comandos

- [Log de los scripts originales](analysis.log) y [cotejo de los 11 archivos](comparison-with-published.json).
- [Mapa regenerado](offloading-map.png) y [datos del mapa](offloading-map.csv).
- [Comparación independiente](comparison_e2e.csv) y [script](compare_e2e.py).

Desde una copia del repositorio de Sabatini fijada al commit indicado, ejecutar:

```powershell
python experiments/revision/analyze.py data/revision_2026-11-09
python experiments/revision/make_figures.py data/revision_2026-11-09
```

El segundo comando usa Matplotlib. Para el recálculo independiente, pasar el [CSV crudo fijado al mismo commit](https://github.com/sab-anna/Offloading-Boundaries-CPU-FPGA/blob/4f81bf62293f1803fe7277b390659af608fb6eec/data/revision_2026-11-09/grid/grid.csv) al script de esta carpeta:

```powershell
python compare_e2e.py grid.csv comparison_e2e.csv
```

SHA-256 del CSV crudo usado: `2e0dfb41269b7cd808cef0e960b2f6b5ea01a1d2d3b3d3cbfaf26ef83e608180`.
