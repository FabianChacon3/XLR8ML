# Confirmación de latencia mínima de CNN1, punto de cruce de `+Vec` y siguiente cuello de botella

Estudio complementario sobre la implementación existente de la Variante C (`+Vec` por memoria compartida DMEM en `experiments/afib_vec_transport`), ejecutado en **Vivado/Vitis 2024.2** y **XSim** a **100 MHz** con la misma red AFib CNN1 (semilla `0x20261201`, GCC de Vitis 2024.2 con `-O3`, `PIPE_DSP=1`, `AFIB_VEC_EN=true`, scratchpad `32×2`).

> **Alcance de la evidencia:** todos los ciclos, transacciones RTL y paridades de este documento se obtuvieron en **simulación conductual XSim 2024.2 a 100 MHz**. Las métricas físicas de LUT/FF/BRAM/DSP y cierre temporal referenciadas corresponden a **síntesis y P&R estático en Vivado 2024.2** archivados en [`results/dmem-impl`](results/dmem-impl/). **No existe validación física en placa Nexys A7-100T** (no se dispone de tarjeta física; la prueba en hardware real y medidas con UART/osciloscopio quedan pendientes).

---

## 0. Control de versiones y conservación del repositorio

- **Repositorio original intacto:** `C:\Users\Fabia\Desktop\XLR8ML_Impl`
  - Rama original: `parte2/afib-dataflow`
  - Commit de partida: `40a8ca0c28183395350d246e2d57fd6dbd145410`
  - Modificación local preservada: `M board/neorv32_bringup/README.md` (`git diff | sha1sum = 03b6c1d899ae44c482850baa88335b2043ef3681`)
  - Resultados y bitstreams archivados (`results/cpu-final`, `results/mmio-final`, `results/dmem-final`, `results/dmem-impl`, `results/mmio-historical`, etc.): intactos.
- **Worktree separado del estudio:** `C:\Users\Fabia\Desktop\XLR8ML_Impl_afib_minimal_sweep`
  - Rama local nueva: `parte2/afib-vec-minimal-sweep`
  - Commit del arnés (modo mínimo + barrido + script de gráfica): `12c8ecd`
  - Commit de resultados, CSV, logs de XSim, gráfica y documentación: siguiente commit local sobre `12c8ecd` (ver `git log --oneline -n 3`).
- **Herramientas:** Vivado/Vitis 2024.2 con los scripts Tcl propios del proyecto (`build.tcl`, `run.ps1`, `validate.py`); no se usaron scripts externos que requieren Vivado 2025.2/2026.1.

---

## 1. Confirmación de latencia de CNN1 con medición mínima

### 1.1 Qué incluye y qué excluye la ventana medida

El modo `-Minimal` (`-DAFIB_MINIMAL_BENCH` en [`firmware/main.c`](firmware/main.c)) elimina toda la instrumentación por palabra y por operador y toma **exactamente dos lecturas de `mcycle`**: `t_start` justo antes de la primera capa (`Red 1`) y `t_end` justo después de la capa `Dense(1026→3)`:

- **Incluido dentro de `[t_start, t_end]`:** los **55 operadores completos de CNN1** (`19 Conv1D`, `9 MaxPool`, `8 AvgPool`, `9 PreAct ReLU`, `9 Residual Add`, `1 Dense`), el sondeo mínimo de `REG_STATUS` / `REG_VDMEM_CTRL` necesario para que el acelerador termine cada operación, y la generación determinista de pesos y parámetros de cuantización por capa con la semilla `0x20261201` (idéntica en los cuatro casos).
- **Excluido de `[t_start, t_end]`:** el llenado inicial de la entrada `buf0`, la huella FNV-1a final sobre los 3 logits y toda impresión por UART.
- **Conteo de transacciones y verificación:** las transacciones AXI4/MMIO se cuentan exclusivamente en el banco RTL ([`xlr8ml_board_tb.vhd`](xlr8ml_board_tb.vhd), línea `AFIB_RTL_COUNTS`), sin contadores de software en los accesos. La paridad byte a byte detallada se mantiene en las corridas instrumentadas aparte (`results/{cpu,mmio,dmem}-final`), y en cada corrida mínima [`validate.py`](validate.py) verifica coincidencia exacta contra el oráculo Python (`logits = [46, 1, 1]`, `h_final = 2079136771 / 0x7bed1c03`).

### 1.2 Resultados mínimos de CNN1 (4 casos en XSim 2024.2 @ 100 MHz)

| Caso | Descripción | Ciclos mínimos | Latencia @ 100 MHz | Acel. vs C puro | Acel. vs A | Acel. vs B | MMIO RTL (R / W) | Logits / `h_final` | Evidencia |
|---|---|---:|---:|---:|---:|---:|---:|---|---|
| **C puro (`c_pure`)** | Toda la red CNN1 en C sobre NEORV32 | `20.896.376` | 208,96 ms | `1,00×` | `0,14×` | `0,04×` | `0 / 0` | `[46, 1, 1]` / `7bed1c03` | [CSV](results/minimal-c-pure/minimal.csv) · [Log](results/minimal-c-pure/simulation.log) |
| **Variante A (`cpu`)** | Conv1D scratchpad HW; ReLU, pooling y residual en CPU | `2.840.988` | 28,41 ms | `7,36×` | `1,00×` | `0,29×` | `5.521 / 953` | `[46, 1, 1]` / `7bed1c03` | [CSV](results/minimal-cpu/minimal.csv) · [Log](results/minimal-cpu/simulation.log) |
| **Variante B (`mmio`)** | Conv1D scratchpad HW; `+Vec` por bus MMIO | `829.961` | 8,30 ms | `25,18×` | `3,42×` | `1,00×` | `15.267 / 14.386` | `[46, 1, 1]` / `7bed1c03` | [CSV](results/minimal-mmio/minimal.csv) · [Log](results/minimal-mmio/simulation.log) |
| **Variante C (`dmem`)** | Conv1D scratchpad HW; `+Vec` por puerto compartido DMEM | **`394.370`** | **3,94 ms** | **`52,99×`** | **`7,20×`** | **`2,10×`** | **`7.355 / 1.130`** | `[46, 1, 1]` / `7bed1c03` | [CSV](results/minimal-dmem/minimal.csv) · [Log](results/minimal-dmem/simulation.log) |

Resumen consolidado en CSV: [`results/minimal-summary.csv`](results/minimal-summary.csv).

> **Observación sobre lecturas RTL (`RTL_R`):** el número de escrituras MMIO en modo mínimo es **exactamente idéntico** al de las corridas archivadas (`953`, `14.386`, `1.130`). Las lecturas RTL en `cpu` (`5.521` vs `3.286`) y `dmem` (`7.355` vs `4.969`) son ligeramente mayores porque, al quitar los contadores de software del bucle `while (!(regs[REG_STATUS] & 1U))`, el lazo de sondeo gira más rápido y consulta `REG_STATUS` más veces durante la misma latencia de hardware.

### 1.3 Comparación frente a las cifras archivadas e impacto de quitar la instrumentación

| Variante | Archivada instrumentada (`summary.csv`) | Medición mínima (`minimal-summary.csv`) | Diferencia | Motivo del cambio |
|---|---:|---:|---:|---|
| **A (`cpu`)** | `2.927.600` | `2.840.988` | `−86.612` (`−2,96 %`) | Solo se quitan lecturas `mcycle` por capa y por tesela de Conv1D; los 35 operadores en CPU no tenían contadores por palabra. |
| **B (`mmio`)** | `1.769.755` | `829.961` | `−939.794` (`−53,10 %`) | **Caída fuerte:** la versión instrumentada leía `mcycle` 4 veces e incrementaba contadores SW dentro de **cada palabra de 32 bits** de los 35 bucles MMIO (`13.433` escrituras + `9.746` lecturas). |
| **C (`dmem`)** | `513.539` | **`394.370`** | `−119.169` (`−23,21 %`) | Se eliminan `mcycle` por capa/tesela, lectura de `REG_CYCLES` por tesela/operador y sobrecarga de estructura de perfilado. |

Cómo cambia la ventaja relativa al eliminar la instrumentación por palabra:
- **C frente a B (`dmem` vs `mmio`):** baja de **`3,45×` (−70,98 %)** en el experimento instrumentado a **`2,10×` (−52,48 %)** en medición mínima. Aunque la instrumentación inflaba el costo de B en `939.794` ciclos, **la ganancia real de C sigue siendo decisiva**: ahorra `435.591` ciclos reales (de `8,30 ms` a `3,94 ms`) y reduce las escrituras MMIO en **−92,1 %** (`14.386 → 1.130`).
- **C frente a A (`dmem` vs `cpu`):** **sube** de `5,70×` (−82,46 %) a **`7,20×` (−86,12 %)** porque C se beneficia proporcionalmente más que A al eliminar el perfilado por tesela de Conv1D.
- **B frente a A (`mmio` vs `cpu`):** **sube** de `1,65×` (−39,55 %) a **`3,42×` (−70,79 %)**.
- **C mínima frente al control histórico B (`mmio-historical`, `1.253.126` ciclos con huellas intermedias):** **`3,18×` (−68,53 %)** (y nótese que los `423.165` ciclos entre `mmio-historical` y `minimal-mmio` corresponden principalmente a las 55 huellas FNV intermedias dentro de la ventana histórica).
- **C frente a C puro (`c_pure`):** **`52,99×` (−98,11 %)** (`208,96 ms → 3,94 ms`).

---

## 2. Barrido aislado: desde qué tamaño compensa usar `+Vec`

### 2.1 Diseño del barrido y diferencia frente a las pruebas de bordes

El modo `-Workload SWEEP` (`-DAFIB_SWEEP_BENCH` en [`firmware/main.c`](firmware/main.c)) mide en aislamiento **46 combinaciones** de tamaño y canales (`24` de `residual_add` y `22` de `preact_relu`), comparando en el mismo binario y con datos deterministas las tres rutas (**CPU**, **`+Vec` MMIO** y **`+Vec` DMEM**), registrando:
- longitud (`length`), canales (`channels`), bytes totales (`bytes`),
- ciclos totales de cada ruta **incluyendo arranque, configuración y espera** (2 lecturas de `mcycle` por ruta, sin contadores SW en el camino medido),
- ciclos puros del núcleo RTL de DMEM (`REG_VDMEM_CYCLES`),
- transacciones MMIO por ruta y reconciliación global exacta con el banco RTL (`AFIB_RTL_COUNTS = 3.080 R / 4.341 W`),
- paridad byte a byte (`0` errores en los 46 puntos) y huella exacta `0af3b3cd` en la forma CNN4 `residual_add(65,16)`.

> **Distinción explícita respecto a las pruebas de bordes existentes:** el banco [`tb_vec_dmem_edges.vhd`](tb_vec_dmem_edges.vhd) (`results/dmem-edges/simulation.log`, `83` casos / `1.024` bytes) valida **corrección funcional** (colas de 1–3 bytes con `wstrb`, preservación de bytes canario `0xA5`, extremos INT8 `−128..127` y rechazos `SLVERR` ante direcciones desalineadas o `count=0`). El barrido `-Workload SWEEP` (`results/sweep-crossover/`) es un **experimento de rendimiento** para localizar el punto de cruce de latencia entre CPU, MMIO y DMEM.

![Punto de cruce de residual_add y preact_relu en XSim 2024.2 @ 100 MHz](results/sweep-crossover/crossover-cycles.png)

Datos completos de los 46 puntos: [`results/sweep-crossover/sweep.csv`](results/sweep-crossover/sweep.csv) · Log XSim: [`results/sweep-crossover/simulation.log`](results/sweep-crossover/simulation.log) · Script de gráfica: [`plot_crossover.py`](plot_crossover.py).

### 2.2 Menor tamaño ganador por ruta y efecto de la forma

| Operación | Condición de forma | Ganador CPU | Ganador `+Vec` MMIO | Ganador `+Vec` DMEM (permanente) | Explicación de hardware |
|---|---|---|---|---|---|
| **`residual_add`** | Cualquier `ch` (`1`, `2`, `16`) | **Nunca** (ni en `1 B`: `150` vs `70`/`87`) | `1 B` (`70`), `2 B` (`83`), `4 B` (`77`) | **Desde `6 B`** (`87` vs `155` MMIO, `681` CPU) — y también en la **cola de `3 B`** (`87` vs `94`) | Con 1 palabra alineada (`1, 2, 4 B`), MMIO no requiere registros de configuración (`2` escrituras + `1` lectura) mientras DMEM escribe `4` registros (`SRC_A/B`, `DST`, `CTRL`) + `1` sondeo (`87` ciclos). En `3 B` (`bytes mod 4 == 3`), el `wstrb` en hardware de DMEM supera al desempaquetado byte a byte en software de MMIO (`87` vs `94`). Desde `6 B` (`≥ 2` palabras), DMEM amortiza su arranque y gana siempre. |
| **`preact_relu`** | **`ch = 1`** | **Nunca** (ni en `1 B`: `252` vs `211`/`165`) | **Nunca** | **Desde `1 B`** (`165` vs `211` MMIO, `252` CPU) | Con `ch = 1`, DMEM activa `vd_flag=1` y solo programa 1 canal de parámetros de cuantización (`7` escrituras MMIO en total), mientras el camino MMIO alterna canales y exige escribir ambos (`8` escrituras). |
| **`preact_relu`** | **`ch = 2` (CNN1)** | **Nunca** (ni en `2 B`: `310` vs `222`/`242`) | `2 B` (`222` vs `242`), `4 B` (`208` vs `242`) | **Desde `6 B`** (`242` vs `271` MMIO, `646` CPU) | Ambos caminos programan los `7` registros de cuantización de 2 canales; DMEM añade `3` escrituras (`SRC_A`, `DST`, `CTRL` = `10` escrituras), por lo que pierde por `20–34` ciclos en `1` sola palabra (`2–4 B`), y gana de forma permanente desde `2` palabras (`6 B`). |

- **Invariancia por canales en `residual_add`:** las formas `ch = 2` y `ch = 16` con igual tamaño en bytes (`16, 32, 64, 256 B`) arrojan exactamente los mismos ciclos en MMIO (`251, 483, 947, 3.731`) y en DMEM (`110, 133, 156, 409`); solo importa el número de bytes y el residuo `bytes mod 4` en tensores de `≤ 4 B`.
- **Sensibilidad por forma en `preact_relu`:** el punto de cruce sí depende de `ch` (`1 B` para `ch = 1` frente a `6 B` para `ch = 2`) porque la cuantización por canal cambia el costo fijo de configuración.

### 2.3 Puntos representativos (del tamaño mínimo a formas reales de CNN1 y CNN4)

| Operación | Forma (`len×ch`) | Bytes | CPU (ciclos) | MMIO (ciclos) | DMEM (ciclos) | DMEM núcleo RTL | MMIO R/W | DMEM R/W | Acel. DMEM/MMIO | Acel. DMEM/CPU | Ganador |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| `residual_add` | `1×1` | 1 | `150` | **`70`** | `87` | `5` | `1 / 2` | `1 / 4` | `0,80×` | `1,72×` | `mmio` |
| `residual_add` | `3×1` | 3 | `363` | `94` | **`87`** | `5` | `1 / 2` | `1 / 4` | `1,08×` | `4,17×` | `dmem` |
| `residual_add` | `2×2` | 4 | `468` | **`77`** | `87` | `5` | `1 / 2` | `1 / 4` | `0,89×` | `5,38×` | `mmio` |
| `residual_add` | `3×2` | 6 | `681` | `155` | **`87`** | `10` | `2 / 4` | `1 / 4` | `1,78×` | `7,83×` | `dmem` |
| `residual_add` | `32×2` | 64 | `6.870` | `947` | **`156`** | `80` | `16 / 32` | `4 / 4` | `6,07×` | `44,04×` | `dmem` |
| `residual_add` | `513×2` (CNN1 Blue) | 1.026 | `109.306` | `14.945` | **`1.375`** | `1.285` | `257 / 514` | `57 / 4` | `10,87×` | `79,50×` | `dmem` |
| `residual_add` | **`65×16` (CNN4)** | 1.040 | `110.801` | `15.099` | **`1.375`** | `1.300` | `260 / 520` | `57 / 4` | **`10,98×`** | **`80,58×`** | `dmem` |
| `residual_add` | **`1025×2` (CNN1 Red2)** | 2.050 | `218.361` | `29.793` | **`2.640`** | `2.565` | `513 / 1.026` | `112 / 4` | **`11,29×`** | **`82,71×`** | `dmem` |
| `preact_relu` | `1×1` | 1 | `252` | `211` | **`165`** | `16` | `1 / 8` | `1 / 7` | `1,28×` | `1,53×` | `dmem` |
| `preact_relu` | `1×2` | 2 | `310` | **`222`** | `242` | `17` | `1 / 8` | `2 / 10` | `0,92×` | `1,28×` | `mmio` |
| `preact_relu` | `2×2` | 4 | `485` | **`208`** | `242` | `19` | `1 / 8` | `2 / 10` | `0,86×` | `2,00×` | `mmio` |
| `preact_relu` | `3×2` | 6 | `646` | `271` | **`242`** | `21` | `2 / 9` | `2 / 10` | `1,12×` | `2,67×` | `dmem` |
| `preact_relu` | **`513×2` (CNN1 Blue)** | 1.026 | `80.985` | `12.256` | **`1.254`** | `1.041` | `257 / 264` | `46 / 10` | **`9,77×`** | **`64,58×`** | `dmem` |
| `preact_relu` | **`1025×2` (CNN1 Blue0)** | 2.050 | `161.240` | `24.288` | **`2.289`** | `2.065` | `513 / 520` | `91 / 10` | **`10,61×`** | **`70,44×`** | `dmem` |

**Regla práctica para el firmware:** en cualquier tensor real de CNN1 o CNN4 (todos tienen `≥ 1.026 B`), **`+Vec` DMEM siempre conviene** (entre `9,8×` y `11,3×` más rápido que MMIO y entre `65×` y `83×` más rápido que CPU). Solo en micro-tensores de una sola palabra (`≤ 4 B`) de `residual_add` o `preact_relu(ch=2)` (salvo la cola de `3 B`) gana MMIO; CPU no gana en ningún caso.

---

## 3. Siguiente cuello de botella en la Variante C (`394.370` ciclos)

### 3.1 Distribución del tiempo total de CNN1 en Variante C

Combinando la medición mínima (`394.370` ciclos), la cifra no instrumentada de Conv1D del control histórico (`181.245` ciclos, sobre el mismo hardware Conv1D `32×2` y el mismo lazo sin contadores por tesela) y el perfil existente de [`results/dmem-final/cycles.csv`](results/dmem-final/cycles.csv):

| Fase de CNN1 en Variante C | Ciclos estimados en ventana mínima | % de `394.370` | Fuente y precisión |
|---|---:|---:|---|
| **Conv1D (19 capas, 467 teselas de `32×2`)** | **`~181.245`** (`232.275` instrumentados) | **`~46,0 %`** | Medido sin instrumentación por tesela en `mmio-historical` (mismo hardware Conv1D); sigue siendo la **fase #1**. |
| **Capa `Dense(1026→3)` en CPU** | **`83.428`** | **`21,2 %`** | Medido en `dmem-final/cycles.csv` (sin instrumentación interna por elemento). Es la **fase #2 de la red**. |
| **Generación sintética de pesos/qparams + control en bucle** | `~80.000–85.000` | `~20–21 %` | Diferencia residual en ventana mínima (`fill_i8`/`fill_qparams` por capa); en despliegue real los pesos estarán en memoria y este costo desaparecería casi por completo. |
| **35 operadores `+Vec` DMEM (`MaxPool`, `AvgPool`, `PreAct`, `ResAdd`)** | `~45.000–50.182` (`38.151` núcleo RTL) | **`~11–13 %`** | Ya resuelto: el núcleo RTL puro representa solo el `9,67 %` de los `394.370` ciclos. |

**Conclusión primaria:** sí, **Conv1D sigue siendo con claridad la fase más costosa de la variante C** (`~46 %` del total medido, y cerca de **`~59 %` del cómputo real de la red** si se excluye la generación sintética de pesos en bucle).

### 3.2 Desglose interno de Conv1D (conservando los costos medidos en conjunto)

A partir de [`results/dmem-final/cycles.csv`](results/dmem-final/cycles.csv) (`19` capas Conv1D, `467` teselas totales de `32` posiciones × `2` canales, `232.275` ciclos instrumentados) y la semántica exacta de [`firmware/main.c`](firmware/main.c) y [`xlr8ml_axi_conv1d_target.vhd`](xlr8ml_axi_conv1d_target.vhd):

| Componente medido en `cycles.csv` | Ciclos (19 capas / 467 teselas) | % de Conv1D | Qué incluye exactamente (y qué se midió en conjunto) |
|---|---:|---:|---|
| `setup_cycles` | `13.871` | `5,97 %` | Configuración por capa (`REG_SHAPE`, parámetros de cuantización, carga de pesos por MMIO, `REG_SPAD_IN/OUT`, `fence`). Se paga solo `19` veces. |
| `move_in_cycles` | `33.103` | `14,25 %` | En modo scratchpad **no hay transferencias AXI aquí**: es puro cálculo en CPU de la ventana de entrada por tesela (`need_end`, `need_words`, `input_words`, `~70,9` ciclos/tesela). |
| `move_out_wait_compute_cycles` *(ventana conjunta)* | **`162.283`** | **`69,87 %`** | **Se mide en conjunto** desde `REG_START` hasta terminar el sondeo y leer `REG_CYCLES`. Contiene dos partes separables con los datos actuales: |
| ↳ `core_cycles` *(medido aparte vía `REG_CYCLES`)* | `59.063` | `25,43 %` | **Solo cómputo MAC del arreglo sistólico** (`core_start → core_done`, `~126,5` ciclos/tesela). Representa apenas el **`36,40 %`** de la espera por tesela. |
| ↳ `move_out_wait_compute − core` *(medido en conjunto)* | **`103.220`** | **`44,44 %`** | **Agrupa conjuntamente** (sin desglose individual en `cycles.csv`): escritura `REG_START`, lectura de activaciones desde DMEM al *ring buffer* (`spad_inputs`), **requantización serial de 1 byte/ciclo** (`xlr8ml_vww_requant`, `64` bytes/tesela), escritura de salida a DMEM (`spad_writing`), **sondeo de estado en CPU** (`2.819` sondeos ≈ `6,0`/tesela) y lectura de `REG_CYCLES`. |
| `other_cycles` | `23.018` | `9,91 %` | Control del bucle externo por tesela y sobrecarga de `mcycle` del perfilado (desaparece en modo mínimo). |
| **Total Conv1D (instrumentado)** | **`232.275`** | **`100,00 %`** | Sin instrumentación por tesela: `~181.245` ciclos (`−51.030` ciclos de perfilado/`REG_CYCLES`). |

### 3.3 Qué optimizar después (decisión basada en datos)

1. **Prioridad 1 — Eliminar el costo no-MAC por tesela dentro de Conv1D (`103.220` + `33.103` ciclos):** el arreglo MAC solo trabaja `59.063` ciclos (`~25 %` de Conv1D). Antes de cambiar el RTL, conviene exponer en una prueba rápida los contadores ya presentes en el puerto RTL (`requant_cycles_o` y ciclos de `spad_inputs`/`spad_writing`) para separar con precisión la requantización serial frente al sondeo CPU. Con la arquitectura actual, las dos palancas de mayor impacto son:
   - **Modo *auto-tile* por capa en RTL** (la CPU lanza 1 sola vez por capa en lugar de `467` veces por tesela): elimina los `33.103` ciclos de cálculo de ventanas en CPU (`move_in_cycles`), los `467` arranques `REG_START` y la gran mayoría de los `2.819` sondeos de estado.
   - **Solapar o paralelizar la requantización y escritura DMEM de salida (`xlr8ml_vww_requant`)** con la carga/MAC de la tesela siguiente (hoy corren estrictamente en serie: `spad_inputs → MAC → 64 ciclos de requant → spad_writing`).
2. **Prioridad 2 — Acelerar `Dense(1026→3)` (`83.428` ciclos, `21,2 %` de C mínima):** hoy una sola capa densa en CPU cuesta **casi el doble** que los 35 operadores `+Vec` juntos (`~45–50k`). Reutilizar el puerto DMEM compartido y el multiplicador/requantizador existente para ejecutar el producto punto INT8 de la cabeza final podría recortar otros `~75k` ciclos (`~19 %` del E2E mínimo) con muy bajo costo de LUT.

---

## 4. Comandos de reproducción

Desde la raíz del worktree `C:\Users\Fabia\Desktop\XLR8ML_Impl_afib_minimal_sweep` (con Vivado/Vitis 2024.2 y Python en `PATH`):

```powershell
# 1. Confirmación mínima de CNN1 (4 casos, 2 lecturas mcycle, XSim 2024.2 @ 100 MHz)
.\experiments\afib_vec_transport\run.ps1 -Variant dmem   -Minimal -Simulate -OutputDir .\experiments\afib_vec_transport\results\minimal-dmem
.\experiments\afib_vec_transport\run.ps1 -Variant mmio   -Minimal -Simulate -OutputDir .\experiments\afib_vec_transport\results\minimal-mmio
.\experiments\afib_vec_transport\run.ps1 -Variant cpu    -Minimal -Simulate -OutputDir .\experiments\afib_vec_transport\results\minimal-cpu
.\experiments\afib_vec_transport\run.ps1 -Variant c_pure -Minimal -Simulate -OutputDir .\experiments\afib_vec_transport\results\minimal-c-pure

# 2. Barrido aislado de punto de cruce (46 puntos: residual_add + preact_relu)
.\experiments\afib_vec_transport\run.ps1 -Variant dmem -Workload SWEEP -Simulate -OutputDir .\experiments\afib_vec_transport\results\sweep-crossover

# 3. Regenerar la gráfica ciclos vs tamaño
python .\experiments\afib_vec_transport\plot_crossover.py `
  .\experiments\afib_vec_transport\results\sweep-crossover\sweep.csv `
  .\experiments\afib_vec_transport\results\sweep-crossover\crossover-cycles.png
```
