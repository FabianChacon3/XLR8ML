# Informe Técnico — Experimento `axi_echo`

## 0. Propósito del experimento en el entorno de trabajo

`axi_echo` no está basado en un paper académico. Es un **banco de pruebas de desarrollo** utilizado para validar y caracterizar el entorno de trabajo del proyecto XLR8ML:

- Verificar que la cadena de herramientas (Docker + imagen IIC-OSIC-TOOLS + toolchain RISC-V GCC) compila correctamente el firmware NEORV32.
- Verificar que el simulador RTL (GHDL dentro de Docker, o Vivado XSim para variantes) ejecuta correctamente el banco de pruebas.
- Verificar que el puente `xbus2axi4_bridge` entre el bus XBUS de NEORV32 y AXI4 funciona correctamente.
- Verificar que el modelo de memoria de eco VHDL (`xlr8ml_axi_echo.vhd`) responde correctamente a transacciones AXI4 de una palabra.
- Establecer una **línea base de costo de interfaz AXI** para NEORV32: medir cuántos ciclos tarda el firmware en escribir y leer bloques de distintos tamaños a través del puente XBUS–AXI4, validando que cada palabra escrita se lee correctamente de vuelta.

Este banco sirve como referencia para otros caminos de transporte (DMA, CFU, arreglos sistólicos) y para el análisis de punto de cruce entre ejecución por software y por periférico. Los resultados medidos aquí se reutilizan como tasas de referencia en otros experimentos (por ejemplo, el modelo de tráfico de `kalagi_os4x4` usa las tasas de `AXI-Echo`).

## 1. Qué es el experimento

`axi_echo` es un banco de pruebas simulado que mide el transporte de bloques de datos por la ruta **NEORV32 → XBUS → puente AXI4 → memoria de eco**. La memoria de eco es un modelo de banco (target VHDL) que responde a transacciones de palabra de 32 bits en una ventana de 1 KiB en la dirección `0xF0000000`. El ensayo usa accesos simples, sin ráfagas.

## 2. Objetivo principal

Establecer la **línea base de costo de interfaz AXI** para el procesador NEORV32: medir cuántos ciclos tarda el firmware en escribir y leer bloques de distintos tamaños a través del puente XBUS–AXI4, validando que cada palabra escrita se lee correctamente de vuelta. Los resultados sirven como referencia para otros caminos de transporte (DMA, CFU, arreglos sistólicos) y para el análisis de punto de cruce entre ejecución por software y por periférico.

## 3. Implementación

- **Firmware (RISC-V, RV32IM):** compila con GCC `-O3` dentro de la imagen IIC-OSIC-TOOLS (Docker). Corre a 100 MHz simulados con 16 KiB de IMEM, 8 KiB de DMEM, cachés desactivadas y registro intermedio de XBUS habilitado. Para cada tamaño de barrido (4, 16, 32, 64, 256 y 1024 bytes por sentido), prepara un patrón en RAM, mide escrituras al periférico y luego lecturas de vuelta usando `mcycle`. Verifica cada palabra tras cerrar la ventana de tiempo.
- **Banco RTL (VHDL):** `xlr8ml_axi_echo.vhd` implementa un modelo de memoria de 256 palabras (1 KiB) con interfaz AXI4-lite simplificada (transacciones de una palabra). Valida direcciones, tamaño y strobes, retornando `OKAY`, `SLVERR` o `DECERR`. Cuenta escrituras y lecturas AXI completadas.
- **Testbench:** `prepare_testbench.py` genera el banco de pruebas de NEORV32 (`neorv32_tb.vhd`) integrando el núcleo, el puente XBUS–AXI4 y la memoria de eco.
- **Simulación:** GHDL (dentro de Docker). Barrido de 4, 16, 32, 64, 256 y 1024 bytes en cada sentido, con siete repeticiones por tamaño (42 corridas total).
- **Lanzador:** `run.sh` (bash dentro de Docker) — extrae NEORV32, compila firmware, prepara testbench, ejecuta GHDL y valida con `summarize.py`.

## 4. Arquitectura general

```
NEORV32 core (RV32IM)
      │ XBUS
      ▼
xbus2axi4_bridge
      │ AXI4 (word transactions)
      ▼
Memoria de eco @ 0xF0000000 (256 palabras × 32 bits)
```

El núcleo accede a la memoria de eco mediante el puente empaquetado de NEORV32. El banco cuenta transferencias AXI completadas y valida que coincidan con las ejecutadas por el firmware.

## 5. Hallazgos

- Se completaron las **42 corridas con cero discrepancias**. El puente y la RAM registraron **2.443 escrituras y 2.443 lecturas AXI**.
- Las siete repeticiones de cada tamaño dieron los mismos ciclos. La medición vacía registró 29 ciclos.
- Modelo de ciclos observado: escritura `30 + 25n` y lectura `29 + 26n` ciclos para `n` palabras de 32 bits.
- Para filtro 1×1 con K=4, las cargas útiles de 32 bytes de entrada y 64 de salida son dos de los tamaños medidos.
- El primer ensayo detectó accesos fallidos porque el reset del banco se libera antes de su primer flanco de reloj. Se corrigió inicializando por reset asíncrono el estado de protocolos y contadores.

| Bytes por sentido | Escritura (ciclos) | Lectura (ciclos) |
|-------------------|-------------------|------------------|
| 4                 | 55                | 55               |
| 16                | 130               | 133              |
| 32                | 230               | 237              |
| 64                | 430               | 445              |
| 256               | 1.630             | 1.693            |
| 1.024             | 6.430             | 6.685            |

## 6. Cuello de botella

El **costo del puente XBUS–AXI4 y el protocolo de handshake por palabra** domina el transporte. Cada transferencia implica handshake de dirección (`AW`/`AR`), datos (`W`/`R`) y respuesta (`B`/`R`), más el bucle de firmware para empaquetar/deseñar palabras. No hay ráfagas (bursts), por lo que cada palabra incurre en el overhead completo del protocolo AXI. Para lotes contiguos grandes, este overhead por palabra es el limitante principal; una variante con DMA serializado (`axi_dma_probe`) mejora solo para tamaños ≥ 1024 bytes.

## 7. Uso como banco de validación de entorno

Este experimento se ejecuta para validar que el entorno de desarrollo funciona correctamente antes de lanzar experimentos más complejos (`axi_gemm`, `conv_dataflows`, `kalagi_os4x4`, `vww_axi`, `vww_tile`). Si `axi_echo` no pasa sus 42 corridas con cero discrepancias, el entorno no está listo para los experimentos restantes.
