# Perfilado 1D de Fibrilación Auricular (Fajardo et al., 2025) en NEORV32

Perfil de ciclos en C (`GCC -O3`, `rv32im_zicsr_zifencei`, `FAST_MUL_EN=true`, `FAST_SHIFT_EN=true`, `100 MHz` en Vivado XSim) para las formas exactas de **CNN1** (`4.455` parámetros) y **CNN4** (`20.289` parámetros) de Fajardo et al. (2025), bajo contrato INT8/INT32 con requantización Q31 de doble redondeo y validación bit a bit por FNV-1a frente a [reference.py](reference.py).

> **Nota de reproducibilidad:** el artículo de Fajardo et al. (2025) no publica pesos exportados y usa cuantización afín `uint8` en Teensy 4.1. Aquí se miden las dimensiones exactas capa por capa de `CNN1` y `CNN4` (Fig. 3, Fig. 5 y Tablas 2–3) con vectores deterministas INT8 (`seed 0x6432a567`) para cuantificar ciclos y fracción acelerable en NEORV32.

## Resumen por modelo (`models_summary.csv`)

| Modelo | MACs totales | Ciclos totales (100 MHz) | Latencia | `Conv1D` MAC | `Conv1D` Requant | Resto (`Add`/`ReLU`/`Pool`/`Dense`) | Techo Amdahl (`Conv1D`) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **CNN1** | 856.230 | 20.639.810 | 206,40 ms | 16.099.931 (78,00 %) | 1.851.374 (8,97 %) | 2.688.505 (13,03 %) | **7,68×** |
| **CNN4** | 3.165.264 | 51.273.304 | 512,73 ms | 44.169.655 (86,15 %) | 3.178.413 (6,20 %) | 3.925.236 (7,66 %) | **13,06×** |

## Hallazgos clave para adaptar el acelerador (Bloque C)

1. **`Conv1D (K=16)` domina la latencia:** representa **`86,97 %`** de `CNN1` y **`92,34 %`** de `CNN4`.
2. **Desajuste de canales (`C_out = 2`):** el **`100 %`** de `Conv1D` en `CNN1` y el **`26,64 %`** del tiempo `Conv1D` en `CNN4` (`18,67 %` de sus MACs) operan con `C_out = 2` (`18,3–25,3` ciclos/MAC en CPU frente a `11,9` con `C_out = 16`). En un arreglo 2D fijo con `4` columnas de salida, la mitad del arreglo queda ociosa.
3. **Profundidad `K·C_in` superior a `8`:** con `K = 16`, `K·C_in` va de **`16`** (`C_in=1`) y **`32`** (`C_in=2`) hasta **`256`** (`C_in=16`), exigiendo de **`2` a `32` pasadas** de `8` elementos sobre acumuladores residentes.
4. **Reutilización temporal del `93,75 %`:** con `stride = 1` y `K = 16` sobre longitudes de `2.049`, `1.025` o `513`, cada ventana comparte `15` de `16` muestras con la adyacente; una ventana deslizante 1D en hardware evita reenviar las mismas activaciones por AXI.

## Evidencia y reproducción

- Operadores medidos (`0` errores en los 35 hashes FNV-1a): [operators.csv](results/xsim-O3/operators.csv) · [models_summary.csv](results/xsim-O3/models_summary.csv)
- Prueba rápida de paridad C vs. Python en Docker: `.\experiments\afib_profile\run.ps1 -HostCheck`
- Repetición XSim por grupo: `.\experiments\afib_profile\run.ps1 -Group <0|1|2>` y `python .\experiments\afib_profile\reference.py <log0> <log1> <log2> --output <dir>`
