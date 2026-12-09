# Informe Técnico — Experimento `axi_echo`

## 0. Paper de referencia

**Paper:** *Hardware coprocessor integration with NEORV32: characterization for efficient implementation of RISC-V-based AI SoCs* — Unai Sainz-Estebanez, Unai Martinez-Corral, Koldo Basterretxea. IEEE DCIS 2024. DOI: 10.1109/DCIS62603.2024.10769177.

**¿Qué hace el paper?** Caracteriza cuatro formas de acoplar coprocesadores a NEORV32: XBUS (Wishbone/AXI4-Lite, memory-mapped), SLINK (AXI4-Stream), CFS (Custom Functions Subsystem, 64 registros MMIO) y CFU (Custom Function Unit, instrucciones personalizadas). Mide latencia y throughput de cada modo usando el CSR `mcycle` en simulación (VUnit/GHDL) y en SoC completo (Complex). Los resultados clave:

| Modo | Latencia (ciclos, SoC complejo) | Throughput (dato/ciclo) |
|------|--------------------------------|-------------------------|
| XBUS | 16 (buffered/pipelined)        | 1/5                     |
| SLINK | 45 (Complex) / 6 (VC)         | 1/20 (Complex)          |
| CFU  | 8–13                           | 1/2                     |
| CFS  | 11–37                          | 1/15                    |

El paper concluye que CFU ofrece la menor latencia para coprocesadores de baja latencia interna, mientras que XBUS ofrece el mejor throughput para coprocesadores bufferizados. La medición se hace con `mcycle` (CSR 0xB00), restando 1 ciclo por el overhead de lectura del CSR.

**¿Qué hace este experimento?** `axi_echo` es un banco de pruebas simulado que mide el transporte de bloques de datos por la ruta NEORV32 → XBUS → puente AXI4 → memoria de eco (target VHDL). Esencialmente replica el modo **XBUS** del paper de Sainz-Estebanez, pero extendido a bloques de múltiples bytes (barrido de 4 a 1.024 bytes) en lugar de transferencias de una sola palabra, y usando **AXI4** (no Wishbone/AXI4-Lite puro) sobre el puente `xbus2axi4_bridge`.

**¿Qué cambia respecto al paper?**

1. **Granularidad de transferencia:** El paper mide transacciones de una sola palabra (send/receive de 32 bits). Este experimento mide bloques de 4, 16, 32, 64, 256 y 1.024 bytes, con 7 repeticiones por tamaño (42 corridas total).
2. **Protocolo bus:** El paper usa XBUS sobre Wishbone/AXI4-Lite. Este experimento usa un puente `xbus2axi4_bridge` que expone AXI4 con transacciones de una palabra (sin ráfagas/bursts).
3. **Memoria de eco:** El paper usa aceleradores de prueba genéricos (buffered/pipelined/unbuffered). Aquí la memoria de eco es un modelo VHDL (`xlr8ml_axi_echo.vhd`) que responde a direcciones en `0xF0000000` y cuenta escrituras/lecturas AXI completadas.
4. **Herramienta de simulación:** El paper usa GHDL/VUnit con FLOS tools. Este experimento se ejecutó con GHDL dentro de Docker (imagen IIC-OSIC-TOOLS).
5. **Objetivo:** El paper compara modos de acoplamiento para decidir el mejor para coprocesadores IA. Este experimento establece la **línea base de costo de interfaz AXI** para NEORV32, como referencia para otros caminos de transporte (DMA, CFU, arreglos sistólicos).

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

## 7. Referencia bibliográfica

- Sainz-Estebanez, U., Martinez-Corral, U., & Basterretxea, K. (2024). *Hardware coprocessor integration with NEORV32: characterization for efficient implementation of RISC-V-based AI SoCs*. IEEE 39th Conference on Design of Circuits and Integrated Systems (DCIS). https://doi.org/10.1109/DCIS62603.2024.10769177
