# Tabla Maestra de Clasificación de Literatura y Guía de Indagación Técnica

> Documento histórico. Conserva el estado de su redacción original. Para retomar el trabajo, consulta la [guía de referencia](../../../00_Proyecto_y_Guias/00_Empezar_aqui.md) y el [índice del historial](../README.md).
## Proyecto XLR8ML — Co-diseño hardware/software para inferencias TinyML sobre RISC-V

### Criterio de clasificación

La clasificación siguiente no pretende establecer un ranking absoluto de relevancia. Cada artículo se asigna a un **rol distinto dentro de la argumentación de XLR8ML**: algunos constituyen fundamento conceptual, otros aportan mecanismos arquitectónicos concretos, otros representan estrategias de integración RISC-V, y otros proporcionan metodologías para medir o explorar el espacio de diseño.

La columna **Nivel de Acople / Integración** usa las cuatro categorías solicitadas. Cuando un artículo no encaja exactamente en ellas, se utiliza la categoría más cercana y se indica la naturaleza de la aproximación para evitar atribuir al trabajo una arquitectura que el resumen disponible no documenta.

---

# EJE 1 — Fundamentos de Dataflow, Reuso de Datos y Memory Wall

**Pregunta rectora del eje:**  
> ¿Por qué el movimiento de datos puede dominar el costo de una inferencia DNN y cómo transforma la elección del dataflow la arquitectura del acelerador?

Este eje debe ser leído primero porque proporciona el vocabulario y el modelo mental necesario para interpretar prácticamente todos los demás artículos. Eyeriss establece el fundamento del *row-stationary*, mientras que el tutorial de Sze permite generalizar la discusión y los trabajos posteriores muestran que el problema continúa siendo de diseño activo. 

| Artículo / Referencia | Nivel de Acople / Integración | Rol en la Tesis (XLR8ML) | Preguntas / Métricas Clave a Extraer del PDF |
|---|---|---|---|
| **Eyeriss: A Spatial Architecture for Energy-Efficient Dataflow for CNNs** — Chen, Emer & Sze (2016) | **Standalone/ASIC** | **Fundamento arquitectónico principal.** Introduce el *row-stationary (RS)* y convierte la reutilización de datos en una decisión explícita de arquitectura. Para XLR8ML es la base para justificar por qué el profiling debe observar no solo operaciones, sino también movimiento y reutilización de datos. | 1. ¿Cómo distribuye RS pesos, activaciones y partial sums entre PE, RF y memoria global? 2. ¿Qué reutilización local obtiene cada tipo de dato? 3. ¿Cómo cuantifica Eyeriss el costo energético de comunicación vs. cómputo? 4. ¿Qué métricas usa para demostrar la ventaja: energía/inferencia, throughput, acceso a DRAM, utilización de PE? |
| **Eyeriss: An Energy-Efficient Reconfigurable Accelerator for Deep CNNs** — Chen, Krishna, Emer & Sze (2017) | **Standalone/ASIC** | **Fundamento experimental.** Complementa la versión ISCA mostrando cómo los principios de dataflow se materializan en un acelerador reconfigurable. Debe usarse como puente entre concepto de dataflow y hardware físico. | 1. ¿Qué parámetros son reconfigurables? 2. ¿Cómo cambia el mapeo para diferentes tamaños de CNN? 3. ¿Cuánto tráfico externo evita la arquitectura? 4. ¿Qué resultados de silicio/hardware sustentan la eficiencia energética? |
| **Enhanced Accelerator Design for Efficient CNN Processing with Improved Row-Stationary Dataflow** — Lesniak, Gutermann, Harbaum & Becker (2024) | **Acelerador independiente en FPGA / RTL reproducible** | **Puente hacia implementación abierta.** Su valor no es solo proponer otra arquitectura: permite estudiar una implementación detallada y reproducible de RS, algo que el diseño original de Eyeriss no ofrece públicamente. | 1. ¿Qué modificaciones hace respecto al RS original? 2. ¿Cómo se organiza PE, buffers y comunicaciones? 3. ¿Qué ancho de banda de memoria requiere? 4. ¿Qué diferencias de área, frecuencia, energía o throughput obtiene respecto a una implementación convencional? |
| **An Energy-Efficient GeMM-Based Convolution Accelerator With On-the-Fly im2col** — Fornt et al. (2023) | **Standalone/ASIC** | **Caso crítico de movimiento de datos.** Permite analizar que el problema no está solamente en la MAC, sino también en la transformación y alimentación del dato. Es especialmente útil para pensar en el cuello de botella que XLR8ML buscará detectar por profiling. | 1. ¿Cuántos datos adicionales genera el im2col tradicional? 2. ¿Cómo funciona el *data feeder* on-the-fly? 3. ¿Cuánto disminuyen las transacciones y el ancho de banda? 4. ¿Cuál es el overhead de área/potencia de eliminar la expansión explícita? |
| **TrIM: Triangular Input Movement Systolic Array — Dataflow and Analytical Modelling** — Sestito, Agwa & Prodromakis (2025) | **Algorithm/Dataflow Puro** | **Evidencia de que el dataflow sigue siendo un espacio de investigación.** Es importante porque introduce una estrategia distinta a WS/OS/RS y además acompaña el dataflow con un modelo analítico, algo directamente relacionado con una metodología de exploración. | 1. ¿Qué movimiento de entradas elimina respecto a WS/OS/RS? 2. ¿Cómo cambia el número de accesos a memoria? 3. ¿Qué supuestos realiza el modelo analítico? 4. ¿Cómo relaciona tamaño de buffer, throughput y ancho de banda? |
| **Efficient Processing of Deep Neural Networks: A Tutorial and Survey** — Sze, Chen, Yang & Emer (2017) | **Algorithm/Dataflow Puro** | **Libro corto / lectura de orientación.** No debe estudiarse al nivel de Eyeriss. Su función es construir el mapa conceptual: plataformas, jerarquía de memoria, dataflows, cuantización, pruning y co-diseño. El propio resumen lo caracteriza como un tutorial/survey y no como estudio experimental. | 1. ¿Cuál es la jerarquía de costos de movimiento de datos? 2. ¿Cómo define y diferencia WS, OS, RS y otros dataflows? 3. ¿Cómo relaciona precisión/sparsity con eficiencia? 4. ¿Qué técnicas de co-diseño algoritmo-hardware identifica? |
| **Using Dataflow to Optimize Energy Efficiency of DNN Accelerators** — Chen, Emer & Sze (2017) | **Algorithm/Dataflow Puro** | **Marco analítico intermedio.** Sirve para aprender a comparar dataflows de manera sistemática antes de entrar en implementaciones concretas. | 1. ¿Qué modelo de costo utiliza para cada nivel de memoria? 2. ¿Cómo compara WS/OS/RS? 3. ¿Qué relación establece entre reutilización y energía? 4. ¿Qué conclusiones pueden trasladarse a un acelerador pequeño en FPGA? |

### Resultado esperado del Eje 1

Al finalizar este eje, ustedes deberían poder construir esta cadena sin consultar la literatura:

**operación DNN → patrón de acceso → reutilización → dataflow → tráfico de memoria → utilización de PE → energía/latencia.**

Esa cadena será fundamental posteriormente para justificar el **profiling previo al diseño**.

---

# EJE 2 — Optimización de Carga: Sparsity, Quantization y Mixed-Precision

**Pregunta rectora del eje:**  
> ¿Cómo cambia la arquitectura cuando reducimos la cantidad de cómputo o la precisión de los operandos?

Este eje representa el paso de optimizar **cómo se mueven los datos** a optimizar **qué datos y operaciones realmente necesitan ejecutarse**. El conjunto seleccionado contiene tanto sparsity estructurada como no estructurada, mixed precision y aproximación.

| Artículo / Referencia | Nivel de Acople / Integración | Rol en la Tesis (XLR8ML) | Preguntas / Métricas Clave a Extraer del PDF |
|---|---|---|---|
| **An algorithm/hardware co-optimized method to accelerate CNNs with compressed convolutional weights on FPGA** — Shang et al. (2024) | **Standalone/FPGA accelerator** | **Referencia principal para sparsity + co-optimización.** Demuestra que reducir pesos no basta: la representación debe mantener suficiente regularidad para aprovechar el paralelismo del FPGA. Esto ayuda a justificar por qué el profiling debe detectar tanto hotspots computacionales como patrones de datos. | 1. ¿Qué formato de sparsity utilizan? 2. ¿Cómo convierte la irregularidad en una representación amigable para FPGA? 3. ¿Qué overhead introduce indexación/decodificación? 4. ¿Dónde obtienen el speedup de 10.9× y qué hardware/benchmark lo produce? |
| **Sparse Periodic Systolic Dataflow for Lowering Latency and Power Dissipation of CNN Accelerators** — Heo, Esmaili et al. (2022/2024) | **Standalone/ASIC / compiler-hardware co-design** | **Referencia para sparsity estructurada y dataflow.** Muestra que el compilador puede participar directamente en la arquitectura, preparando los datos para que hardware especializado pueda omitir cómputos. | 1. ¿Cómo se representa PPS? 2. ¿Cómo funciona la unidad de indexación? 3. ¿Cuánto almacenamiento se ahorra en pesos e índices? 4. ¿Cómo se traduce la sparsity a energía, latencia y utilización? |
| **RAMAN: A Reconfigurable and Sparse tinyML Accelerator for Inference on Edge** — Krishna et al. (2024) | **Standalone/ASIC** | **Referencia TinyML de integración de varias optimizaciones.** Es particularmente importante porque combina sparsity, reconfiguración y diferentes dataflows bajo una arquitectura orientada al edge. | 1. ¿Cómo cambia el dataflow entre capas? 2. ¿Cómo se explota la sparsity de pesos y activaciones? 3. ¿Qué hace la NoC reconfigurable? 4. ¿Cómo se relacionan área, potencia y latencia? |
| **HMSA: High-Performance Heterogeneous Mixed-Precision CNN Systolic Array Accelerator on FPGA** — Cao et al. (2025) | **Standalone/FPGA accelerator** | **Referencia principal para mixed precision sobre FPGA.** Permite estudiar cómo el bit-width modifica el uso de DSP, el empaquetado de datos y la organización del arreglo sistólico. | 1. ¿Cómo empaquetan múltiples operaciones dentro de DSP? 2. ¿Qué diferencia hay entre D-MAC y L-MAC? 3. ¿Cómo seleccionan bit-width según la capa? 4. ¿Qué throughput por DSP obtienen y con qué precisión? |
| **High Accuracy and Low Latency Mixed Precision Neural Network Acceleration for TinyML Applications on Resource-Constrained FPGAs** — Ng, Goh & Gao (2024) | **Standalone/FPGA accelerator** | **Referencia especialmente relevante para la restricción de recursos.** Es útil para aproximarse a las condiciones reales de XLR8ML porque se implementa en una FPGA pequeña y usa unidades bit-serial para maximizar PEs bajo restricciones fuertes. | 1. ¿Cómo implementan precisión diferente entre y dentro de capas? 2. ¿Por qué bit-serial resulta conveniente en FPGA pequeña? 3. ¿Cuántos LUT/DSP/BRAM consume? 4. ¿Cómo se obtiene la reducción del 62% de recursos? |
| **Approximate CNN Hardware Accelerators for Resource Constrained Devices** — Thejaswini et al. (2025) | **Acelerador independiente con síntesis ASIC** | **Referencia complementaria para relajación de exactitud.** Permite delimitar una frontera metodológica: XLR8ML evalúa quantization/sparsity, pero no necesariamente aproximación aritmética. Sirve para justificar qué técnicas quedan dentro y fuera del alcance. | 1. ¿Qué error introduce la AMAC? 2. ¿Cómo se mide accuracy vs energía? 3. ¿Qué parte del ahorro proviene de aproximación y cuál de poda? 4. ¿Cómo cambia el resultado entre 8/16/32 bits? |
| **HWSA: A High-Ratio Weight Sparse Accelerator for Efficient CNN Inference** — Dai, Zhang, Wang & Lin (2025) | **Standalone/ASIC** | **Complemento opcional para sparsity extrema.** Es útil para identificar el problema de la sparsity no estructurada a altas tasas y sus costos de control/subutilización, pero no necesita estar en el núcleo de la primera lectura. | 1. ¿Cómo maneja sparsity estructurada y no estructurada simultáneamente? 2. ¿Qué overhead de control introduce? 3. ¿Cómo cambia utilización de PE con sparsity alta? 4. ¿Qué tasa de compresión alcanza y a qué costo? |

### Resultado esperado del Eje 2

La conclusión que interesa a XLR8ML no es simplemente:

> “quantization y sparsity aceleran la red”.

La conclusión debería ser:

> **reducir cómputo cambia el patrón de ejecución y puede obligar a cambiar el modo en que el hardware almacena, transmite, empaqueta y ejecuta los datos.**

Ese punto será crucial cuando ustedes tengan que decidir si un hotspot merece convertirse en una CFU.

---

# EJE 3 — Co-diseño HW/SW e Integración en RISC-V

**Pregunta rectora del eje:**  
> ¿Qué parte del acelerador conviene integrar al procesador y qué parte conviene mantener como hardware especializado separado?

Este es el eje más directamente conectado con XLR8ML. Aquí aparece una cuestión que debe convertirse en una de las preguntas centrales del proyecto: **la diferencia entre acelerar una operación y decidir dónde ubicar esa aceleración dentro del sistema.**

| Artículo / Referencia | Nivel de Acople / Integración | Rol en la Tesis (XLR8ML) | Preguntas / Métricas Clave a Extraer del PDF |
|---|---|---|---|
| **RISC-V Based TinyML Accelerator for Depthwise Separable Convolutions in Edge AI** — Yildirim & Ozturk (2025) | **CFU / Custom ISA** | **Referencia más próxima al escenario TinyML + RISC-V + FPGA.** Implementa un pipeline fusionado a nivel de píxel como CFU sobre RISC-V y reporta resultados en Artix-7. Es una referencia obligatoria, pero también una advertencia: XLR8ML no puede basarse únicamente en “hacer una CFU”, porque este trabajo ya explora precisamente ese camino. | 1. ¿Cómo se comunica la CFU con el core? 2. ¿Cuántos ciclos necesita cada píxel/bloque? 3. ¿Cómo elimina escrituras intermedias a memoria? 4. ¿Qué recursos FPGA consume y cómo obtiene hasta 59.3× de speedup? |
| **DARKSIDE: A Heterogeneous RISC-V Compute Cluster for Extreme-Edge On-Chip DNN Inference and Training** — Garofalo et al. (2022) | **CFU / Custom ISA + aceleradores heterogéneos** | **Referencia de arquitectura de sistema.** Demuestra un punto intermedio entre procesadores programables y aceleradores dedicados. Es importante para discutir cuándo varias funciones especializadas justifican una arquitectura heterogénea en lugar de ampliar el pipeline de un único core. | 1. ¿Qué funciones permanecen en los cores y cuáles pasan a aceleradores? 2. ¿Cómo se conectan datamover, depthwise y TPE? 3. ¿Qué operaciones justifican hardware dedicado? 4. ¿Qué métricas de throughput, energía y precisión obtienen? |
| **Hardware/Software Co-Design of RISC-V Extensions for Accelerating Sparse DNNs on FPGAs** — Sabih et al. (2024) | **CFU / Custom ISA** | **Referencia central para XLR8ML.** Es probablemente el trabajo que mejor conecta sparsity con una extensión concreta de RISC-V. Introduce CFUs para sparsity semi-estructurada y no estructurada y permite estudiar cómo pasar de una característica de la carga a una instrucción especializada. | 1. ¿Cuál es la instrucción/CFU propuesta y qué operandos recibe? 2. ¿Cuántos ciclos necesita una operación según el número de ceros? 3. ¿Qué overhead añade la extensión al core? 4. ¿Cómo cambian speedup y recursos FPGA entre sparsity semi-estructurada y no estructurada? |
| **Efficient Flexible Edge Inference for Mixed-Precision Quantized DNN using Customized RISC-V Core** — Lu et al. (2025) | **CFU / Custom ISA** | **Referencia para quantization + ISA.** Muestra cómo las extensiones SIMD personalizadas pueden atacar operadores intensivos de bajo bit-width sin abandonar la flexibilidad de un procesador programable. | 1. ¿Qué instrucciones nuevas introduce? 2. ¿Cómo se empaquetan datos de diferentes precisiones? 3. ¿Qué parte del rendimiento proviene de la ISA y cuál del dataflow? 4. ¿Qué trade-off existe entre flexibilidad y hardware adicional? |
| **FPGA-Accelerated RISC-V ISA Extensions for Efficient Neural Network Inference on Edge Devices** — Parameshwara & Mokashi (2025) | **CFU / Custom ISA** | **Caso físico de referencia para Edge AI.** Es útil para comparar una metodología de extensiones ISA evaluada directamente sobre FPGA con XLR8ML. El valor principal está en estudiar la metodología de integración y las métricas de hardware real, no en copiar las extensiones. | 1. ¿Cómo se implementan VCONV/GEMM/RELU/CUSTOM? 2. ¿Cómo se comunican las extensiones con el acelerador? 3. ¿Cuál es el costo en LUT/BRAM/DSP? 4. ¿Cómo se obtienen los 2.14× de speedup y 49.1% de reducción de energía? |

### Resultado esperado del Eje 3

Este eje debe conducir a una pregunta que no aparece resuelta de forma directa dentro de vuestra selección:

> **Dado un hotspot detectado en software, ¿qué características determinan si es mejor implementar la aceleración como CFU/tightly-coupled o como acelerador autónomo loosely-coupled?**

Ese punto es especialmente importante porque XLR8ML plantea explícitamente **dos arquitecturas competidoras**, mientras que gran parte de esta literatura estudia una sola estrategia de integración por trabajo.

---

# EJE 4 — Metodología, Perfilamiento, Runtimes y Exploración del Espacio de Diseño

**Pregunta rectora del eje:**  
> ¿Cómo pasamos de una red neuronal y una plataforma FPGA a una decisión arquitectónica justificable y reproducible?

Este eje es el que transforma XLR8ML de “implementación de un acelerador” en una **metodología de co-diseño**.

| Artículo / Referencia | Nivel de Acople / Integración | Rol en la Tesis (XLR8ML) | Preguntas / Métricas Clave a Extraer del PDF |
|---|---|---|---|
| **TinyForge: A Design Space Exploration to Advance Energy and Silicon Area Trade-offs in tinyML Compute Architectures** — Giordano, Doshi, Lu & Murmann (2024) | **Standalone/ASIC** | **Referencia metodológica central para TinyML.** Su principal valor para XLR8ML es enseñar a pensar el diseño como exploración de compromisos y no como selección de una única arquitectura desde el inicio. | 1. ¿Qué dimensiones del espacio de diseño exploran? 2. ¿Cómo calculan área y energía? 3. ¿Qué supuestos utilizan sobre tamaño de modelo y frecuencia? 4. ¿Cómo se identifica un punto Pareto entre área y energía? |
| **Custom Hardware Inference Accelerator for TensorFlow Lite for Microcontrollers** — Manor & Greenberg (2022) | **Standalone / HW-SW co-design** | **Referencia para runtime.** Introduce la problemática que XLR8ML deberá enfrentar a nivel software: una aceleración hardware solo es útil si el runtime puede asignar correctamente la carga entre software y hardware. | 1. ¿Cómo modifica o integra TFLM? 2. ¿Qué operadores se desplazan a hardware? 3. ¿Cuál es el overhead de invocación/transferencia? 4. ¿Cómo comparan latencia y energía frente al runtime exclusivamente software? |
| **NN2FPGA: Optimizing CNN Inference on FPGAs With Binary Integer Programming** — Bosio et al. (2025) | **Algorithm/Dataflow Puro** | **Referencia de automatización/DSE.** Su importancia está en demostrar que problemas de mapeo que parecen decisiones manuales pueden formularse como problemas de optimización. Para XLR8ML puede servir como referencia para organizar el propio espacio de diseño. | 1. ¿Qué variables son optimizadas? 2. ¿Qué costo tienen las skip connections en buffering? 3. ¿Qué métricas utiliza el modelo? 4. ¿Qué diferencia existe entre la solución optimizada y FINN/Vitis AI? |
| **Deep Learning Accelerators' Configuration Space Exploration Effect on Performance and Resource Utilization: A Gemmini Case Study** — Gookyi & Lee (2023) | **Standalone/FPGA configurable accelerator** | **Referencia especialmente útil para la futura experimentación de XLR8ML.** Permite estudiar directamente cómo el tamaño del arreglo, dataflow, memoria e im2col cambian rendimiento, área y potencia. | 1. ¿Qué parámetros del acelerador se barren? 2. ¿Cómo cambia área/potencia al duplicar el array? 3. ¿Qué impacto tiene WS vs OS? 4. ¿Qué efecto tiene hacer im2col en CPU frente a hardware? |
| **Roofline-Model-Based Design Space Exploration for Dataflow Techniques of CNN Accelerators** — Park, Park & Park (2020) | **Algorithm/Dataflow Puro** | **Referencia complementaria para perfilamiento y límites de rendimiento.** Es especialmente valioso para conectar intensidad computacional, ancho de banda y rendimiento esperado antes de implementar RTL. | 1. ¿Cómo calcula la intensidad computacional/CCR? 2. ¿Cómo incorpora ancho de banda y memoria on-chip? 3. ¿Cómo determina si una carga es compute-bound o memory-bound? 4. ¿Cómo podría adaptarse ese razonamiento al profiling de XLR8ML? |
| **Dataflow & Tiling Strategies in Edge-AI FPGA Accelerators: A Comprehensive Literature Review** — Li (2025) | **Algorithm/Dataflow Puro** | **Survey reciente de consolidación.** Es útil como segunda referencia conceptual después de Sze, especialmente para situar dataflow y tiling dentro de FPGA/Edge-AI y para mapear herramientas como MAESTRO y Timeloop. | 1. ¿Qué diferencias encuentra entre MAESTRO y Timeloop? 2. ¿Cómo se relacionan tiling y dataflow? 3. ¿Qué trade-offs aparecen entre HLS, DSL y RTL? 4. ¿Qué líneas futuras identifica: dataflows híbridos, reconfiguración, compiladores? |

### Resultado esperado del Eje 4

La lectura de este eje debería producir el flujo metodológico de XLR8ML:

**modelo TinyML → profiling → identificación de hotspot → clasificación compute/memory-bound → selección de arquitectura → implementación → síntesis → ejecución → medición → comparación.**

Esto es más importante para la tesis que simplemente reportar el rendimiento final de una CFU.

---

# EJE 5 — Casos Especiales de Flexibilidad y Reconfiguración

**Pregunta rectora del eje:**  
> ¿Qué ocurre cuando un único dataflow o una única organización del array deja de ser eficiente para todas las capas?

| Artículo / Referencia | Nivel de Acople / Integración | Rol en la Tesis (XLR8ML) | Preguntas / Métricas Clave a Extraer del PDF |
|---|---|---|---|
| **CMSA: Configurable Multi-directional Systolic Array for CNNs** — Xu, Ma, Wang, Chen & Guo (2021) | **Standalone/ASIC** | **Caso especial de flexibilidad arquitectónica.** Es particularmente relevante por su comportamiento en convoluciones pequeñas y depthwise, precisamente uno de los escenarios objetivo de XLR8ML. Muestra que la utilización del array puede convertirse en cuello de botella aunque exista suficiente capacidad computacional. | 1. ¿Por qué cae la utilización del array convencional con depthwise? 2. ¿Cómo se configura la dirección de transmisión? 3. ¿Qué modos de operación tiene cada PE? 4. ¿Cómo cambia la utilización para ResNet-18 y MobileNet? |

---

# Síntesis de la función de cada eje

| Eje | Pregunta principal | Qué aporta a XLR8ML |
|---|---|---|
| **1. Dataflow / Memory Wall** | ¿Dónde se pierde tiempo/energía al mover datos? | Define el problema arquitectónico. |
| **2. Sparsity / Quantization** | ¿Cómo cambia el trabajo que realmente debemos ejecutar? | Define las características de la carga que pueden ser explotadas. |
| **3. RISC-V / HW-SW Co-design** | ¿Dónde colocar la aceleración? | Define las alternativas tightly/loosely coupled. |
| **4. Profiling / DSE / Runtime** | ¿Cómo decidir qué acelerar y cómo medirlo? | Define la metodología de XLR8ML. |
| **5. Flexibilidad / Reconfiguración** | ¿Qué ocurre cuando una sola arquitectura no sirve para todas las capas? | Introduce la dimensión de adaptabilidad. |

---

# Identificación de Brechas (Research Gaps) para la Redacción del Estado del Arte

## Gap 1 — Falta de una comparación sistemática entre acople estrecho y acople desacoplado bajo el mismo workload

La literatura seleccionada contiene trabajos fuertes en **CFU/custom ISA** —por ejemplo, Yildirim & Ozturk, Sabih et al., Lu et al. y Parameshwara & Mokashi— y también trabajos sobre **aceleradores independientes** como RAMAN, HMSA, TinyForge o Gemmini. Sin embargo, dentro del corpus seleccionado no aparece una evaluación metodológicamente homogénea que tome **el mismo hotspot, el mismo modelo TinyML y la misma FPGA** y compare directamente:

**Tightly-Coupled CFU**  
vs.  
**Loosely-Coupled accelerator + bus/memoria/DMA.**

Esta es una brecha especialmente sólida para XLR8ML porque vuestro aporte no sería simplemente desarrollar otro acelerador, sino estudiar **cómo la decisión de acople modifica latency, throughput, memoria, overhead de comunicación y utilización de recursos**.

**Contribución XLR8ML:** establecer un marco experimental común para ambas alternativas sobre la Nexys A7-100T.

---

## Gap 2 — La decisión de qué acelerar no está suficientemente conectada con un profiling previo de la aplicación

Gran parte de los trabajos seleccionados parte de una arquitectura u optimización ya definida:

> “tenemos sparsity → diseñamos hardware para sparsity”  
> “tenemos mixed precision → diseñamos un acelerador mixed precision”  
> “tenemos depthwise → diseñamos una CFU.”

XLR8ML propone invertir parcialmente el flujo:

> **ejecutar primero → perfilar → localizar hotspot → caracterizarlo → decidir qué arquitectura merece ser implementada.**

Esta distinción es académicamente importante.

El trabajo no preguntará únicamente:

> “¿qué acelerador funciona mejor?”

sino:

> **“¿qué evidencia obtenida durante la ejecución de una carga TinyML justifica la elección de un acelerador y su nivel de acople?”**

El *Roofline/DSE* y Gemmini aportan herramientas conceptuales para este razonamiento, mientras que TFLM y los trabajos RISC-V aportan la parte de integración; XLR8ML busca conectarlas en un flujo único. 
**Contribución XLR8ML:** convertir el profiling software en un **mecanismo de decisión arquitectónica**, no solamente en una medición posterior.

---

## Gap 3 — Falta de evaluación conjunta de diferentes características de carga TinyML bajo una misma arquitectura experimental

La literatura estudiada suele aislar una dimensión:

- sparsity;
- mixed precision;
- depthwise;
- convolución densa;
- dataflow;
- cuantización.

Sin embargo, XLR8ML plantea desde el inicio una carga más representativa del Edge AI:

**Conv2D densa + Depthwise/Pointwise + INT8/mixed precision + sparsity.**

Esto permite estudiar una cuestión que queda fragmentada en la literatura:

> **¿una arquitectura que es óptima para una clase de capa sigue siendo óptima cuando cambia el patrón de cómputo y de memoria?**

CMSA demuestra la sensibilidad de los arrays sistólicos a convoluciones pequeñas y depthwise; HMSA demuestra el efecto de mixed precision; Sabih y Shang muestran que sparsity cambia el mecanismo de ejecución. La oportunidad de XLR8ML consiste en estudiar esas dimensiones **dentro de un mismo flujo experimental y sobre una misma plataforma FPGA**. 
**Contribución XLR8ML:** construir una caracterización común de kernels TinyML representativos para determinar cuándo cada estrategia es beneficiosa.

---

## Gap 4 — Falta de un marco homogéneo de evaluación que conecte rendimiento, movimiento de datos, recursos FPGA y costo de integración

Los trabajos revisados utilizan métricas muy variadas:

**speedup, GOPS, TOPS/W, energía, utilización de PE, ancho de banda, área, LUT, DSP, BRAM, latencia**, etc.

Además, muchos resultados provienen de plataformas distintas: ASIC de 22/28/40/65 nm, FPGAs grandes, FPGAs pequeñas y diferentes cores o runtimes. Por ello, los números absolutos no siempre son comparables.

Para XLR8ML será más útil construir una matriz homogénea:

| Dimensión | Métrica XLR8ML |
|---|---|
| **Computación** | ciclos/capa, latencia, throughput |
| **Memoria** | accesos, bytes transferidos, ancho de banda efectivo |
| **Acople** | overhead de invocación, comunicación y sincronización |
| **FPGA** | LUT, FF, BRAM, DSP, frecuencia máxima |
| **Energía/potencia** | potencia estimada/medida e impacto por inferencia |
| **Software** | porcentaje de tiempo acelerable, overhead runtime |
| **Calidad** | accuracy antes/después de quantization/sparsity |
| **Escalabilidad** | comportamiento al cambiar capa, tamaño de tensor o precisión |

**Contribución XLR8ML:** demostrar el trade-off no solamente en términos de speedup, sino como:

> **performance ↔ memory traffic ↔ FPGA resources ↔ integration overhead.**

Esta perspectiva es particularmente importante para decidir si una mejora de aceleración realmente compensa el costo arquitectónico.

---

# La narrativa final que recomiendo para el Estado del Arte

El estado del arte de XLR8ML puede construirse como una progresión lógica:

**1. El cómputo DNN está limitado no solamente por las operaciones, sino por el movimiento de datos.**

↓  

**2. Los dataflows explotan diferentes formas de reutilización y determinan el costo de memoria.**

↓  

**3. Sparsity y quantization reducen la carga computacional, pero introducen nuevas restricciones arquitectónicas.**

↓  

**4. RISC-V permite convertir características concretas de la carga en extensiones especializadas, llevando el problema hacia el co-diseño HW/SW.**

↓  

**5. Sin embargo, surge una decisión arquitectónica adicional: ¿qué conviene acoplar estrechamente al procesador y qué conviene separar como acelerador autónomo?**

↓  

**6. Esa decisión puede depender del comportamiento real de la aplicación: dónde están los hotspots, cuánto tráfico generan y qué tan costoso es trasladarlos al hardware.**

↓  

**7. XLR8ML propone por tanto un flujo de diseño guiado por profiling para comparar sistemáticamente ambas estrategias de acople sobre una FPGA de recursos limitados.**

La idea central que emerge no es:

> **“diseñar un acelerador TinyML para RISC-V”.**

Es mucho más específica:

> **“estudiar cómo el perfil de ejecución de una carga TinyML puede guiar la selección y el diseño del mecanismo de aceleración —tightly-coupled mediante CFU o loosely-coupled mediante un acelerador autónomo— y cuantificar el trade-off entre rendimiento, movimiento de datos, recursos FPGA y costo de integración.”**

Esa formulación es, a mi juicio, bastante más sólida como **problema de investigación de arquitectura de computadores** que plantear el trabajo únicamente como implementación de una CFU o de un systolic array.

### Prioridad de lectura

Para evitar que 20+ papers se conviertan en 20+ lecturas exhaustivas, yo los trataría con tres profundidades:

**Lectura profunda:** Eyeriss, Enhanced RS, GeMM/on-the-fly im2col, Shang, RAMAN, Yildirim & Ozturk, Sabih, Lu, TinyForge, Gemmini.

**Lectura técnica dirigida:** Sparse Periodic, HMSA, High Accuracy Mixed Precision, DARKSIDE, Parameshwara, TFLM Accelerator, NN2FPGA, CMSA, Roofline.

**Lectura de contexto:** Sze Tutorial, Using Dataflow, Dataflow & Tiling Survey, HWSA y Approximate CNN.

La lectura profunda debe producir diagramas, ecuaciones, arquitectura, recursos y resultados; la lectura técnica dirigida debe producir **comparaciones y criterios de diseño**; y la lectura de contexto debe producir principalmente **conceptos y referencias cruzadas**. 