# Hito 1 (v2) — Modelo Físico Predictivo de Caja Blanca (5 Rutas de Transporte + *What-If* Hito 2)

Modelo analítico unificado, **físicamente restringido (`NNLS ≥ 0`, cero coeficientes negativos)** y **validado sin fugas de datos** para **`NEORV32-SoC` (`xc7a100tcsg324-1 @ 100 MHz`)**.

### ¿Qué estima exactamente este modelo?
Dado un operador o una red completa (`Conv1D`, `+Vec`, `Dense`, transferencia de pesos), el modelo predice en ciclos exactos de reloj (`100 MHz`):
1. **Latencia *end-to-end* (E2E) por capa y por red** — incluyendo el motor RTL, la carga de BRAM, la preparación real del firmware (`copia CPU IMEM→DMEM`, `setup MMIO`, `launch`, *polling*) y la transferencia externa `DDR2`.
2. **Ruta y geometría óptima de ejecución** — decide automáticamente entre las **5 rutas de transporte** (`R1 CPU`, `R2 Xcfu`, `R3 MMIO`, `R4a/R4b DMEM 32×2 vs 16×4`, `R5 DDR2 Burst DMA`) y determina el punto exacto de cruce (*crossover*).
3. **Energía y eficiencia de primer orden** — anclada a la potencia *post-route* `SAIF` verificada de la variante canónica `A` (`166 mW`, [`power_summary.csv`](../afib_unified_signoff/results/power_summary.csv)).
4. **Proyecciones analíticas *What-If* para el Hito 2** — cuantifica de antemano el techo de aceleración de eliminar la copia `IMEM→DMEM`, fusionar `Conv1D → Pool/ResAdd` en línea y añadir una cola autónoma de descriptores en `DMEM`.

> **Integridad científica:** todas las mediciones provienen exclusivamente de CSV/reportes verificados del repositorio (`afib_array_geometry`, `afib_cnn4_crossover`, `afib_vec_transport`, `axi_dma_probe`, `ddr2_burst_dma`, `afib_unified_signoff` y `design_matrix`). Las mediciones (`measured_xsim`) y las proyecciones *What-If* (`analytical_whatif`) están separadas de forma explícita tanto en tablas como en figuras.

---

## 1. Modelo físico `Conv1D Auto-Tile v2` (Controlador + Firmware E2E)

### 1.1 FSM exacta del motor RTL (`0,0` ciclos de error en 153 filas)
Derivada directamente de [`conv1d_sliding_tile_v2.sv`](../afib_multichannel_autotile/conv1d_sliding_tile_v2.sv) y verificada con **`0,0` ciclos de diferencia máxima** frente a los contadores medidos en las `153` filas (`A`, `C` y `D` × `51` capas de `CNN1`, `CNN4` y `HAR`):

- $\text{tiles} = \lceil L_{\text{out}} / P \rceil \cdot \lceil C_{\text{out}} / Q \rceil$, $\quad T_{\text{run}} = \text{tiles} \cdot C_{\text{in}} \cdot K$, $\quad T_{\text{other}} = 3 \cdot \text{tiles}$
- $T_{\text{preload}}$ por posición ($\text{preload\_len} = (P-1)\cdot\text{stride} + K$, $\text{base\_in} = \text{out\_pos}\cdot\text{stride} - \lfloor (K-1)/2 \rfloor$):
  - $C_{\text{in}} = 1$: $\lfloor(\text{preload\_len} + (\text{base\_in}\bmod 4) + 3)/4\rfloor + 1 + (\text{base\_in}\bmod 4)$
  - $C_{\text{in}} = 2,\ K > 1$: $\lfloor(\text{preload\_len} + (\text{base\_in}\bmod 2) + 1)/2\rfloor + 1 + (\text{base\_in}\bmod 2)$
  - $C_{\text{in}} \ge 4,\ K > 1$: $\lceil C_{\text{in}}/4 \rceil \cdot (\text{preload\_len} + 1)$

### 1.2 Ecuaciones físicas calibradas por `NNLS ≥ 0` (solo en `CNN1 + HAR`, cero datos de `CNN4`)
En lugar de regresión libre (que produce coeficientes negativos sin sentido físico por colinealidad), fijamos los términos físicos de unidad exacta (`1,00 · T_motor` y `1,00 · (in_words + w_words)` por lectura en puerto único de BRAM) y ajustamos únicamente los residuos estrictamente positivos con mínimos cuadrados no negativos exactos (`solve_nnls_exact`):

$$T_{\text{ctrl}} = 1{,}00\cdot T_{\text{motor}} + 1{,}00\cdot (W_{\text{in}} + W_{\text{w}}) + 11{,}25\cdot \text{tiles} + 0{,}665\cdot E_{\text{requant}} + 23{,}68$$

Para la latencia **E2E real por capa** vista por el procesador (`T05`, `firmware_profile.csv`), sumamos el costo físico de preparación del firmware (también calibrado solo en `CNN1 + HAR`):

$$T_{\text{e2e,capa}} = \underbrace{\mathbb{I}_{\text{IMEM}}\cdot 13{,}11\cdot W_{\text{w}}}_{T_{\text{copy}}\ (\text{0 en DMEM})} + \underbrace{(40{,}72\cdot C_{\text{out}} + 112{,}08)}_{T_{\text{setup}}} + \underbrace{15{,}0}_{T_{\text{launch}}} + T_{\text{ctrl}} + \underbrace{28{,}32}_{T_{\text{poll\_tail}}}$$

*(Cada coeficiente del modelo completo está verificado automáticamente mediante aserción `>= 0.0`: **`0` coeficientes negativos**.)*

### 1.3 Validación estricta cero-fugas (`L01–L11` separadas de `L12–L29`)
Las capas `L01–L11` de `CNN4` (`C_out = 2`, `L = 2049, 1025, 513`) comparten exactamente las mismas dimensiones geométricas que `CNN1`. Para evitar cualquier fuga optimista, reportamos por separado esas `11` capas compartidas y las **`18` capas genuinamente inéditas (`CNN4 L12–L29`, con `C_out ∈ {4, 8, 16}` y `L ∈ {513, 257, 129}` nunca vistas en entrenamiento)**:

| Subconjunto (cero datos de `CNN4` en ajuste) | Variante | Capas | MAPE Ctrl (%) | Med. Ctrl (%) | Máx. Ctrl (%) | Error neto Ctrl (%) | MAPE E2E (%) | Error neto E2E (%) |
| :--- | :---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Entrenamiento (`CNN1 + HAR`) | `A` (`32×2`) | 22 | `3,62` | `3,53` | `4,83` | `+1,74` | `2,54` | `+1,04` |
| Entrenamiento (`CNN1 + HAR`) | `C` (`16×4`) | 22 | `1,88` | `1,55` | `4,65` | `−1,20` | `1,35` | `−0,90` |
| `CNN4 L01–L11` (formas compartidas con `CNN1`) | `A` (`32×2`) | 11 | `3,59` | `3,53` | `4,65` | `+3,65` | `6,58` | `−4,10` |
| `CNN4 L01–L11` (formas compartidas con `CNN1`) | `C` (`16×4`) | 11 | `1,63` | `1,55` | `4,65` | `−0,48` | `7,00` | `−4,82` |
| **`CNN4 L12–L29` (OOS estricto — inéditas)** | **`A` (`32×2`)** | **18** | **`2,45`** | **`2,34`** | **`4,22`** | **`−2,33`** | **`3,31`** | **`−1,27`** |
| **`CNN4 L12–L29` (OOS estricto — inéditas)** | **`C` (`16×4`)** | **18** | **`1,87`** | **`1,87`** | **`2,81`** | **`−0,77`** | **`2,08`** | **`−0,25`** |
| **`CNN4 L12–L29` (OOS estricto — inéditas)** | **`D` (adapt.)** | **18** | **`1,87`** | **`1,87`** | **`2,81`** | **`−0,77`** | — | — |

- **Exactitud del selector de geometría (`32×2` vs `16×4`):**
  - **OOS estricto (`CNN4 L12–L29`):** **`18/18` (`100,0 %`)**.
  - **Formas compartidas (`CNN4 L01–L11`):** **`11/11` (`100,0 %`)**.
  - **Global (`CNN1 + CNN4 + HAR`):** **`51/51` (`100,0 %`)**.

![Validación cero-fugas en CNN4](results/01_out_of_sample_validation_v2.png)

---

## 2. Modelos físicos ortogonales `+Vec` (3 rutas) y `Dense` (`CPU` vs `Xcfu`)

Eliminando pares colineales (`bytes` + `words` simultáneos) y usando variables físicas exactas de los bucles reales en `NEORV32` con `NNLS ≥ 0` sobre los `46` puntos medidos de [`sweep.csv`](../afib_vec_transport/results/sweep-crossover/sweep.csv) (partición estratificada `25` entrenamiento / `21` OOS):

| Operador / Ruta | Ecuación física ajustada (`NNLS ≥ 0`, ciclos) | Interpretación microarquitectónica | OOS MAPE (%) | Máx. OOS (%) |
| :--- | :--- | :--- | ---: | ---: |
| `residual_add` · `CPU` | `106,50 · B + 43,97` | Bucle escalar byte a byte (`RV32IM -O3`) | `0,12` | `0,43` |
| `residual_add` · `MMIO` | `58,02 · ⌊B/4⌋ + 12,00 · (B mod 4) + 44,44 · 𝟙(cola) + 18,03` | `58` cyc/palabra `AXI4-Lite` + bucle de cola (`12` cyc/byte) | `0,75` | `4,22` |
| `residual_add` · `DMEM` | `4,99 · ⌈B/4⌉ + 80,93` | Motor Port-B (`5` cyc/palabra) + disparo/poll | `3,90` | `9,10` |
| `preact_relu` (`ch=1`) · `DMEM` | `3,83 · ⌈B/4⌉ + 172,67` | Gana desde `1 B` (`MMIO`: `47,00·W + 1,00·𝟙 + 163,00`) | `2,49`* | `6,12`* |
| `preact_relu` (`ch≥2`) · `DMEM` | `4,01 · ⌈B/4⌉ + 231,77` | Gana desde `6 B` (`MMIO`: `47,00·W + 15,08·𝟙 + 160,93`) | `0,59` (`MMIO`) | `5,80` |
| `Dense` · `CPU` vs `Xcfu` | `27,00·MAC + 433,79` vs `6,75·MAC + 494,79` | Pendiente `27,00 / 6,75 = 4,00×` exacta (`dot4` 4-way SIMD) | — | — |
| `DDR2 Burst Read` (`100 MHz`) | `0,534 · B + 40,15` | Ráfagas `AXI4 INCR` escaladas de `81,25` a `100 MHz` | — | — |

*\*MAPE agregado de `preact_relu` OOS (`10` puntos): `CPU 4,71 %`, `MMIO 0,59 %`, `DMEM 2,49 %`.*

- **Exactitud del clasificador de ganador `+Vec`:** **`20/21` (`95,24 %`) en OOS** y **`44/46` (`95,65 %`) global**. El único desacuerdo ocurre en `residual_add 2 B` (empate técnico `86,5 vs 85,9` cyc predichos sobre `83 vs 87` medidos).
- **Reglas de cruce `MMIO → DMEM`:** `residual_add` favorece `MMIO` solo en `1, 2, 4 B` (1 palabra alineada) y cambia permanentemente a **`DMEM` desde `≥ 6 B`** (y en la cola de `3 B` gracias a `wstrb` HW); `preact_relu` favorece **`DMEM` desde `1 B` (`ch=1`) y `≥ 6 B` (`ch≥2`)**.

![Mapa de regímenes Conv1D y curvas físicas +Vec](results/02_offloading_regime_map.png)

---

## 3. Fronteras consolidadas de las 5 rutas de transporte

Tabla completa exportada en [`results/five_route_crossover_summary.csv`](results/five_route_crossover_summary.csv):

| Ruta | Cuándo conviene | Evidencia medida en el repositorio |
| :--- | :--- | :--- |
| **`R1_CPU`** | Control escalar o fallback donde el *setup* supera al cómputo | `CNN1` C puro: `20,79M` cyc; `AXI-Echo 256 B`: `3.346` cyc |
| **`R2_XCFU`** | Capas `Dense` y preprocesamiento entero sin cruzar bus `AXI` | `Dense(1040→3)`: `3,93×`; `z-score Q12→INT8`: `4,50×` (`+303 LUT, +4 DSP`) |
| **`R3_MMIO`** | `+Vec` de 1 palabra alineada (`≤ 4 B`) | `residual_add 4 B`: `77` vs `87` cyc; `Conv1D` `(8,2→2)`: `23,6×` vs C |
| **`R4a_DMEM_32x2` (`A`)** | `Conv1D` estrechas (`C_out = 2`) y `+Vec ≥ 6 B` (`ch=1` desde `1 B`) | `CNN1`: `103.686` cyc (`166 mW`, `0,172 mJ`, `9,86 GOP/s/W`, `14.754 LUT` deploy) |
| **`R4b_DMEM_16x4 / D`** | `Conv1D` anchas (`C_out ≥ 4`: `CNN4 L12–29` y `HAR`) | `D` vs `A`: `CNN4 −6,84 %`, `HAR −3,75 %`, `CNN1 0 %` (`15.775 LUT`); `C`: `13.689 LUT` |
| **`R5_DDR2_DMA`** | Pesos/tensores mayores que `64 KiB` DMEM o bloques `≥ 1.024 B` | `DMA` interno gana desde `1.024 B`; ráfagas `DDR2` `15,5–16,0×` lectura; *ping-pong* `−13,54 %` |

---

## 4. Ley de Buses y Protocolos (*Roofline* extendido, $I^*$, $B_{\text{cruce}}$ y diseño frente a GPU/ASIC)

La síntesis más generalizable del proyecto surge al expresar todas las rutas medidas (`CPU`, `Xcfu`, `AXI4-Lite`, `DMEM Port B` y `AXI4 Burst DDR2`) bajo una **misma ley física de comunicación y cómputo**:

$$T_{\text{ruta}} = \underbrace{T_{\text{fijo}}(\text{protocolo})}_{\text{setup + launch + poll}} + \max\!\left(\underbrace{\frac{M}{P_{\text{MAC}}}}_{\text{techo de cómputo}},\;\underbrace{\frac{B}{\text{BW}_{\text{protocolo}}}}_{\text{techo de bus/memoria}}\right)$$

*(Cuando no existe solape tipo ping-pong entre transferencia y cómputo, ambos términos se suman en lugar de `max`.)*

De ella se desprenden **dos reglas cerradas de decisión**:

1. **Punto de cruce por tamaño de tensor ($B_{\text{cruce}}$):** determina exactamente a partir de qué tamaño conviene pagar el arranque más alto de una ruta rápida $B$ frente a una ruta lenta $A$:
   $$B_{\text{cruce}} = \frac{T_{\text{fijo},B} - T_{\text{fijo},A}}{\dfrac{1}{\text{BW}_A} - \dfrac{1}{\text{BW}_B}}$$
   Verificado en `+Vec residual_add` (`AXI4-Lite MMIO` vs `DMEM Port B`): $B_{\text{cruce}} = (80{,}93 - 18{,}03)/(14{,}50 - 1{,}25) = \mathbf{4{,}74\text{ B}}$ frente al cruce permanente medido de **`6 B`**.

2. **Intensidad aritmética crítica o rodilla del protocolo ($I^*$):** cuántos `MAC/B` (o `OP/B = 2·MAC/B`) exige una capa para saturar los **`64 MAC @ 100 MHz` (`12,80 GOP/s` pico)** sin quedar ahogada por el bus:
   $$I = \frac{\text{MAC}}{\text{Bytes externos}},\qquad I^* = \frac{P_{\text{MAC}}}{\text{BW}_{\text{protocolo}}}$$
   Si $I < I^*$, la capa es ***memory-bound*** (añadir más DSPs o escalar el arreglo casi no ayuda); si $I > I^*$, es ***compute-bound***.

### 4.1 Ancho de banda efectivo y rodilla $I^*$ por protocolo (`100 MHz`)

Exportado íntegramente desde [`results/protocol_bandwidth_roofline.csv`](results/protocol_bandwidth_roofline.csv):

| Mecanismo / Protocolo | Pendiente (`cyc/B`) | BW efectivo (`100 MHz`) | Rodilla $I^*$ (`MAC/B` / `OP/B`) | Barrera física |
| :--- | ---: | ---: | ---: | :--- |
| **`R1` · CPU escalar (`+Vec`)** | `106,50` | **`0,94 MB/s`** | `6.816` / `13.632` | Bucle escalar byte a byte sin SIMD |
| **`R3` · `AXI4-Lite` (`resadd`)** | `14,50` | **`6,89 MB/s`** | `928` / `1.857` | Sin ráfagas; puente `Wishbone→AXI4-Lite` por palabra |
| **`R3` · `AXI4-Lite` (`preact`)** | `11,75` | **`8,51 MB/s`** | `752` / `1.504` | Sin ráfagas; *streaming* palabra a palabra |
| **`R5` · `DDR2` *single-beat* (`1 KiB`)** | `8,93` | **`11,20 MB/s`** | `571` / `1.143` | Transacción bloqueada beat a beat (`81,25→100 MHz`) |
| **`R4` · Copia CPU `IMEM→DMEM`** | `3,28` | **`30,50 MB/s`** | `210` / `420` | Acelerador sin acceso directo a `IMEM` |
| **`R4` · `DMEM Port B` (`+Vec resadd`)** | `1,25` | **`80,15 MB/s`** | `80` / `160` | Motor 32-bit (`11,6×` sobre `AXI4-Lite` en pendiente) |
| **`R4` · `DMEM Port B` (`+Vec preact`)** | `1,00` | **`99,72 MB/s`** | `64` / `128` | Motor 32-bit (`11,7×` sobre `AXI4-Lite` en pendiente) |
| **`R5` · `DDR2 AXI4 Burst` (`1 KiB` / asint.)** | `0,58` / `0,53` | **`173,3` / `187,4 MB/s`** | `37`–`34` / `74`–`68` | Ráfagas `AXI4 INCR` (**`15,5×`** vs *single-beat*) |
| **`R4` · `DMEM Port B` (`Auto-Tile`)** | `0,25` | **`400,00 MB/s`** | **`16` / `32`** | Techo físico BRAM 32-bit a `100 MHz` (**`58,0×`** vs `AXI4-Lite`) |
| **`R2` · `Xcfu dot4` (`Dense`)** | *en pipeline* | **0 bytes en bus** | — | `6,75` vs `27,00` cyc/MAC (**`4,00×`** exacto) |

*Intensidades aritméticas reales medidas (`2·MAC / (in + w + out)`):* `Dense(1040→3)` = **`1,50 OP/B`**; capas `CNN1` = **`21,1–31,7 OP/B`** (total red `29,0 OP/B`); capas `CNN4` = **`21,1–124,5 OP/B`** (total red `59,7 OP/B`); capas `HAR` = **`34,2–57,0 OP/B`** (total red `48,5 OP/B`).

![Roofline extendido por protocolo y barreras de bus](results/04_protocol_roofline_and_bus_walls.png)

### 4.2 ¿Cómo vence una GPU estas barreras? (no es solo frecuencia)
Además de correr a `1,5–2,5 GHz` (`15–25×` más que `100 MHz`), una GPU supera las mismas 4 barreras físicas por arquitectura (pagando `200–700 W` frente a **`0,166 W`** en Artix-7):
1. **Ancho de bus masivo:** buses de `256–5.120` bits (`GDDR6X`/`HBM3`, `1–3 TB/s`) frente a `32` bits (`400 MB/s`).
2. **Ocultamiento de latencia por SIMT:** cambia entre miles de *warps* en `1` ciclo mientras espera DRAM, evitando el *polling* bloqueante.
3. **Ráfagas coalescidas + *Shared Memory*:** nunca mueve palabras aisladas como `AXI4-Lite`; reutiliza tiles desde memoria rápida en chip (análogo a `DMEM/BRAM`).
4. **Colas de comandos y fusión de kernels (*CUDA Graphs*, *FlashAttention*):** elimina la escritura de registros capa por capa y evita viajes intermedios a memoria.

### 4.3 Las 5 reglas de diseño FPGA/ASIC y dónde está `XLR8ML`

| Barrera física | Regla arquitectónica estándar (Eyeriss / NVDLA / Gemmini) | Estado en `XLR8ML` |
| :--- | :--- | :--- |
| 1. `AXI4-Lite` ahoga datos (`7–8 MB/s`) | Separar plano de control (`AXI4-Lite`) del plano de datos (`BRAM` / *stream*) | **Resuelta** (`DMEM Port B`: `400 MB/s`, `58×`) |
| 2. Memoria externa *single-beat* (`11 MB/s`) | `DMA` con ráfagas `AXI4 INCR` + doble búfer *ping-pong* | **Resuelta en prototipo** (`187 MB/s`, `15,5–16×`, `−13,5 %`) |
| 3. Operadores de baja $I$ (`Dense`, `z-score`) | Unidades SIMD en el pipeline del core (`Xcfu`, `0` bus) | **Resuelta** (`Z2_xcfu`: `3,93×–4,50×`) |
| 4. Viajes intermedios (`VDMEM` `22–39 %`) | **Fusión de capas en *streaming*** (`Conv1D → ReLU → Pool/ResAdd`) | **Siguiente paso → Hito 2A** |
| 5. CPU atada a copias (`16–18 %`) y `setup` (`5 %`) | **Cola autónoma de descriptores en `DMEM`** + acceso directo a pesos | **Siguiente paso → Hito 2B** |

---

## 5. Diagnóstico E2E medido y proyección analítica *What-If* para Hito 2

El perfilado de fases verificado ([`phase_comparison.csv`](../afib_array_geometry/results/campaigns/f680af4a/phase_comparison.csv) y [`summary.csv`](../afib_array_geometry/results/campaigns/f680af4a/summary.csv)) revela que el motor MAC puro consume solo **`26,2 %` (`CNN1`), `35,6 %` (`CNN4`) y `13,8 %` (`HAR`)** de la inferencia E2E en la variante canónica `A`. El resto lo dominan:
- **`Vector VDMEM`** (ida y vuelta a `DMEM` para `ReLU/Pool/ResAdd`): **`39,3 %` en `CNN1`**, **`22,2 %` en `CNN4`**;
- **`Copia CPU IMEM→DMEM`** (pesos fuera de `DMEM`): **`17,7 %` en `CNN4` (`51.700` cyc)**, **`15,7 %` en `HAR` (`11.331` cyc)**;
- **`Setup + Launch + Poll` por capa**: **`5,1 %` en `CNN4` (`14.816` cyc)**;
- **`Dense (Xcfu) + control/resto`**: **`60,9 %` en `HAR` (`43.983` cyc)**.

Con base en esos bloques medidos, [`results/whatif_hito2_projections.csv`](results/whatif_hito2_projections.csv) evalúa analíticamente (anclado sobre `D` adaptativa y potencia de primer orden `166 mW` `SAIF`) el impacto esperado de **Hito 2** (*fusión de capas en línea `Conv1D → Pool/ResAdd` + cola autónoma de descriptores en `DMEM` + pesos residentes/`DDR2 ping-pong`*):

| Red | `A` medido (`XSim`) | `D` medido (`XSim`) | `W1` Sin copia `IMEM` (*What-If*) | `W2` Fusión 65 % `VDMEM` (*What-If*) | `W4` Hito 2 Conservador (*What-If*) | `W4` Hito 2 Optimista (*What-If*) | Eficiencia est. `W4` (`166 mW`) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **`CNN1`** | `103.686` (`1,00×`) | `103.686` (`1,00×`) | `103.686` (`1,00×`) | `77.218` (`1,34×`) | **`73.850` (`1,40×`)** | **`65.508` (`1,58×`)** | `13,8–15,6 GOP/s/W` |
| **`CNN4`** | `292.458` (`1,00×`) | `272.445` (`1,07×`) | `220.745` (`1,33×`) | `230.166` (`1,27×`) | **`166.604` (`1,75×`)** | **`152.897` (`1,91×`)** | `22,4–24,4 GOP/s/W` |
| **`HAR`** | `72.168` (`1,00×`) | `69.459` (`1,04×`) | `58.128` (`1,24×`) | `68.294` (`1,06×`) | **`54.978` (`1,31×`)** | **`54.502` (`1,32×`)** | `5,1–5,2 GOP/s/W` |

> **Lectura directa para arquitectura (Hito 2):** en `CNN4`, escalar el arreglo a `8×8` o cambiar geometría sola rinde `< 7 %`, mientras que eliminar el tráfico intermedio (`W1` + fusión `W2` + cola de descriptores `W3`) proyecta **`1,75×–1,91×` E2E** con el mismo presupuesto de `DSP`. En `HAR`, la ganancia está acotada a `~1,32×` porque el `61 %` del tiempo está fuera de `Conv1D/VDMEM`.

![Diagnóstico E2E medido y proyección analítica What-If para Hito 2](results/03_whatif_bottleneck_and_hito2.png)

---

## 6. Relación con el estado del arte (2025–2026)

- **Sabatini et al. (2026):** extiende el modelado de puntos de cruce CPU–FPGA a un SoC RISC-V abierto en Artix-7 con **5 rutas reales de transporte**, ecuaciones físicas no negativas (`NNLS ≥ 0`) y validación cero-fugas incluyendo la preparación de firmware (`copy + setup`).
- **Colombo et al. (2026):** formaliza *matching architecture to workload* con una regla cerrada que clasifica `18/18` (`100 %`) capas OOS inéditas de `CNN4` y `51/51` capas globales.
- **HMSA (2025) y HWSA (2025):** provee el puente cuantitativo entre utilización MAC del motor y cuello de botella a nivel de sistema, demostrando por qué la fusión de capas y la cola de descriptores (Hito 2) aportan un orden de magnitud más que ampliar el arreglo sistólico.

---

## 7. Reproducción

```powershell
python -B experiments/offloading_crossover_model/build_model.py
python -B experiments/offloading_crossover_model/plot_crossover_model.py
```

Salidas generadas en `results/`:
- [`conv1d_v2_oos_validation.csv`](results/conv1d_v2_oos_validation.csv) — validación capa por capa (`51 × A/C/D`, separando `train`, `cnn4_shared_shape` y `cnn4_true_oos`, incluyendo `copy`, `setup`, `e2e` y `DDR2`).
- [`vec_crossover_validation.csv`](results/vec_crossover_validation.csv) — ajuste físico ortogonal `+Vec` (`46` puntos, `CPU`/`MMIO`/`DMEM`).
- [`five_route_crossover_summary.csv`](results/five_route_crossover_summary.csv) — reglas consolidadas de las 5 rutas de transporte.
- [`protocol_bandwidth_roofline.csv`](results/protocol_bandwidth_roofline.csv) — anchos de banda efectivos (`MB/s` @ `100 MHz`), pendientes (`cyc/B`) y rodillas $I^*$ por protocolo/bus.
- [`whatif_hito2_projections.csv`](results/whatif_hito2_projections.csv) — líneas base medidas (`A`, `D`) y proyecciones analíticas *What-If* (`W1`–`W4`).
- [`model_metrics.json`](results/model_metrics.json) — coeficientes físicos (`0` negativos verificados) y métricas exactas por partición.
