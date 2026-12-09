# Informe Técnico — Experimento `vww_axi`

## 0. Papers de referencia

**Paper 1:** *MobileNets: Efficient Convolutional Neural Networks for Mobile Vision Applications* — Andrew G. Howard, Menglong Zhu, Bo Chen, Dmitry Kalenichenko, Weijun Wang, Tobias Weyand, Marco Andreetto, Hartwig Adam. Google. arXiv:1704.04861, 2017.

**Paper 2:** *FPGA validated RISC V system on chip with a custom systolic array accelerator for edge AI inference* — Kalagi et al. Discover Artificial Intelligence (2026). DOI: 10.1007/s44163-026-02003-7.

**Paper 3:** *PULP-NN: Accelerating Quantized Neural Networks on Parallel Ultra-Low-Power RISC-V Processors* — Garofalo et al. (referencia para la instrucción CFU `dot4` / `sdotp4`).

---

**¿Qué hacen los papers?**

**MobileNets (Howard et al. 2017):** Introduce una familia de modelos eficientes basados en **convoluciones separables por profundidad (depthwise separable)**, que factorizan una convolución estándar en una convolución depthwise (un filtro por canal de entrada) seguida de una convolución **pointwise (1×1)** que combina los canales. Dos hiperparámetros permiten ajustar el modelo: width multiplier y resolution multiplier. MobileNetV1 es la base de las tareas de MLPerf Tiny, incluyendo **Visual Wake Words (VWW)** — una tarea de clasificación binaria (persona presente o no) en imágenes 96×96. El modelo VWW INT8 de MLPerf Tiny usa capas depthwise 3×3 y capas pointwise 1×1 con cuantización simétrica/asimétrica INT8.

**Kalagi et al. (2026):** (Véase `03_axi_gemm.md` y `05_kalagi_os4x4.md`). El arreglo 4×4 output-stationary con K=8 se reutiliza aquí como periférico AXI para la capa pointwise 1×1 de VWW.

**PULP-NN (Garofalo et al.):** Describe `sdotp4` (producto punto de 4 pares INT8 con acumulación) como instrucción personalizada en PULP para acelerar capas convolucionales INT8.

---

**¿Qué hace este experimento?** `vww_axi` ejecuta el operador `CONV_2D` número 2 del **MobileNetV1 INT8 de MLPerf Tiny**. Es una capa `1×1` (pointwise) que transforma `[1,48,48,8]` en `[1,48,48,16]`. Usa los 128 pesos y los 16 sesgos aprendidos del modelo. Las activaciones se generan de forma determinista e incluyen un píxel en el punto cero. La prueba compara tres rutas: C puro, periférico AXI y CFU (dot4).

**¿Qué cambia respecto a los papers?**

| Aspecto | MobileNets / MLPerf Tiny (Howard et al.) | Kalagi et al. 2026 | Este experimento (vww_axi) |
|---------|------------------------------------------|-------------------|----------------------------|
| **Modelo** | MobileNetV1 completo (clasificación ImageNet) | No aplica (acelerador genérico) | Solo el operador `CONV_2D` #2 (pointwise 1×1) de VWW INT8 |
| **Capa pointwise** | 1×1 convolución que combina canales depthwise | No aplica | 1×1 que transforma 8→16 canales, 48×48 píxeles |
| **Arreglo sistólico** | No aplica | 4×4 OS, K=4 (tesela del paper) | 4×4 OS, **K=8** (adaptación para la capa VWW) |
| **Interfaz** | No aplica (modelo de software) | Registros memory-mapped (AXI4-Lite/AXI4-Full) | Puente XBUS–AXI4, registros en `0xF0000000` |
| **DMA** | No aplica | DMA scatter–gather con doble buffer | **No hay DMA**; CPU empaqueta y escribe por AXI |
| **Acumuladores** | No aplica (software) | 64 bits | 32 bits (contrato INT8/INT32 del proyecto) |
| **Requantización** | En software (TFLite runtime) | En el arreglo (QUANT_SHIFT right-shift) | En CPU (67,3 % de ciclos AXI) o en periférico (opción `-PackedInt8`) |
| **Validación** | ImageNet accuracy | Basys 3, 16 resultados | LiteRT 2.4.1 `BUILTIN_REF`, 36.864 salidas verificadas |
| **Target** | CPU/GPU móvil | Artix-7 XC7A35T (Basys 3) | Simulación XSim, NEORV32 |
| **Ciclos por tesela** | No aplica | 11 ciclos (K=4) | 15 ciclos (K=8) |
| **Aceleración capa completa** | No aplica | 1.164 GOPS compute-only | 1,501× (C/AXI, 576 bloques) |

## 1. Qué es el experimento

`vww_axi` ejecuta el operador `CONV_2D` número 2 del **MobileNetV1 INT8 de MLPerf Tiny**. Es una capa `1×1` que transforma `[1,48,48,8]` en `[1,48,48,16]`. Usa los 128 pesos y los 16 sesgos aprendidos del modelo. Las activaciones se generan de forma determinista e incluyen un píxel en el punto cero. La prueba compara tres rutas: C puro, periférico AXI y CFU (dot4).

## 2. Objetivo principal

Evaluar el operador puntual de Visual Wake Words en NEORV32 comparando tres caminos de ejecución: (1) cálculo puro en C, (2) descarga al arreglo sistólico vía AXI, y (3) instrucción personalizada CFU `dot4`. Se miden ciclos totales, ciclos internos del arreglo y factores de aceleración para la capa completa (576 bloques) y para corridas cortas de verificación.

## 3. Implementación

- **Firmware (RISC-V):** RV32IM, 16 KiB IMEM, 8 KiB DMEM, cachés desactivadas, `Xcfu` desactivada (banco original) o activada (opción `-Cfu`). Compila con GCC `-O3`.
  - **C:** calcula los productos de los ocho canales de entrada, aplica sesgo compensado y requantización.
  - **AXI:** carga A una vez por bloque y la reutiliza para cuatro grupos de canales de salida. Por grupo empaqueta y carga B, inicia el arreglo (`K=8`), consulta `DONE`, recupera 16 acumulados INT32. La CPU aplica sesgo y requantización.
  - **CFU:** instrucción `dot4` recibe cuatro bytes INT8 por registro, multiplica los cuatro pares, suma con extensión de signo, devuelve INT32. Usa `custom-0` con `funct3=0`, `funct7=0`.
- **Periférico RTL:** reutiliza `xlr8ml_axi_gemm.vhd` con arreglo `K=8`. Soporte opcional de bancos residentes de pesos (`WeightReuse`).
- **CFU RTL:** `rtl/neorv32_cpu_alu_cfu.vhd` — cuatro productos INT8×INT8, dos sumas por pares y una suma final.
- **Validación:** referencia Python con activación centrada, cotejada con LiteRT 2.4.1 (motor `BUILTIN_REF`). Coincidieron las 36.864 salidas de referencia.
- **Simulación:** Vivado XSim 2024.2 a 100 MHz simulados.
- **Lanzador:** `run.ps1` (PowerShell).

## 4. Arquitectura general

```
NEORV32 core
      │ XBUS
      ▼
xbus2axi4_bridge → xlr8ml_axi_gemm (K=8, arreglo sistólico)
      │ AXI4
      ▼
systolic4x4_os (4×4 array, K=8) → 16 acumulados INT32 por tesela
      │
      ▼
CPU: sesgo compensado + requantización + ReLU → INT8 en DMEM
```

## 5. Hallazgos

### Capa completa (576 bloques, K=8, GCC -O3)

| Corrida | Píxeles | Teselas | Salidas INT8 | C total | AXI total | Arreglo | Razón C/AXI |
|---------|---------|---------|--------------|---------|-----------|---------|-------------|
| 576 bloques | 2.304 | 2.304 | 36.864 | 8.850.511 | 5.898.295 | 34.560 | 1,501× |
| 16 bloques | 64 | 64 | 1.024 | 245.867 | 163.839 | 960 | 1,501× |
| 4 bloques | 16 | 16 | 256 | 61.443 | 40.947 | 240 | 1,501× |

- La corrida completa redujo **2.952.216 ciclos (33,4 %)**. Cero discrepancias entre C y AXI.
- El arreglo mantuvo **15 ciclos por tesela**.
- Para la capa completa: 25.344 escrituras y 39.168 lecturas AXI. 2 ciclos por escritura, 1 por lectura en el periférico.
- Se movieron 92.160 bytes de activaciones y pesos, se leyeron 147.456 bytes de acumulados INT32.

### CFU (16 bloques)

| Bloques | Salidas | C ciclos | AXI ciclos | CFU ciclos | Prep. CFU | CFU total |
|---------|---------|----------|------------|------------|-----------|-----------|
| 16 | 1.024 | 245.931 | 164.319 | 174.075 | 333 | 174.408 |

- Síntesis aislada CFU (Nexys): **298 LUT, 65 FF, 0 DSP, 0 BRAM**.

### Desglose de 16 bloques (modo Profile)

| Fase de CPU | Ciclos brutos | Parte del total AXI |
|-------------|---------------|---------------------|
| Empaquetado y carga | 27.344 | 14,9 % |
| Arranque y espera | 3.904 | 2,1 % |
| Lectura de acumulados | 16.000 | 8,7 % |
| Requantización | 123.439 | 67,3 % |
| Fuera de las fases | 12.720 | 6,9 % |
| **Total AXI** | **183.407** | **100 %** |

- **La requantización domina el perfil AXI (67,3 %).**
- Agrupar lecturas cambió el total AXI en +10.944 ciclos. Activar marcas de fase cambió el total en +8.624 ciclos (4,9 %).

### Barrido de residencia de pesos (17 corridas, 5.040 salidas verificadas)

- Con 16 bloques y 64 píxeles activos, pasar de `R=1` a `R=16` reduce AXI de 169.867 a 146.227 ciclos (**13,9 %**) y los bytes B de 2.048 a 128.
- Cruce por ocupación: con un bloque, C gana con un píxel activo (3.994 vs 5.430); AXI gana desde dos píxeles activos (7.800 vs 7.164).
- Cruce por reutilización: con 16 bloques y 1 píxel activo, AXI queda en 64.890 con dos recargas (`R=8`) y en 63.314 con una carga (`R=16`). Margen de 616 ciclos.

### Costo de los bancos en Vivado (Nexys)

El top enrutado pasó de **4.199 a 8.312 LUT** y de **3.170 a 3.986 FF** con cuatro bancos. Conservó 7 teselas BRAM y 16 DSP. WNS pasó de +0,909 a +0,754 ns.

## 6. Cuello de botella

**La requantización en CPU domina el perfil AXI (67,3 % de los ciclos).** El arreglo sistólico solo consume 15 ciclos por tesela (960 ciclos totales para 64 teselas), pero la ventana AXI total incluye empaquetado, transferencias, sondeo y sobre todo la requantización por software. Trasladar la requantización al periférico cambiaría el postproceso y podría reducir significativamente el total. El tráfico de pesos también es relevante: sin residencia de pesos, se recargan 2.048 bytes de B por corrida de 16 bloques; con residencia (`R=16`) se reducen a 128 bytes.

## 7. Referencia bibliográfica

- Howard, A. G., et al. (2017). *MobileNets: Efficient Convolutional Neural Networks for Mobile Vision Applications*. arXiv:1704.04861.
- Kalagi, S. S., et al. (2026). *FPGA validated RISC V system on chip with a custom systolic array accelerator for edge AI inference*. Discover Artificial Intelligence, 6, 883. https://doi.org/10.1007/s44163-026-02003-7
- Garofalo, G., et al. *PULP-NN: Accelerating Quantized Neural Networks on Parallel Ultra-Low-Power RISC-V Processors*. (Referencia para `sdotp4`/`dot4`).
