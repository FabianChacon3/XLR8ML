# Bitácora de Estudio y Guía Técnica del Estado del Arte — Proyecto XLR8ML

> Documento histórico. Conserva el estado de su redacción original. Para retomar el trabajo, consulta la [guía de referencia](../../../00_Proyecto_y_Guias/00_Empezar_aqui.md) y el [índice del historial](../README.md).

**Plataforma fija:** Digilent Nexys A7-100T (FPGA AMD/Xilinx Artix-7 XC7A100T: 63,400 LUTs, 126,800 FFs, 240 DSP48E1, 4,860 kb $\approx$ 607.5 KB de BRAM, DDR2 externa opcional).  
**Ecosistema objetivo:** RISC-V (NEORV32 o PULPissimo) sin modificar el *pipeline* interno del procesador; acelerador integrado como periférico/coprocesador por bus (AXI4-Lite, Wishbone/XBUS o DMA).  
**Aritmética:** Pesos y activaciones INT8 con acumuladores INT32 y validación *bit-exact* frente a software puro sobre el mismo core RISC-V.

---

# PARTE 1 · BITÁCORA DE NUESTRA SESIÓN SOCRÁTICA

## 1.1 Diagnóstico inicial (Fase 0)

| Área | Lo que ya tienes claro (Bien) | Puntos a corregir o profundizar |
|---|---|---|
| **Plataforma hardware** | Identificas los DSP48E1 como multiplicadores-acumuladores de la FPGA. | **Aclarado:** No hay error en el Plan TG. *Nexys A7-100T* es la tarjeta de desarrollo (PCB) y *Artix-7 XC7A100T* es el chip FPGA soldado en ella. |
| **Dataflows (WS / OS / RS)** | Conoces la anatomía de un PE (ALU/MAC + registros + control) y la intuición correcta de WS (pesos fijos) y OS (sumas parciales fijas). | **Corregido:** *Row-Stationary* (RS) no congela todos los tensores a la vez, sino que mapea convoluciones 1D dentro de cada PE para reutilizar filas de pesos, activaciones y *psums* simultáneamente. |
| **Roofline, CCR y *Tiling*** | Captaste rápido el cuello de botella físico de intentar alimentar 16 DSPs por un bus de 32 bits sin búferes locales. | **En construcción:** Afianzar el cálculo de $\text{Ancho de banda} \times \text{CCR}$ para distinguir *memory-bound* de *compute-bound*, y dominar el compromiso del tamaño de tesela (*tile*). |
| **Cargas TinyML (*Depthwise* / *Sparsity*)** | Sabes que la *sparsity* requiere hardware dedicado para evitar multiplicar por cero y que los arreglos 2D pierden eficiencia en *depthwise*. | **Pendiente (Módulo 2):** Corregir la idea de que *depthwise* pasa de 2D a 1D; sigue siendo convolución 2D, pero elimina la suma entre canales de entrada, destruyendo la reutilización de datos. |
| **Integración RISC-V y DMA** | Entiendes que el bus controlado por la CPU obliga al core a gestionar direcciones/datos uno a uno y que el DMA libera al procesador. | **Pendiente (Módulo 3):** Precisar que el DMA transfiere entre *memoria* y acelerador (no desde el core), y cuantificar su *overhead* de configuración, sincronización y contención en el bus. |
| **Auditoría para publicar** | Sabes que un *speedup* (ej. $50\times$) carece de sentido sin revisar contra qué línea base se comparó y qué metodología se usó. | **Pendiente (Módulo 4):** Ir más allá de MACs/s y energía: auditar si miden inferencia *end-to-end* o solo kernels aislados, transferencia de datos, equivalencia numérica y comparabilidad justa FPGA vs. ASIC. |

---

## 1.2 Conceptos validados en el Módulo 1 (Registro de avances)

1. **Por qué las sumas parciales dominan el tráfico sin reutilización (NLR):**
   * En aritmética INT8/INT32, cada MAC sin reutilización local requiere leer 1 B de peso + 1 B de activación + leer 4 B de *psum* + escribir 4 B de *psum* = **10 bytes por MAC**.
   * **Acertaste:** Inmovilizar las sumas parciales (**OS**) elimina 8 de esos 10 bytes (reducción del 80% del tráfico de golpe), y además cada DSP48E1 de la Artix-7 incluye un acumulador interno de 48 bits ideal para INT32.
2. **El muro físico de estar *memory-bound*:**
   * 16 DSPs en modo NLR exigen $16 \times 10 = 160\text{ bytes/ciclo}$. Un bus de 32 bits entrega como máximo $4\text{ bytes/ciclo}$.
   * Aunque exista *pipelining*, el sistema no puede superar $4 / 10 = 0.4\text{ MACs/ciclo}$ (menos del 3% de utilización de los DSPs).
3. **Ecuación *Roofline* y CCR:**
   * $\text{CCR} = \text{MACs} / \text{Bytes transferidos}$.
   * $\text{Rendimiento} = \min(\text{Pico DSP},\; \text{Ancho de banda} \times \text{CCR})$.
   * Con un bus de $4\text{ bytes/ciclo}$ y $\text{CCR} = 2\text{ MACs/byte}$, el bus sostiene $8\text{ MACs/ciclo}$. Para saturar 16 DSPs se requiere al menos $\text{CCR} = 16 / 4 = 4\text{ MACs/byte}$.
4. **Choque entre *Eyeriss* (ASIC) y Artix-7 (FPGA):**
   * **Acertaste:** Replicar el *scratchpad* individual por PE de *Eyeriss* en Artix-7 desperdicia bloques rígidos de BRAM (18/36 Kb cada uno) o satura LUTs/FFs y empeora el enrutamiento y $F_{\max}$. En FPGA se opta por bancos de BRAM compartidos/paralelos (como hace *Lesniak 2024*).

---

## 1.3 Preguntas pendientes para cerrar el Módulo 1 (Retomar aquí)

Cuando quieras continuar la sesión interactiva, respóndeme estas dos preguntas pendientes:
1. **Revancha *Roofline*:** Tienes un acelerador compacto con **8 DSP48E1** (pico de $8\text{ MACs/ciclo}$) sobre un bus de 32 bits ($4\text{ bytes/ciclo}$). Con *tiling* en BRAM alcanzas una $\text{CCR} = 3\text{ MACs/byte}$. ¿Cuántas MACs/ciclo soporta el bus? ¿Estás *memory-bound* o *compute-bound*? ¿Cuál es el rendimiento efectivo?
2. **Compromiso del *tiling*:** Al dimensionar tus teselas (*tiles*) en BRAM, ¿qué falla si las haces **demasiado pequeñas** y qué falla si las haces **demasiado grandes**?

### Hoja de ruta de los módulos restantes
* **Módulo 2:** Conv2D densa vs. Depthwise/Pointwise, cuantización INT8/INT32 y recuantización *bit-exact*, *sparsity* y precisión mixta.
* **Módulo 3:** Acople estrecho (CFU/ISA) vs. acople por bus/DMA en NEORV32 y PULPissimo; *overhead* real de software y *empaquetado* $4\times\text{INT8}$.
* **Módulo 4:** Auditoría crítica de papers para elegir la réplica exacta y diseñar la tabla comparativa de publicación.

---

# PARTE 2 · GUÍA TÉCNICA PROFUNDA DEL ESTADO DEL ARTE (RESUMEN LARGO)

Esta sección desarrolla en detalle los cuatro ejes del estado del arte conectando la teoría, las tecnologías concretas en FPGA/RISC-V y el rol exacto de los trabajos de tu biblioteca.

---

## EJE 1 · El *Memory Wall*, Jerarquía de Memoria, *Dataflows* y *Tiling*

### 1.1 Por qué mover datos cuesta más que calcular
En inferencia de redes neuronales (especialmente capas convolucionales y densas), alrededor del 90% del cómputo son multiplicaciones y acumulaciones (MAC). En un procesador escalar tradicional (como un núcleo RISC-V RV32IMC ejecutando software puro), cada MAC no toma 1 ciclo: implica instrucciones de control de bucles anidados (6 bucles en una Conv2D), cálculo de direcciones en memoria, cargas (`lw`/`lb`) desde memoria principal a registros, multiplicación, suma y escritura de vuelta.

El problema de fondo no es solo aritmético, sino físico (**Memory Wall**):
* **En silicio (ASIC, 65 nm — *Eyeriss*, Chen et al. 2016/2017; *Sze et al.* 2017):** Si una operación MAC cuesta $1\times$ de energía normalizada, leer un dato de un registro local dentro del PE cuesta $\approx 1\times$, leer de un búfer SRAM en chip cuesta $\approx 6\times$, y leer de DRAM externa cuesta hasta $\approx 200\times$.
* **En tu FPGA Artix-7 (Nexys A7-100T):** Aunque la física de conmutación es distinta (lógica configurable, interconexiones programables y bloques BRAM fijos), la jerarquía de costo temporal y energético conserva exactamente el mismo orden:
  1. **Registros (FF) y acumulador interno de 48 bits del DSP48E1:** Latencia de 1 ciclo, consumo mínimo, ancho de banda masivo (todos los PEs leen en paralelo).
  2. **BRAM local del acelerador (607.5 KB totales en el chip):** Latencia de 1 a 2 ciclos, puertos duales configurables (*True Dual-Port*), gran ancho de banda interno si se divide en múltiples bancos paralelos.
  3. **Bus del sistema (AXI4-Lite / Wishbone / XBUS de 32 bits):** Latencia de varios ciclos por transacción, limitado a máximo 4 bytes/ciclo (en ráfaga) y compartido con las instrucciones/datos del procesador.
  4. **DDR2 externa (en la Nexys A7-100T):** Decenas de ciclos de latencia, controlador MIG costoso en LUTs/potencia y mayor gasto energético por bit transferido.

### 1.2 Taxonomía profunda de *Dataflows* (Flujos de Datos)
Un **dataflow** define el conjunto de reglas de mapeo espacial y temporal que decide: (a) qué dato permanece estacionario cerca de la unidad MAC, (b) qué datos viajan por red de interconexión entre PEs y (c) en qué orden se recorren las dimensiones del tensor.

En una convolución 2D participan tres tensores: **pesos** ($W$, en INT8), **activaciones de entrada** ($I$, en INT8) y **sumas parciales / activaciones de salida** ($P/O$, acumuladas en INT32 y luego recuantizadas a INT8).

| *Dataflow* | Qué se queda fijo en el PE | Cómo se mueven los otros datos | Fortalezas en FPGA (Artix-7) | Debilidades / Riesgos | Referencias clave |
|---|---|---|---|---|---|
| **NLR** (*No Local Reuse*) | Nada (solo operandos del ciclo actual). | Pesos, activaciones y *psums* se leen/escriben constantemente desde/hacia memoria. | Unidad de control trivial; útil como línea base "ingenua" de comparación. | Genera 10 B/MAC en INT8/INT32; satura el bus de inmediato (*memory-bound*). | *Park et al.* (2020) |
| **WS** (*Weight-Stationary*) | Uno o más **pesos** (INT8) en registros del PE. | Las activaciones se difunden (*broadcast*) o deslizan; las *psums* (INT32) se acumulan en cadena de PE en PE. | Muy natural en arreglos sistólicos; excelente cuando el mapa de características de entrada es grande (alto reuso espacial de pesos). | Las *psums* de 32 bits deben viajar entre PEs (bus ancho entre PEs); si el filtro cambia rápido o hay pocos píxeles, el costo de recargar pesos penaliza. | *Sze et al.* (2017); *Gemmini* (2023) |
| **OS** (*Output-Stationary*) | La **suma parcial** (INT32) dentro del acumulador interno del DSP48E1. | Pesos (INT8) y activaciones (INT8) fluyen en direcciones ortogonales o mediante *broadcast* + deslizamiento. | **Elimina el 80% del tráfico de memoria** (las *psums* de 32 bits nunca salen del DSP hasta finalizar el píxel de salida); encaja directo con el acumulador de 48 bits del DSP48E1. | Exige alimentar pesos y activaciones continuamente desde BRAM; si el número de canales de entrada es muy pequeño, el acumulador se vacía muy pronto. | *Park et al.* (2020); *Gemmini* (2023) |
| **RS** (*Row-Stationary*) | Una **primitiva de convolución 1D** (fila de pesos, ventana de fila de activaciones y *psums* parciales de esa fila). | Los PEs se organizan en una matriz 2D donde filas de pesos se comparten horizontalmente, activaciones diagonalmente y *psums* se reducen verticalmente. | Maximiza simultáneamente el reuso de los **tres** tensores; referencia histórica de eficiencia energética. | Diseñado para ASIC (*Eyeriss*: 168 PEs con micro-SRAM propia). En Artix-7, poner memoria local por PE consume demasiados LUTs/FFs o desperdicia bloques de BRAM. | *Eyeriss* (2016, 2017) |
| **TRS / RS adaptado a FPGA** | Filas/bloques adaptados a bancos de memoria BRAM compartidos y enrutamiento de FPGA. | Sustituye la micro-SRAM por PE por búferes BRAM gestionados por una red de distribución más regular. | Conserva gran parte de la reutilización de RS con alta utilización de PEs y cierre temporal viable en FPGA; además **cuenta con RTL abierto reproducible**. | Control más complejo que WS/OS puro; requiere evaluación de *overhead* al conectarse a un bus RISC-V. | *Lesniak et al.* (2024); *TrIM* (2025) |

### 1.3 Modelo *Roofline*, CCR, *Tiling* e `im2col` en línea
El diseño de un acelerador no debe ser a ciegas ("pongamos 64 DSPs a ver qué pasa"). La metodología formal que propone tu plan en la etapa 6.2 se apoya en tres herramientas complementarias:

1. **Modelo *Roofline* y Relación Cómputo-Comunicación (CCR — *Park et al.*, 2020):**
   $$\text{CCR} = \frac{N_{\text{MAC}}}{B_{\text{transferidos}}}, \qquad P_{\text{real}} = \min\!\left(P_{\text{pico}},\; BW_{\text{mem}} \times \text{CCR}\right)$$
   El perfilamiento capa por capa revela la CCR intrínseca de cada capa. Una capa con **baja CCR** (como capas totalmente conectadas con batch 1 o convoluciones *depthwise*) es estructuralmente propensa a ser *memory-bound*: duplicar DSPs no acelera nada; la única salida es aumentar el ancho de banda efectivo (ej. empaquetar 4 operandos INT8 por palabra de 32 bits, usar DMA o reducir tráfico mediante fusión de capas). Una capa con **alta CCR** (como Conv2D densas con muchos canales) sí aprovecha más DSPs siempre que el *dataflow* y la BRAM capturen esa reutilización.

2. ***Tiling* o particionamiento por teselas (*Li*, 2025; *TinyForge*, 2024):**
   En la Artix-7 tienes 607.5 KB de BRAM total (y solo una fracción queda libre para el acelerador si el procesador RISC-V también usa BRAM). El *tiling* divide los tensores en bloques de tamaño $(T_H, T_W, T_{Cin}, T_{Cout})$ que caben íntegramente en los búferes locales del acelerador.
   * **Teselas demasiado pequeñas:** Desaprovechan la BRAM disponible, aumentan el número de invocaciones/configuraciones desde la CPU (más *overhead* de control) y obligan a releer datos de los bordes (*halo*) repetidamente desde memoria principal, bajando la CCR.
   * **Teselas demasiado grandes:** Exceden la capacidad de BRAM de la Artix-7 o impiden hacer *double buffering* (técnica de tener dos bancos de BRAM: mientras los DSPs computan la tesela $k$, el DMA ya está cargando la tesela $k+1$ en segundo plano).

3. **El costo oculto de `im2col` (*Fornt et al.*, 2023):**
   En software (TFLM / CMSIS-NN), es común convertir Conv2D en una multiplicación de matrices (GeMM) mediante `im2col`, copiando cada ventana $K \times K$ en filas contiguas en memoria. Para un kernel $3\times 3$ con *stride* 1, `im2col` expande el volumen de datos de entrada casi **$9\times$**. En un sistema TinyML embebido esto es letal tanto en memoria RAM como en tráfico de bus. La solución en hardware es un **generador de direcciones *on-the-fly* (*line buffers* o *data feeder*)** dentro del acelerador que lee el mapa de entrada en su formato nativo (una sola vez) y genera los índices de ventana al vuelo sin duplicar datos en memoria.

---

## EJE 2 · Cargas TinyML y Optimizaciones (Más allá de la Conv2D densa)

Las redes TinyML modernas (como *MobileNet*, *DS-CNN* para *Keyword Spotting*, *MCUNet* o CNNs biomédicas compactas como el modelo de fibrilación auricular de *Fajardo et al.* 2025) no están hechas solo de convoluciones 2D clásicas. Entender cómo cambia la carga te evita construir un acelerador que solo acelere el 20% de tu red (Ley de Amdahl).

### 2.1 Conv2D densa vs. Convoluciones Separables (*Depthwise* + *Pointwise*)
* **Conv2D estándar (densa):** Cada filtro $K \times K \times C_{\text{in}}$ se aplica sobre todos los canales de entrada para producir un canal de salida, y se repite $C_{\text{out}}$ veces. Tiene **altísima reutilización de datos** (alta CCR): un mismo píxel de entrada se usa en $C_{\text{out}} \times K \times K$ multiplicaciones. Es el paraíso de los arreglos sistólicos.
* **Depthwise Conv2D (*MobileNets*):** Aplica un filtro $K \times K$ **independiente a cada canal**, sin mezclar canales entre sí. Reduce drásticamente las MACs, pero **destruye la reutilización entre canales**: la CCR cae en picada y la operación se vuelve fuertemente *memory-bound*. Además, en un arreglo sistólico 2D convencional diseñado para sumar a lo largo de $C_{\text{in}}$ y paralelizar $C_{\text{out}}$, casi todas las columnas quedan inactivas (baja utilización de PEs). Por eso existen arquitecturas reconfigurables como **CMSA** (*Xu et al.* 2021) o pipelines fusionados como **Yildirim & Ozturk** (2025).
* **Pointwise Conv2D ($1\times 1$):** Mezcla los canales con un filtro $1\times 1$. Matemáticamente es una multiplicación de matrices (GeMM) pura; vuelve a tener buena reutilización si hay suficientes píxeles y canales, y suele concentrar la mayor parte de los ciclos en modelos *MobileNet/DS-CNN*.

### 2.2 Cuantización INT8/INT32 y equivalencia *bit-exact*
Tu Plan TG fija pesos y activaciones en **INT8** con acumuladores en **INT32**. Más allá de reducir $4\times$ el tamaño en memoria frente a FP32, en hardware hay tres detalles críticos que garantizan la validación *bit-exact* (etapa 6.5):
1. **Desplazamiento de punto cero (*zero-point offset*):** En cuantización asimétrica (estándar en TFLM), el cálculo real no es simplemente $\sum w_i x_i$, sino $\sum (w_i - z_w)(x_i - z_x)$. Si el hardware ignora el *zero-point*, los resultados jamás coincidirán bit a bit con TFLM.
2. **Recuantización de INT32 a INT8:** Al terminar la acumulación en INT32 y sumar el *bias* (INT32), hay que escalar de vuelta a INT8 mediante multiplicación por un multiplicador fijo (*fixed-point multiplier*) + desplazamiento de bits con redondeo (*rounding shift*) + adición del *zero-point* de salida + saturación (*clamp* a $[-128, 127]$).
3. **Fusión de etapas (*Operator Fusion*):** Si el acelerador devuelve el acumulador INT32 al procesador RISC-V para que el software haga el *bias*, la recuantización y la ReLU, multiplicas por $4\times$ el tráfico de salida por el bus y pierdes gran parte del *speedup*. Integrar *bias + recuantización + ReLU* al final del camino de datos del acelerador cuesta muy pocas LUTs y ahorra un volumen enorme de ciclos y tráfico.

### 2.3 *Sparsity* y Precisión Mixta: el costo oculto del control
* ***Sparsity* (Poda — *Shang 2024*, *Heo 2022*, *RAMAN 2024*, *Sabih 2024*):** Poner pesos en cero no ahorra ni un solo ciclo a menos que el hardware detecte y salte esos ceros.
  * *Sparsity no estructurada:* Logra altas tasas de ceros, pero requiere formatos comprimidos (CSR/CSC/bitmasks), decodificadores de índices y enrutamiento irregular hacia los PEs, lo que añade lógica de control costosa en LUTs y desbalancea la carga entre PEs.
  * *Sparsity estructurada / semi-estructurada (ej. N:M):* Sacrifica algo de compresión a cambio de patrones regulares fáciles de indexar en FPGA.
* **Precisión mixta (*HMSA 2025*, *Ng 2024*, *Lu 2025*):** Asignar distintos anchos de bit por capa (2, 4, 8 bits) permite empaquetar múltiples multiplicaciones pequeñas dentro de un solo DSP48E1 o usar aritmética *bit-serial*. Es potente en FPGA pequeña, pero añade complejidad de empaquetado/desempaquetado en software y compilación.
* **Lección para XLR8ML:** Dado el plazo de 4 meses y el enfoque en INT8 *bit-exact*, **no te conviene mezclar *sparsity* irregular ni precisión mixta dentro de la primera iteración del acelerador** a menos que el perfilamiento demuestre que es estrictamente necesario. Un buen *dataflow* denso INT8 + *tiling* en BRAM + fusión de recuantización/ReLU ofrece ganancias enormes con control limpio y verificable.

---

## EJE 3 · Co-diseño HW/SW e Integración en Ecosistemas RISC-V

Este es el eje donde muchos trabajos de aceleración en FPGA fallan al pasar del laboratorio a un sistema real: **un acelerador muy rápido desconectado del mundo real puede volverse lento al integrarse con una CPU RISC-V**.

### 3.1 Acople Estrecho vs. Acople Desacoplado

| Dimensión | Acople Estrecho (*Tightly-Coupled*: Custom ISA / CFU) | Acople Intermedio (Coprocesador / CFS dedicado) | Acople Desacoplado (*Loosely-Coupled*: Periférico MMIO + DMA) |
|---|---|---|---|
| **Cómo se invoca desde C/C++** | Instrucción personalizada en el *pipeline* (ej. `cfu_op()`). | Registros mapeados de ultra-baja latencia o interfaz coprocesador estándar del core. | Escritura en registros MMIO (direcciones de memoria) + disparo de ejecución (*polling* o interrupción). |
| **Latencia de invocación** | 1 a pocos ciclos (mínimo *overhead*). | Pocos ciclos. | Decenas a cientos de ciclos (configurar punteros, dimensiones, *start/done*). |
| **Ancho de banda de datos** | Limitado a los puertos de lectura del banco de registros del core (normalmente $2 \times 32$ bits por instrucción). | Depende de si tiene acceso directo a SRAM/BRAM o pasa por la CPU. | Alto si incluye **DMA** maestro al bus (ráfagas directas memoria $\leftrightarrow$ BRAM sin pasar dato por dato por la CPU). |
| **Impacto en el core RISC-V** | **Modifica o extiende el *pipeline* y la cadena de compilación** (salvo interfaces plug-in nativas). | No altera el *pipeline* interno; usa interfaz oficial del SoC. | **Cero cambios en el núcleo RISC-V**; portabilidad total a cualquier SoC con bus estándar. |
| **Ideal para...** | Operaciones de grano fino (producto punto corto, instrucciones SIMD $4\times\text{INT8}$, decodificación *sparse*). | Aceleración de kernels medianos con baja latencia de sincronización. | **Capas o teselas completas** con alta reutilización local en BRAM (Conv2D, GeMM, *tiling*). |
| **Ejemplos en tu biblioteca** | *Yildirim (2025)*, *Sabih (2024)*, *Lu (2025)*, *Parameshwara (2025)*, *CFU Playground*. | *NEORV32 CFS / CFU* (*Sainz-Estebanez 2024*). | *Kalagi (2026)*, *Manor & Greenberg (2022)*, aceleradores en *DARKSIDE* (*Garofalo 2022*). |

### 3.2 El dilema de tus ecosistemas candidatos: NEORV32 vs. PULPissimo
Tu Plan TG contempla evaluar **NEORV32** y **PULPissimo** en la etapa 6.3:
* **NEORV32:** Escrito en VHDL puro y muy limpio, liviano en LUTs/BRAM (cabe holgado en Artix-7 dejando casi toda la FPGA libre para tu acelerador), documentación excelente, flujo directo en Vivado, soporte nativo de `mcycle`, bus externo **Wishbone/AXI4-Lite (XBUS)**, un controlador **DMA** integrado y un subsistema **CFS** (*Custom Functions Subsystem*) pensado exactamente para conectar coprocesadores de memoria mapeada sin tocar el *pipeline* del core. Es el entorno usado por **Sainz-Estebanez et al. (2024)** (tu Ref. [15]).
* **PULPissimo:** Ecosistema más pesado (SystemVerilog, núcleo RI5CY/CV32E40P con extensiones SIMD/Xpulp, memoria TCDM multibank y **HWPE** — *Hardware Processing Engines* — con acceso directo a la memoria compartida sin CPU). Es arquitectónicamente más potente para ancho de banda de datos, pero tiene una curva de configuración, síntesis en Artix-7 y depuración mucho más empinada dentro de un cronograma de 4 meses.

### 3.3 De dónde sale el *overhead* real de integración (y cómo atacarlo)
Al medir con `mcycle` en tu etapa 6.6, el tiempo total de una capa acelerada siempre se descompone en:

$$T_{\text{total}} = T_{\text{config}} + T_{\text{transferencia\_entrada}} + T_{\text{cómputo\_HW}} + T_{\text{transferencia\_salida}} + T_{\text{sync}}$$

Tres tácticas concretas que marcan la diferencia entre un *speedup* pobre ($2\times$) y uno publicable ($15\times$ a $50\times$):
1. **Empaquetado de 4 operandos INT8 por palabra de 32 bits:** Si el bus es de 32 bits y envías 1 byte por transacción, desperdicias el 75% del ancho de banda del bus. Empaquetar $4\times\text{INT8}$ por palabra cuadruplica instantáneamente el ancho de banda efectivo sin cambiar el hardware del bus.
2. **Transferencias por ráfagas con DMA (evitar copiar dato por dato con la CPU):** Si la CPU hace un bucle `for` en C para copiar cada palabra al acelerador por MMIO, el cuello de botella son las instrucciones de carga/almacenamiento del RISC-V. Un DMA (o acceso maestro del acelerador a la memoria del sistema) mueve bloques continuos mientras el hardware trabaja.
3. **Granularidad adecuada (Ley de Amdahl + *Double Buffering*):** Nunca envíes una operación diminuta por bus MMIO porque $T_{\text{config}} + T_{\text{transferencia}}$ superará a $T_{\text{cómputo\_SW}}$. Delega teselas o capas completas, y si el diseño lo permite, solapa la transferencia de la siguiente tesela con el cómputo de la actual.

---

## EJE 4 · Criterio Crítico para Auditar Papers y Apuntar a Publicación

Cuando leas un paper candidato a replicación, aplica siempre estas **6 pruebas de auditoría** (las mismas que te aplicará un revisor de IEEE LASCAS, FPT, SBCCI o ESL):

1. **Prueba de la línea base de software:** Si un paper reporta $60\times$ de *speedup* frente a código C sin optimizar (`-O0`) en un procesador sin multiplicador hardware (`RV32I` en vez de `RV32IM`), ese número está inflado artificialmente. Una línea base honesta usa `RV32IM` (o `RV32IMC`), compilación optimizada (`-O2`/`-O3`) y aritmética entera equivalente.
2. **Prueba *Kernel vs. End-to-End*:** Muchos artículos miden solo el tiempo interno del arreglo sistólico en simulación, omitiendo el tiempo que tarda el procesador RISC-V en preparar tensores, transferirlos por el bus/DMA y ejecutar las capas no aceleradas (pooling, softmax, capas pequeñas). Tu plan acierta al exigir `mcycle` por capa **y por inferencia completa**, desglosando cómputo vs. transferencia.
3. **Prueba de equivalencia numérica (*bit-exact* / *accuracy*):** Si el acelerador simplifica la recuantización, trunca bits sin redondeo o ignora *zero-points*, puede acelerar mucho pero degradar silenciosamente la exactitud de clasificación. Verificar equivalencia *bit-exact* (o reportar la exactitud en el *dataset* de prueba) es obligatorio.
4. **Prueba de manzanas con manzanas (ASIC vs. FPGA):** Jamás pongas tu energía en $\text{mJ/inferencia}$ de una Artix-7 de 28 nm en la misma fila sin advertencia frente a un ASIC de 22 nm como DARKSIDE o 65 nm como Eyeriss. Compara tus recursos (LUT, FF, BRAM, DSP), $F_{\max}$, latencia y potencia contra **otros trabajos en FPGA** (idealmente familia 7-series / Artix-7 / Zynq-7000).
5. **Prueba de potencia creíble:** Los estimadores de Vivado con actividad por defecto (sin simulación) suelen estar muy lejos de la realidad. Usar archivos de actividad de conmutación (`.saif`) generados desde simulación post-implementación sobre cargas representativas (tal como ya dejaste escrito en la etapa 6.6 de tu Plan TG) le da rigor de publicación a tus cifras de mW y mJ/inferencia.
6. **Prueba de reproducibilidad:** Para elegir un paper *a replicar*, exige que tenga repositorio abierto (RTL + SW) o una especificación microarquitectónica completa (tamaño de array, dimensiones de búfer, protocolo de bus, modelo exacto y dataset). Si el paper es una "caja negra" que solo muestra un diagrama de bloques genérico, sirve para citarlo en la tabla de estado del arte, **no** para replicarlo.