# Réplicas base y pruebas tempranas (`baseline_replicas`)

Carpeta que consolida las ejecuciones iniciales de referencia del repositorio (antes dispersas en `results/` en la raíz y en `docs/00_Proyecto_y_Guias/Material_de_consulta/`).

| Subcarpeta / archivo | Qué contiene |
| --- | --- |
| `results/conv1d-l64-20261127-CwUk3D/` | Simulación Conv1D software (`L=64`) en NEORV32 con GHDL (`tools/run-sim.sh`). |
| `results/conv1d-l2048-20261127-Q0lyYg/` | Simulación Conv1D software (`L=2048`) en NEORV32 con GHDL (`tools/run-sim.sh`). |
| `results/conv1d-host-2048.log` | Log de ejecución host de referencia (`L=2048`). |
| `results/sainz_wishbone/` | Réplica/referencia del enfoque de coprocesador por Wishbone (Sainz-Estébanez et al., 2024). |
| `results/sainz_cfu/` | Réplica/referencia del enfoque de coprocesador por CFU (Sainz-Estébanez et al., 2024). |
| `results/sabatini_kv260/` | Referencia comparativa de diseño sobre KV260 (Sabatini). |
| `results/XLR8ML_DMA/` | Prueba temprana **CPU vs DMA interno de NEORV32** (`eco-673490b5c5/summary.csv`, `compiler.txt`, `rtl.sha256`, `simulation.log`). |

## Resumen de `XLR8ML_DMA` (`CPU` vs `DMA` interno)

Para transferencias pequeñas (`≤ 288 B`), el DMA interno de NEORV32 resultó más lento que la CPU por el costo de consultar (*polling*) si ya terminó; recién empieza a ganar a partir de `528 B`:

| Bytes / dir. | Ciclos CPU | Ciclos DMA | Resultado |
| ---: | ---: | ---: | --- |
| 128 B | 1.714 | 2.003 | Gana CPU |
| 240 B | 3.142 | 3.299 | Gana CPU |
| 256 B | 3.346 | 3.447 | Gana CPU |
| 288 B | 3.754 | 3.847 | Gana CPU |
| **528 B** | 6.814 | **6.587** | **Gana DMA (−3,3 %)** |
| **1024 B** | 13.138 | **12.215** | **Gana DMA (−7,0 %)** |
