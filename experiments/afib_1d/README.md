# Acelerador 1D con ventana deslizante y acumulación residente (Bloque C)

Adaptación del flujo de datos para operadores `Conv1D (K=16)` de fibrilación auricular (**CNN1** y **CNN4** de Fajardo et al., 2025) sobre `NEORV32` (`rv32im`, `-O3`, `FAST_MUL/SHIFT`, `100 MHz`) y `xc7a100tcsg324-1`:

- **Geometría `16×2` (`32` DSP MAC):** `16` posiciones temporales en paralelo × `2` canales de salida (ocupación `100 %` incluso cuando `C_out = 2`, frente al `50 %` de desperdicio en `8×4`), plegado en grupos de `2` canales cuando `C_out = 4, 8, 16`.
- **Acumulación residente INT32 (`K·C_in` arbitrario):** ejecuta todas las pasadas `ic = 0..C_in-1` y soporta `acc_clear = 0` antes de drenar `32` salidas por el mismo requantizador segmentado INT8 (`xlr8ml_vww_requant.vhd`).
- **Ventana deslizante 1D y pesos en BRAM:** buffer circular de `64` pasos temporales en `1 RAMB18E1` (`act_ram`) y pesos por capa en `1 RAMB36E1` (`weight_ram`), cargando cada muestra nueva una sola vez (`pack_cpu_cycles = 0`) y evitando el árbol de muxes de `22.646` LUTs del bloque 2D.

## 1. Punto de cruce 1D (`K=16`, `C_in=2`, `C_out=2`, `stride=1`)

Comparación exacta en XSim (`0` errores contra referencia Python) entre C puro, AXI sin ventana deslizante (reenviando pesos y ventana de `31` pasos por tesela) y AXI con ventana deslizante, pesos residentes y salida INT8 empaquetada ([crossover_1d.csv](results/xsim-O3/crossover_1d.csv)):

| `L` | C directo (ciclos) | AXI sin ventana (ciclos) | **AXI deslizante (ciclos)** | Palabras bus (sin → con) | Aceleración vs. C | Aceleración vs. sin ventana |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | **418** | 2.279 | 1.031 | 32 → 17 | 0,41× | 2,21× |
| 2 | **800** | 2.285 | 1.032 | 32 → 17 | 0,78× | 2,21× |
| **4** | 1.984 | 2.316 | **1.087** | 32 → 18 | **1,83×** | 2,13× |
| 8 | 5.957 | 2.378 | **1.191** | 32 → 20 | **5,00×** | 2,00× |
| 16 | 16.054 | 2.485 | **1.382** | 32 → 24 | **11,62×** | 1,80× |
| 64 | 76.657 | 9.583 | **3.728** | 128 → 48 | **20,56×** | 2,57× |
| 257 | 320.241 | 40.118 | **13.394** | 544 → 145 | **23,91×** | 3,00× |
| 513 | 644.140 | 77.974 | **25.906** | 1.056 → 273 | **24,86×** | 3,01× |

Sin ventana deslizante ni pesos residentes, el cruce contra C ocurre entre `L = 4` y `L = 8`; con el flujo 1D adaptado, el punto de cruce cae a **`L = 3..4`** y a `L = 513` reduce **`74,1 %`** el tráfico de entrada y **`3,01×`** la latencia frente a la versión sin ventana.

## 2. Capas reales y modelos `CNN1` / `CNN4` (Fajardo et al., 2025)

Todas las `13` capas `Conv1D` (`C0..C12`) coincidieron byte a byte (`0` discrepancias en FNV-1a frente a [reference.py](../afib_profile/reference.py)) ([afib_conv1d_layers.csv](results/xsim-O3/afib_conv1d_layers.csv), [afib_models_accelerated.csv](results/xsim-O3/afib_models_accelerated.csv)):

| Modelo | `Conv1D` CPU | `Conv1D` HW 1D | Aceleración `Conv1D` | Resto en CPU (`Add`/`ReLU`/`Pool`/`Dense`) | Total fin a fin (`100 MHz`) | Aceleración fin a fin |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| **CNN1** | 17.951.305 | **721.446** | **24,88×** | 2.688.505 | **3.409.951** (**34,10 ms**) | **6,05×** |
| **CNN4** | 47.348.068 | **1.361.074** | **34,79×** | 3.925.236 | **5.286.310** (**52,86 ms**) | **9,70×** |

## 3. Síntesis OOC en Vivado 2024.2 (`100 MHz`, `xc7a100tcsg324-1`)

| Bloque sintetizado (OOC, `100 MHz`) | Slice LUT | FF | DSP48E1 | BRAM tiles | WNS / WHS (ns) |
| --- | ---: | ---: | ---: | ---: | ---: |
| 2D `3×3 8×4` *packed* (`vww-conv3x3-packed-ooc`) | 22.646 | 7.947 | 36 | 0 | +1,406 / +0,202 |
| **1D `16×2` deslizante + puente XBUS–AXI4 (`xlr8ml_axi_conv1d`)** | **3.395** | **4.047** | **36** | **1,5** (`1 RAMB36` + `1 RAMB18`) | **+3,056 / +0,202** |

Sustituir el almacenamiento plano en registros por `1,5` tiles BRAM y un registro de desplazamiento de `46` bytes reduce **`85,0 %`** los LUTs respecto al bloque 2D (incluso contando el puente XBUS–AXI4 dentro de los `3.395` LUTs) y duplica el margen de setup a `100 MHz`.

## Reproducción
- Banco unitario RTL (`2.734` salidas exactas, `0` errores): [tb_conv1d_sliding.sv](tb_conv1d_sliding.sv)
- Oráculo y firmware encadenado completo `CNN1` en C/host: `validate_e2e.py` y `firmware_e2e/main.c`
- Simulación SoC XSim completa y validación: `.\experiments\afib_1d\run.ps1`
- Síntesis OOC Vivado: `vivado -mode batch -nojournal -source .\experiments\afib_1d\synthesize_ooc.tcl -tclargs <out>`
- SoC integrado Nexys A7-100T (XSim E2E `3,67M` ciclos / `36,75 ms`, bitstream `100 MHz` y potencia SAIF): ver [board/neorv32_bringup/README.md](../../board/neorv32_bringup/README.md#acelerador-afib-conv1d-162-en-el-soc-bloque-d)
