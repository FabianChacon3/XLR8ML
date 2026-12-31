# Glosario desde cero — Explicado con plastilina

> Si abriste este proyecto y sentiste que está escrito en marciano, este documento es para ti. No asume ningún conocimiento previo: usa ejemplos cotidianos, tablas cortas y referencias reales de **este** repositorio.

---

## 1. Hardware, FPGA y herramientas Vivado

Piensa en una **FPGA** (tu placa **Digilent Nexys A7-100T**, chip `xc7a100tcsg324-1`) como una **caja de piezas de LEGO electrónicas en blanco**. A diferencia de un PC normal —donde el chip ya viene fabricado y solo cambias programas—, en una FPGA tú "armas" un circuito físico distinto cada vez que cargas un archivo `.bit` (*bitstream*).

| Término | Explicado con plastilina | En tu proyecto |
| --- | --- | --- |
| **RTL** (*Register-Transfer Level*) | El "plano de los cables y compuertas" escrito como texto (en **VHDL** o **SystemVerilog**). Es código que no se ejecuta línea por línea: describe circuitos que trabajan **todos al mismo tiempo**. | Los archivos `.vhd` y `.sv` de `board/` y `experiments/`. |
| **LUT** (*Look-Up Table*) | Pieza básica que hace lógica (como decir "si A y B valen 1, saca 1"). Son como los "ladrillos de pensamiento" de la FPGA. | La Nexys tiene **63.400 LUT**. `NEORV32-SoC` base ocupa **1.689** (2,7 %); el diseño unificado final ocupa **14.735** (23,2 %). |
| **FF** (*Flip-Flop*) | Una "cajita de 1 bit" que guarda un valor cuando el reloj hace *tic*. Sirve como memoria ultrarrápida entre paso y paso del circuito. | El diseño unificado usa **11.635 FF**. |
| **BRAM** (*Block RAM*) | Bodegas de memoria interna rápidas y compactas, pegadas dentro del chip. Evitan tener que salir a la memoria lenta externa. | La Nexys tiene **135 bloques** (`RAMB36`). Aquí guardan `IMEM` (programa), `DMEM` (datos) y búferes del acelerador (**26,5 BRAM** en `impl_unified`). |
| **DSP** (`DSP48E1`) | Calculadoras físicas dedicadas dentro de la FPGA, buenísimas para multiplicar y sumar rapidísimo (`a × b + c`). | La Nexys tiene **240 DSP**. `AFib-MaxEff16` usa **40**, `MaxEff32` usa **72**, y `impl_unified` usa **88**. |
| **Reloj / frecuencia (`100 MHz`)** | El metrónomo que marca el ritmo del circuito. **100 MHz** significa **100 millones de *tics* por segundo**: cada *tic* (ciclo) dura **10 nanosegundos (`10 ns`)**. | Todo `NEORV32 + AFib` corre a `100 MHz`; el controlador `DDR2 MIG` corre a `81,25 MHz`. |
| **Síntesis** | Traducir tu plano RTL (texto) a una lista de piezas reales (`LUT`, `FF`, `BRAM`, `DSP`). | Paso 1 de Vivado (`synth_design`). |
| **Place & Route (`P&R`)** | Decidir en qué **sitio físico** del chip va cada pieza (*place*) y por dónde pasar los **cables** (*route*) sin que se estorben. | Paso 2 de Vivado (`place_design` + `route_design`). |
| **STA** (*Static Timing Analysis*) | Revisión automática de matemáticas: verifica que cada señal alcance a viajar de una cajita (`FF`) a la siguiente antes del próximo *tic* del reloj. | Reportes `timing-routed.rpt`. |
| **`WNS` (*Worst Negative Slack* — setup)** | El margen de la señal **más lenta**. **Positivo = llegué a tiempo (bueno)**. **Negativo = no alcancé antes del siguiente *tic* (falla a esa frecuencia)**. | `impl_unified`: **`WNS = +0,183 ns`** (pasa a 100 MHz). `VWW0` sin DSP: `−0,450 ns` (falla). |
| **`WHS` (*Worst Hold Slack* — hold)** | El margen para que una señal **no llegue demasiado rápido** y pise el valor anterior. **Positivo = bien**. **Negativo = falla**. | `impl_unified`: **`WHS = +0,088 ns`**. `PULPissimo 24 KiB`: **`−0,276 ns`** (154 fallos). |
| **`WPWS`** | Verifica que el pulso del reloj (la parte "arriba" y "abajo") sea suficientemente ancho para que los `FF` y `BRAM` no se confundan. | `sdf_timing_sim`: **`+3,750 ns`**. |
| **`CDC`** (*Clock Domain Crossing*) | Cuando un cable cruza entre dos zonas con **relojes distintos** (como pasar un paquete entre dos bandas transportadoras a distinta velocidad). Si no pones sincronizadores (`xpm_cdc_*`), los datos se corrompen. | `ddr2_integrated_soc` cruza `100 MHz ↔ 81,25 MHz` con `0` CDC críticos. |
| **Simulación conductual** | Probar tu circuito en el computador asumiendo cables ideales (instantáneos), para verificar rápido que la lógica da el resultado correcto. | `XSim` y `GHDL` en la mayoría de experimentos. |
| **Simulación *gate-level* + `SDF`** | Probar el circuito **ya convertido en compuertas reales y con los retrasos físicos de cada cable** (archivo `.sdf`). | En `sdf_timing_sim`, la netlist posruteo pasó (`PASS`) en `XSim`; además se demostró un bug de Vivado XSim 2024.2 que deja en `0 ps` algunos retrasos `INTERCONNECT` con nombres escapados. |
| ***Bitstream* (`.bit`)** | El archivo final binario que "le sube los LEGOs" a la FPGA real para que se convierta en tu circuito. | Ej.: `xlr8ml-integrated.bit`. |
| **`JTAG`** | El "cable USB de servicio" por el que Vivado carga el `.bit` en la placa y comprueba si la FPGA está conectada. | `board/neorv32_bringup/check-jtag.tcl`. |
| **`UART`** | Un "chat de texto" simple por cable serie entre la FPGA y tu PC (`19200 baudios, 8N1`). Por ahí el chip te escribe los resultados (`logits`, ciclos, `PASS`). | Captura de logs en placa real. |
| **Potencia y `SAIF`** | `SAIF` es un registro de **cuánto cambiaron (de 0 a 1 y viceversa) los cables** durante una simulación. Vivado lo usa para estimar cuántos milivatios (`mW`) gasta tu diseño sin necesidad de un vatímetro. | `AFib-MaxEff16`: **`128 mW` (`2,11 mJ/inf`)**. |

---

## 2. RISC-V, SoC y el acelerador XLR8ML

Imagina una **cocina de restaurante**: la **CPU (`NEORV32`)** es el chef que lee la receta (programa en C), y el **acelerador (`XLR8ML`)** es una licuadora/horno industrial que hace las operaciones pesadas mucho más rápido.

| Término | Explicado con plastilina | En tu proyecto |
| --- | --- | --- |
| **`SoC`** (*System on Chip*) | "Un computador completo en un solo chip": incluye el procesador (CPU), memoria, reloj, UART y cualquier acelerador conectado por buses. | `NEORV32-SoC` (elegido) vs `PULPissimo-Ref` (descartado). |
| **`ISA`** (*Instruction Set Architecture*) | El "idioma de órdenes básicas" que entiende el procesador (sumar, restar, leer memoria). | `RISC-V` es un estándar abierto: cada letra añade palabras nuevas al idioma. |
| **`RV32I` / `M` / `C` / `Zba·Zbb·Zbs` / `Zicond` / `Zxcfu`** | `I` = 32 bits básico. `M` = multiplicar/dividir por hardware. `C` = instrucciones comprimidas (ocupan la mitad en memoria). `Zba/Zbb/Zbs` = trucos de bits. `Zicond` = "si pasa X pon 0" sin saltar. `Zxcfu` = **tus propias instrucciones a medida**. | En `neorv32_isa_explore` se probó cada una: se quedan `M`, `FAST_MUL/SHIFT`, `REGS=1` y `Xcfu`; se descartan `C`, `Zba/Zbb/Zicond` y `Zfinx` (coma flotante). |
| **Buses (`XBUS`, `AXI4-Lite`, `Wishbone`)** | Las "tuberías o pasillos" por donde viajan datos y órdenes entre la CPU y el acelerador. | `NEORV32` habla `XBUS` (basado en `Wishbone`), y un puente lo traduce a `AXI4`. |
| **`MMIO`** (*Memory-Mapped I/O*) | "Casilleros con dirección de memoria". Para decirle al acelerador "arranca", el código C simplemente escribe un número en una dirección falsa (ej. `0x118` o `0x12c`). | `REG_VEC_ADD_CFG (0x118)`, `REG_VDMEM_CTRL (0x12c)`. |
| **`DMA`** (*Direct Memory Access*) | Un "mensajero" que mueve bloques grandes de datos de una memoria a otra sin que la CPU tenga que cargar caja por caja. | Se probaron dos: el DMA interno de NEORV32 (`XLR8ML_DMA`, solo gana desde `528 B`) y un DMA propio por ráfagas AXI4 (`ddr2_burst_dma`). |
| **`CFU`** (*Custom Function Unit*) | Una mini-extensión pegada **por dentro** de la CPU, invocada como si fuera una instrucción normal del idioma RISC-V (sin pasar por pasillos externos). | `dot4` (producto punto de 4 bytes) y `Z2_xcfu` (aceleración de `z-score`). |
| **`INT8` vs `FP32`** | `FP32` guarda números decimales precisos en 32 bits (ocupa mucho). `INT8` guarda solo enteros de `−128` a `127` en 8 bits (**4× más compacto y muchísimo más barato en hardware**). | Todo el acelerador opera en `INT8` con sumas internas `INT32` exactas. |
| **Cuantización y requantizador** | Convertir una red neuronal de decimales (`FP32`) a enteros (`INT8`) sin perder casi precisión. El **requantizador** vuelve a encoger cada suma grande (`INT32`) a un solo byte (`INT8`) aplicando escala, redondeo y recorte (*saturación*). | Hacerlo en hardware segmentado (`VWW576`) recortó la latencia de `VWW-1x1` en **−78,2 %**. |
| **`GEMM`** | Multiplicación de matrices (la operación reina de la IA). | `GEMM-4x4` es la réplica base de Kalagi et al. (2026). |
| **`Conv1D` / `Conv2D`** | Pasar una "lupa" (filtro de pesos) deslizándola por una señal 1D (como un electrocardiograma **ECG**) o una imagen 2D (como **VWW**). | `VWW-3x3`, `VWW-1x1`, y `ECG-AFib` (`Conv1D K=16`). |
| ***Tiling* / teselado** | Si una torta no cabe entera en la boca, la cortas en trozos pequeños (**teselas**) que sí caben en la memoria interna del acelerador. | `afib_autotile_cfu` y `afib_multichannel_autotile`. |
| **`DMEM` / *scratchpad* / `VDMEM`** | `DMEM` es la memoria de trabajo de la CPU. Un *scratchpad* permite que el acelerador lea directamente de ahí (por un segundo puerto) sin que la CPU copie todo. `VDMEM` extiende ese acceso directo a operaciones vectoriales (`PreAct`, `MaxPool`, `AvgPool`, `ZeroPadding2D`). | En `afib_multichannel_autotile`, `VDMEM` soporta `C ∈ {1,2,4,8,16}` canales. |
| **`PreAct`, `MaxPool`, `AvgPool`, `ZeroPadding2D`** | Operaciones "de apoyo" alrededor de la convolución: `PreAct` (ReLU: convertir negativos a 0), `MaxPool`/`AvgPool` (achicar la señal tomando el máximo o el promedio), `ZeroPadding2D` (rellenar bordes con ceros). | Acelerarlas en hardware bajó `−65,6 %` el tiempo fuera de `Conv1D` en `CNN1`. |
| **Ciclos, `E2E` y *speedup*** | **Ciclos**: cuántos *tics* de reloj tardó (a `100 MHz`, `100.000 ciclos = 1 ms`). **`E2E`** (*end-to-end*): el tiempo total de principio a fin, no solo la parte rápida. ***Speedup***: cuántas veces más rápido fue (`tiempo_viejo / tiempo_nuevo`). | Ej.: `CNN4` pasó a `292.458` ciclos = `2,92 ms` (`7,75×` más rápido). |
| **Ley de Amdahl** | "Si te demoras 100 s en ir al trabajo (90 s en bus y 10 s caminando), aunque corras 100× más rápido en la caminata, solo ahorras casi nada." | En `AFib-Bal`, `Conv1D` era solo el `15,96 %` del tiempo total; por eso hubo que acelerar el resto (`+Vec`). |

---

## 3. Extensiones de archivo del repositorio

| Extensión | Qué es (con plastilina) | Con qué se abre / para qué sirve |
| --- | --- | --- |
| `.vhd` | Código **VHDL** (plano de hardware). | Vivado, GHDL o editor de texto. |
| `.sv` / `.v` | Código **SystemVerilog** / **Verilog** (otro idioma de hardware, muy usado en *testbenches*). | Vivado XSim o `iverilog`. |
| `.xdc` | Lista de "reglas físicas" para Vivado: qué pin de la FPGA va al botón/LED/UART y qué tan rápido debe ir el reloj. | Vivado (`read_xdc`). |
| `.tcl` | "Receta automática" para Vivado (como una macro que le dice: carga estos archivos, sintetiza, rutea y guarda reportes). | `vivado -mode batch -source script.tcl`. |
| `.ps1` / `.sh` | Scripts para automatizar comandos en **Windows PowerShell** (`.ps1`) o **Linux Bash** (`.sh`). | Terminal. |
| `.c` / `.h` | Programa en lenguaje **C** y sus archivos de cabecera (ej. pesos y muestras de entrada). | GCC RISC-V. |
| `.elf` | Programa ya compilado para el procesador RISC-V (con símbolos para depuración). | `riscv*-objdump`, simuladores. |
| `.bin` | Versión "pelada" del programa lista para meterse a la memoria `IMEM`. | Cargador / simulación. |
| `.bit` | *Bitstream*: el archivo final que se carga en la FPGA física Nexys A7-100T. | Vivado Hardware Manager. |
| `.dcp` | "Punto de guardado" (*checkpoint*) de Vivado con el diseño sintetizado o ruteado (para no repetir horas de compilación). | Vivado. |
| `.rpt` | Reporte de texto generado por Vivado (cuántas LUT/DSP usó, si cumplió timing, si hubo errores DRC/CDC). | Cualquier editor de texto. |
| `.log` | Diario de todo lo que imprimió Vivado, XSim, GHDL o la placa al correr. | Cualquier editor de texto. |
| `.sdf` | Tabla con los retrasos físicos exactos (en picosegundos) de cada compuerta y cable tras el ruteo. | Vivado XSim (*gate-level*). |
| `.saif` | Registro de actividad eléctrica simulada para calcular potencia en `mW`. | Vivado `report_power`. |
| `.json` / `.csv` | Tablas y datos estructurados (ej. resultados de corridas o salidas esperadas). | Python, Excel o editor. |
| `.py` | Scripts de Python (generar vectores de prueba, gráficas, oráculos bit-exactos y validaciones). | Python 3.10+. |
| `.ipynb` | Cuaderno interactivo Jupyter (mezcla código Python, explicaciones y gráficas). | VS Code / Jupyter (`experiments/afib_training/`). |
| `.md` | Documento de texto con formato (**Markdown**), como este glosario. | VS Code, GitHub o visor Markdown. |
| `.sha256` | Archivo de texto con huellas digitales **SHA-256** (ver sección 5). | `sha256sum -c` / `Get-FileHash`. |

---

## 4. Cómo se validan los cores, quién decide la versión de GCC y Vitis vs Docker

### A. ¿Qué es un compilador cruzado (*cross-compiler*)?
Tu PC usa un procesador **x86-64** (Intel/AMD), pero la placa Nexys va a ejecutar un procesador **RISC-V** (`NEORV32`). Si compilas código C con un compilador normal de Windows, generará instrucciones que **NEORV32 no entiende**. Un *cross-compiler* (`riscv64-unknown-elf-gcc` o `riscv-none-elf-gcc`) corre en tu PC pero escribe un programa en el idioma exacto de RISC-V (`rv32im`, ABI `ilp32`).

### B. ¿Quién decide qué versión de GCC se necesita?
Dos factores mandan:
1. **El hardware del procesador (qué extensiones `ISA` tiene activas):**
   - Para lo básico (`rv32i` / `rv32im` / `rv32imc`), casi cualquier GCC RISC-V moderno sirve.
   - Si activas extensiones nuevas como `Zba`, `Zbb`, `Zbs`, `Zicond` o `Zfinx`, necesitas un **GCC reciente (≥ 12–14)** que sepa que esas instrucciones existen y las emita.
2. **El proyecto oficial del core y la reproducibilidad:**
   - El repositorio oficial de **NEORV32** (`vendor/neorv32-6232d44c.tar.gz`) define en su `Makefile` las banderas (`-march=...`, `-mabi=ilp32`).
   - En este proyecto **siempre se guarda `compiler.txt`** junto a cada simulación porque cambiar la versión de GCC o pasar de `-O2` a `-O3` cambia cuántos ciclos tarda el código en C (por eso comparamos software y hardware compilados con el **mismo** GCC y flags).

### C. ¿Todo corre en Vitis (Windows, SIN Docker) o qué usa Docker?

**Resumen honesto:** **Vivado, XSim, síntesis, P&R, bitstream y la placa física siempre corren nativos en Windows (sin Docker).** Para compilar el firmware RISC-V hay dos caminos reales en este repo:
- **Los experimentos AFib recientes y el diseño final** (como `afib_multichannel_autotile`, `afib_real_e2e`, `afib_vec_transport`, `afib_zscore_opt`, `ddr2_integrated_soc`, `har_1d_cnn`, `ecosystem_validation`, `neorv32_isa_explore`, `sdf_timing_sim`) usan el **GCC de Vitis 2024.2, sin Docker**.
- **Los bancos más antiguos** (`afib_1d`, `afib_profile`, `afib_cfu_profile`, `axi_dma_probe`, `axi_gemm/run.ps1`, `conv_dataflows/run-axi.ps1`, `soc_echo_common` y `tools/run-sim.ps1`) compilan el firmware dentro de la imagen Docker IIC-OSIC-TOOLS (`sha256:b87b...`) por reproducibilidad — aunque como el núcleo es `rv32im`, también pueden recompilarse con el GCC de Vitis (ejemplo: `experiments/axi_gemm/firmware/build-vitis.ps1`).
- **Docker sí es obligatorio** únicamente para **`RISCOF`** (`Spike` + `riscof`, exclusivos de Linux) y para las simulaciones **`GHDL`** de `tools/run-sim.ps1`.

| Entorno | Herramientas reales | Qué corre ahí |
| --- | --- | --- |
| **Windows nativo (SIN Docker)** | Vivado 2024.2 + Vitis 2024.2 (`C:/Xilinx/Vitis/2024.2/gnu/riscv/nt/riscv64-unknown-elf`) | **Siempre** XSim, simulación *gate-level*, síntesis, P&R, reportes de potencia/timing y carga en Nexys (JTAG/UART). Además, compila el firmware de los experimentos AFib recientes, `ddr2_burst_dma`, `ddr2_integrated_soc`, `har_1d_cnn`, `ecosystem_validation`, `neorv32_isa_explore`, `sdf_timing_sim` y `axi_gemm/firmware/build-vitis.ps1`. |
| **Docker #1 — Toolchain libre (`tools/docker/Dockerfile` y `tools/run-sim.ps1`)** | Debian + `xpack-riscv-none-elf-gcc 15.2.0-1` (verificado con `sha256sum`) + `ghdl-mcode` + `iverilog` *(y en corridas históricas la imagen fijada `sha256:b87b3f...` con `riscv64-unknown-elf-gcc 16.1.0`, como se ve en `XLR8ML_DMA/eco-673490b5c5/compiler.txt`)* | Obligatorio para simulaciones VHDL rápidas en **`GHDL`** (`tools/run-sim.ps1`, réplicas Sainz) y generación Tcl de PULPissimo con `Bender`. También lo usan los lanzadores de los bancos antiguos (`afib_1d`, `afib_profile`, `afib_cfu_profile`, `axi_dma_probe`, `axi_gemm/run.ps1`, `conv_dataflows/run-axi.ps1`, `soc_echo_common`, `ddr2_transport`) para fijar la versión exacta de GCC entre PCs. |
| **Docker #2 — Examen oficial (`experiments/riscof_compliance/Dockerfile`)** | Parte de `xlr8ml-dev:local` (con `GHDL 5.0.1`) + **`Spike 1.1.1-dev`** (`rv32i-spike:0d00c02`) + **`riscof 1.25.3`** + `riscv-arch-test 3.9.1` | **Obligatorio** para pasar el examen oficial de conformidad RISC-V comparando **firma por firma** el comportamiento de `NEORV32` contra el simulador de referencia `Spike` (herramientas exclusivas de Linux). |

### D. ¿Cómo se valida un procesador paso a paso? (los 4 niveles)
1. **Nivel 1 — Examen oficial de conformidad (`RISCOF`):** se corren decenas de micro-programas oficiales (`riscv-arch-test`) tanto en `NEORV32` (GHDL) como en el "juez oficial" `Spike`. Resultado aquí: **`62/63 PASS`** (la única diferencia fue `ebreak.S`, donde `NEORV32` escribe `mtval=0`, válido por la spec RISC-V §3.1.16, mientras `Spike` escribe `mtval=PC`).
2. **Nivel 2 — Pruebas dirigidas del ecosistema (`ecosystem_validation`):** 10 pruebas propias con oráculo externo en Python (`10/10 PASS`) que revisan instrucciones, `RV32M`, `Zxcfu` y registros del acelerador (`REG_VEC_ADD_CFG = 0x118`).
3. **Nivel 3 — Simulación integrada RTL y *gate-level* (`XSim`):** correr el SoC completo con redes reales (`CNN1`, `HAR`, `CNN4`, `VWW`), comparando cada número de salida (**bit a bit, `0` errores**) contra Python/LiteRT, más verificación posruteo (`sdf_timing_sim`).
4. **Nivel 4 — Tarjeta física (`Nexys A7-100T`):** cargar el `.bit` por `JTAG` y leer por `UART` (`19200 8N1`) que la placa real devuelve exactamente los mismos `logits` y ciclos que la simulación (**único paso aún pendiente**).

---

## 5. ¿Qué es `SHA256` y por qué aparece por todas partes?

Imagina una **licuadora mágica que saca una huella digital única de 64 letras y números** para cualquier archivo (un PDF, un código C, un bitstream o una imagen Docker).
- Si **no cambias nada**, la huella siempre sale idéntica.
- Si cambias **una sola coma o un solo bit**, la huella cambia por completo de forma impredecible.
- No sirve para recuperar el archivo original, solo para **comprobar que nadie lo cambió ni se corrompió**.

**Para qué se usa en XLR8ML:**
- `baseline.sha256` y `rtl.sha256`: demuestran que los reportes de Vivado/XSim se obtuvieron con **exactamente el mismo RTL** sin modificaciones ocultas.
- `tools/docker/Dockerfile`: comprueba con `sha256sum -c` que el GCC descargado no vino alterado.
- `docker_image=sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c`: identifica **la versión exacta** de la imagen Docker usada en `tools/run-sim.ps1` y en las corridas archivadas (como `XLR8ML_DMA`).
- En `TG_Lectures`: detectó qué PDFs estaban repetidos aunque tuvieran distinto nombre de archivo (`68` únicos de `74` físicos).

---

## 6. Diccionario humano de carpetas, modelos y experimentos

### Siglas de modelos y plataformas
| Sigla | Qué es en lenguaje normal |
| --- | --- |
| **`NEORV32-SoC`** | El procesador RISC-V elegido como base del proyecto (pequeño, abierto, escrito en VHDL limpio). |
| **`PULPissimo-Ref`** | Otro SoC RISC-V evaluado como alternativa y **descartado** (ocupa `84,8 %` de LUT aun recortado a `24 KiB`, falla *hold* y XSim se traba en `0 ps`). |
| **`Ibex`** | Procesador RISC-V compacto evaluado tanto dentro de `PULPissimo` (sigue pesando `~36–37,5 kLUT` por la infraestructura del SoC) como *standalone* (tamaño similar a NEORV32, sin ventaja de área). |
| **`VWW` (*Visual Wake Words*)** | Red de visión artificial (`MobileNetV1 INT8`, detectar si hay una persona en una imagen). Aquí se midieron sus capas `VWW-1x1` (puntual) y `VWW-3x3` (densa). |
| **`ECG-AFib` (`CNN1` y `CNN4`)** | Red neuronal 1D para detectar **fibrilación auricular** (arritmia del corazón) en señales de electrocardiograma (**ECG**), basada en Fajardo et al. (2025). `CNN1` es la versión ligera (1 etapa) y `CNN4` la versión profunda (4 bloques residuales). |
| **`HAR-1D-CNN`** | Red 1D para **reconocimiento de actividad humana** (caminar, sentarse, etc. con acelerómetro UCI-HAR), usada como tercera red de validación. |

### Carpetas de `board/`
| Carpeta | Para qué sirve |
| --- | --- |
| `board/neorv32_bringup/` | Todo lo necesario para llevar `NEORV32 + XLR8ML` a la Nexys A7-100T (top RTL, restricciones `.xdc`, bitstreams, scripts JTAG y potencia SAIF). |
| `board/pulpissimo_nexys_eval/` | Reportes reales de Vivado de `PULPissimo v7.0.0` en la Nexys (`576 KiB` y variante `l2_24k`), movidos aquí desde `docs/`. |

### Todas las carpetas de `experiments/`
| Carpeta | Traducción al español sencillo |
| --- | --- |
| `afib_1d` | Primer acelerador 1D dedicado para `Conv1D` con ventana deslizante (Bloque C). |
| `afib_array_geometry` | Estudio cerrado de geometría de arreglo (`A: 32×2`, `B: agrupado`, `C: 16×4`, `D: adaptativo`) y perfil CPU/transporte. |
| `afib_autotile_cfu` | División automática en teselas (*auto-tiling*) por capa + instrucción `Xcfu dot4` en `CNN1`. |
| `afib_cfu_profile` | Perfilamiento inicial de operadores TFLite INT8 usando `CFU Playground` (`VexRiscv`). |
| `afib_cnn4_crossover` | Escalado a la red `CNN4`, puntos de cruce y validación del modelo predictivo. |
| `afib_high_util` | Pruebas para exprimir al máximo el *Roofline* (rendimiento de hardware) en `Conv1D` aislado. |
| `afib_multichannel_autotile` | Versión más avanzada del acelerador: **Auto-Tile multicanal (`C=1..16`) + `PRELOAD_FAST v2` + `VDMEM C≥4`** (`CNN4 3/3` y `HAR 6/6`). |
| `afib_profile` | Perfilamiento inicial de `ECG-AFib` corriendo solo en software sobre `NEORV32`. |
| `afib_real_e2e` | Inferencia **real de punta a punta** (`ECG crudo Q12 → z-score → CNN1_cal_INT8`) con timing y potencia SAIF. |
| `afib_roofline_cfu` | Diagnóstico RTL de `Conv1D`, cálculo de *Roofline* empírico y prueba híbrida con `Xcfu (dot4)`. |
| `afib_rvc_eval` | Prueba de activar instrucciones comprimidas `RV32IMC` (`C`): ahorró solo `7,1 %` de código sin ahorrar ni 1 BRAM → descartado. |
| `afib_scratchpad` | Conexión del acelerador `Conv1D` al segundo puerto de `DMEM` (sin que la CPU copie activaciones). |
| `afib_timing_closure` | Cierre de timing a `100 MHz`, robustez de *hold* e histogramas de *slacks* (`WNS/WHS`). |
| `afib_unified_signoff` | Cierre oficial de despliegue de la referencia canónica `A` (`xpm_cdc_async_rst`, `0` DRC/`CFGBVS-1`, `.bit`) y potencia/energía `SAIF` posruteo. |
| `afib_training` | Entrenamiento, auditoría y cuantización `FP32 → INT8` de `ECG-AFib` en Python/Jupyter (tiene `.venv` local de 2 GB ignorado por Git). |
| `afib_vec_transport` | Comparación de cómo mover datos para `+Vec`: por CPU, por `MMIO` o por `DMEM` compartido. |
| `afib_zscore_opt` | Optimización HW/SW del preprocesamiento `z-score Q12 → INT8` (`Z1_sw_opt` y `Z2_xcfu`). |
| `axi_dma_probe` | Prueba rápida para ver si el DMA interno de `NEORV32` le gana a la CPU por el bus `AXI`. |
| `axi_echo` | Prueba "eco" (bucle de ida y vuelta de bytes) para medir la latencia pura del bus `AXI` (**no** es IA). |
| `axi_gemm` | Prueba integrada de multiplicación de matrices `4×4` (`GEMM-4x4`) en C vs por bus `AXI`. |
| `baseline_replicas` | Archivo de las réplicas base iniciales (`conv1d-l64/l2048`, `sainz_wishbone`, `sainz_cfu`, `sabatini_kv260` y `XLR8ML_DMA`). |
| `conv_dataflows` | Comparación de los 3 flujos de datos clásicos (**OS**, **WS** y **RS**) en bloque `8×4` y capa `VWW-3x3`. |
| `ddr2_burst_dma` | DMA propio por ráfagas `AXI4` entre memoria interna (`BRAM`) y memoria externa (`DDR2`). |
| `ddr2_integrated_soc` | Integración completa dual-clock (`NEORV32+AFib 100 MHz` ↔ `XPM CDC` ↔ `MIG+DMA DDR2 81,25 MHz`) con doble búfer *ping-pong*. |
| `ddr2_transport` | Primera prueba de transporte entre `DDR2` y `BRAM` con `NEORV32` y controlador `MIG`. |
| `design_matrix` | Matriz comparativa consolidada `v2 + VDMEM C≥4 + Z2_xcfu` con geometrías `A/B/C/D`, métricas normalizadas y cierre `SAIF` de `A/CNN1`. |
| `ecosystem_validation` | Suite de `10/10` pruebas dirigidas para auditar que el procesador y el acelerador funcionan bien (`ISA → CPU → SoC`). |
| `har_1d_cnn` | Validación de una tercera arquitectura (`HAR-1D-CNN`) para demostrar que los resultados generalizan. |
| `kalagi_os4x4` | Réplica aislada del arreglo sistólico `4×4` *output-stationary* de Kalagi et al. (2026) y barrido hasta `8×8`. |
| `neorv32_isa_explore` | Banco de pruebas `N0–N7` para medir cuánto rinde y ocupa cada extensión `ISA` de `NEORV32`. |
| `riscof_compliance` | Examen formal oficial `RISCOF` (`NEORV32` vs `Spike`: **`62/63 PASS`**). |
| `sdf_timing_sim` | Reset sincronizado (`xpm_cdc_async_rst`), simulación *gate-level* posruteo (`PASS`) y diagnóstico del bug SDF de `XSim 2024.2`. |
| `soc_echo_common` | Prueba `AXI-Echo` común para comparar `NEORV32` y `PULPissimo` bajo las mismas reglas (sec. 6.3 del Plan TG). |
| `vww_axi` | Aceleración de la capa puntual `VWW-1x1` en `NEORV32` (residencia de pesos, `dot4` CFU y requantización INT8). |
| `vww_tile` | Prueba de una tesela `INT8` real de `MobileNetV1` (*Visual Wake Words*). |
