# Informe Técnico — Experimento `vww_tile`

## 0. Papers de referencia

**Paper 1:** *MobileNets: Efficient Convolutional Neural Networks for Mobile Vision Applications* — Andrew G. Howard, Menglong Zhu, Bo Chen, Dmitry Kalenichenko, Weijun Wang, Tobias Weyand, Marco Andreetto, Hartwig Adam. Google. arXiv:1704.04861, 2017.

**Paper 2:** *FPGA validated RISC V system on chip with a custom systolic array accelerator for edge AI inference* — Kalagi et al. Discover Artificial Intelligence (2026). DOI: 10.1007/s44163-026-02003-7.

**Paper 3:** *Eyeriss: A Spatial Architecture for Energy-Efficient Dataflow for Convolutional Neural Networks* — Chen, Emer, Sze. ISCA 2016. DOI: 10.1109/ISCA.2016.40. (Referencia para el arreglo output-stationary y la reutilización de datos.)

---

**¿Qué hacen los papers?**

**MobileNets (Howard et al. 2017):** (Véase `07_vww_axi.md`). MobileNetV1 usa convoluciones depthwise separables y convoluciones pointwise 1×1. El modelo VWW INT8 de MLPerf Tiny es una versión reducida para la tarea Visual Wake Words (clasificación binaria persona/no persona en 96×96).

**Kalagi et al. (2026):** (Véase `03_axi_gemm.md` y `05_kalagi_os4x4.md`). El arreglo 4×4 output-stationary es el "hermano" del RTL usado aquí (`systolic4x4_os.sv` con K=8).

**Eyeriss (Chen et al. 2016):** Propone el dataflow row-stationary para arquitectura espacial, con reutilización local de pesos y activaciones. El arreglo output-stationary de Kalagi es un caso particular donde cada PE conserva una suma parcial de salida.

---

**¿Qué hace este experimento?** `vww_tile` prueba el **primer operador puntual del MobileNetV1 de MLPerf Tiny** con pesos aprendidos y un arreglo sistólico 4×4 configurado con `K=8`. El operador `CONV_2D` número 2 usa una activación `[1,48,48,8]`, pesos `[16,1,1,8]` y una salida `[1,48,48,16]`. Se toman los canales de salida 0–3. Las cuatro activaciones de entrada son sintéticas e incluyen extremos INT8 y un píxel completamente en el punto cero.

**¿Qué cambia respecto a los papers?**

| Aspecto | MobileNets / MLPerf Tiny (Howard et al.) | Kalagi et al. 2026 | Este experimento (vww_tile) |
|---------|------------------------------------------|-------------------|----------------------------|
| **Modelo** | MobileNetV1 completo | No aplica | Solo operador `CONV_2D` #2 (pointwise 1×1), canales de salida 0–3 |
| **Arreglo sistólico** | No aplica | 4×4 OS, K=4 (tesela del paper) | 4×4 OS, **K=8** (hermano de kalagi_os4x4) |
| **Interfaz** | No aplica (software) | Registros memory-mapped (AXI4-Lite/AXI4-Full) | **Banco RTL aislado**; puertos paralelos sin núcleo RISC-V ni AXI |
| **Acumuladores** | No aplica | 64 bits | 32 bits (contrato INT8/INT32 del proyecto) |
| **Memoria de pesos** | No aplica | Doble buffer con DMA pre-fetch | Pesos cargados directamente en el banco de pruebas |
| **Requantización** | En software (TFLite) | En el arreglo (QUANT_SHIFT) | **En el testbench** (software Python), no en RTL |
| **Validación** | ImageNet | Basys 3, 16 resultados | Referencia Python con punto cero, 16 acumulados crudos y compensados |
| **Simulación** | No aplica | Vivado XSim + placa Basys 3 | **Icarus Verilog** (dentro de Docker) o Linux nativo |
| **Target FPGA** | No aplica | Artix-7 XC7A35T (Basys 3) | Síntesis no requerida (banco aislado) |

## 1. Qué es el experimento

`vww_tile` prueba el **primer operador puntual del MobileNetV1 de MLPerf Tiny** con pesos aprendidos y un arreglo sistólico 4×4 configurado con `K=8`. El operador `CONV_2D` número 2 usa una activación `[1,48,48,8]`, pesos `[16,1,1,8]` y una salida `[1,48,48,16]`. Se toman los canales de salida 0–3. Las cuatro activaciones de entrada son sintéticas e incluyen extremos INT8 y un píxel completamente en el punto cero.

## 2. Objetivo principal

Verificar la tesela de cómputo del operador puntual de VWW a nivel RTL: validar que los 16 acumulados INT32 crudos son correctos, que la compensación de punto cero (zero-point) se aplica correctamente, y medir la latencia de la tesela (ciclos desde `start` hasta `done`).

## 3. Implementación

- **RTL (SystemVerilog):** `systolic4x4_os.sv` (hermano de `kalagi_os4x4`) instanciado con `K=8`, 4×4 PEs.
- **Testbench:** `tb_vww_tile.sv` — envía vectores de prueba, compara acumulados crudos y compensados contra una referencia Python que calcula `bias[c] + sum_k((A[p,k] - z_a) * B[k,c])`.
- **Extractor:** `extract_vww_tile.py` — lee el FlatBuffer del modelo TFLite, comprueba identidad, operador, formas, tipos y puntos cero; genera vectores de prueba y parámetros.
- **Validación:** referencia Python con punto cero de entrada `z_a = -128` y punto cero de pesos cero.
- **Simulación:** Icarus Verilog (`iverilog`, `vvp`) dentro de Docker, o directamente en Linux.
- **Lanzador:** `run.sh` (bash) — descarga el modelo, ejecuta el extractor, compila con Icarus, simula y genera métricas.

## 4. Arquitectura general

```
activaciones [4 píxeles × 8 canales × INT8] ──► matrix_a [256 bits]
pesos [4 canales salida × 8 canales × INT8] ──► matrix_b [256 bits]
      │
      ▼
systolic4x4_os #(.K(8)) (4×4 PEs, output-stationary)
      │ 128 MACs, acumuladores INT32
      ▼
matrix_c [16 acumulados INT32]
      │
      ▼
Testbench: compensa con bias[c] - z_a * sum_k(B[k,c])
      │
      ▼
Comparación con referencia Python
```

## 5. Hallazgos

- **16 de 16 acumulados INT32 crudos exactos.**
- **128 MAC en 15 ciclos** desde aceptación de `start` a `done` (150 ns con reloj simulado de 100 MHz).
- **16 de 16 acumulados compensados exactos** al añadir `bias[c] - z_a * sum_k(B[k,c])`.
- En la primera fila, una entrada formada por ocho valores `-128` representa cero real. Después de compensar, el resultado fue el sesgo aprendido `[-1832, 2518, -909, 3142]`, tal como predice la referencia.
- La medición cubre la tesela de cómputo con operandos disponibles en los puertos. La compensación corre en el testbench, antes de la requantización.
- SHA-256 del modelo: `597a384c8c2c8a1276f04702f25013b7838f2f814f1ca7c174d295b73e3d6b7b`.

## 6. Cuello de botella

La **latencia del drenaje del arreglo sistólico** (15 ciclos para K=8 con 4×4 PEs) es el coste de cómputo intrínseco. Para una capa completa de 2.304 píxeles y 16 canales de salida, se necesitarían muchas teselas (el arreglo 4×4 solo produce 4 salidas de canal por tesela). El cuello de botella a nivel de sistema no es la tesela en sí, sino el **transporte de activaciones y pesos hacia el arreglo** y la **requantización posterior**, que no están incluidos en esta prueba aislada. La compensación de punto cero se hace en el testbench (software), no en el RTL.

## 7. Referencia bibliográfica

- Howard, A. G., et al. (2017). *MobileNets: Efficient Convolutional Neural Networks for Mobile Vision Applications*. arXiv:1704.04861.
- Kalagi, S. S., et al. (2026). *FPGA validated RISC V system on chip with a custom systolic array accelerator for edge AI inference*. Discover Artificial Intelligence, 6, 883. https://doi.org/10.1007/s44163-026-02003-7
- Chen, Y.-H., Emer, J., & Sze, V. (2016). *Eyeriss: A Spatial Architecture for Energy-Efficient Dataflow for Convolutional Neural Networks*. IEEE/ACM ISCA. https://doi.org/10.1109/ISCA.2016.40
