# Informe General — Proyecto XLR8ML (rama `exploratorio`)

## 1. Estado del repositorio

- **Origen:** https://github.com/FabianChacon3/XLR8ML
- **Ruta local:** `C:\Users\josep\OneDrive\Escritorio\XLR8ML`
- **Rama creada:** `exploratorio` (a partir de `main`)
- **Fecha de clonación:** 09 de diciembre de 2026

## 2. Situación de Vivado 2025.2

**Vivado no está instalado en este equipo.** Las verificaciones realizadas:

| Herramienta | Estado | Ruta |
|-------------|--------|------|
| Docker | Instalado, daemon no corriendo | `C:\Users\josep\AppData\Local\Programs\DockerDesktop\resources\bin\docker.exe` |
| Python 3.11 | Disponible | `C:\Users\josep\AppData\Local\Programs\Python\Python311\python.exe` |
| Vivado 2025.2 | ✅ Instalado | `C:\AMDDesignTools\2025.2\Vivado\bin\vivado.bat` |
| GHDL | No disponible | — |
| Icarus Verilog | No disponible | — |
| make / gcc / riscv-gcc | No disponibles | — |

**Consecuencia:** no se puede ejecutar ninguno de los experimentos que requiera Vivado XSim, que es la mayoría del proyecto. Los experimentos que usan únicamente GHDL o Icarus Verilog tampoco pueden correrse nativamente porque esas herramientas no están instaladas.

## 3. Ajustes realizados para Vivado 2025.2

Se actualizaron las rutas por defecto y verificaciones de versión en los siguientes lanzadores de `2024.2` a `2025.2`:

| Archivo | Cambio |
|---------|--------|
| `experiments/axi_gemm/run.ps1` | `$Vivado = '.../2025.2/bin/vivado.bat'` |
| `experiments/conv_dataflows/run.ps1` | idem |
| `experiments/conv_dataflows/run-axi.ps1` | idem |
| `experiments/soc_echo_common/run.ps1` | idem |
| `experiments/axi_dma_probe/run.ps1` | idem |
| `experiments/kalagi_os4x4/run-sweep.ps1` | idem |
| `experiments/kalagi_os4x4/README.md` | comandos de síntesis a 2025.2 |
| `tools/setup-env.ps1` | ruta por defecto y check de versión a 2025.2 |

> **Nota:** Los logs de simulación históricos en `results/` siguen referenciando Vivado 2024.2 porque son evidencia de corridas previas; no se modificaron para preservar la trazabilidad.

## 4. Experimentos del proyecto

| # | Experimento | Qué mide | Herramientas requeridas | Informe |
|---|-------------|----------|------------------------|---------|
| 1 | `axi_echo` | Línea base de transporte AXI (NEORV32 → eco) | Docker + GHDL | `informes/01_axi_echo.md` |
| 2 | `axi_dma_probe` | DMA interno de NEORV32 vs copia por CPU | Docker + Vivado XSim | `informes/02_axi_dma_probe.md` |
| 3 | `axi_gemm` | GEMM 4×4: C puro vs periférico AXI | Docker + Vivado XSim | `informes/03_axi_gemm.md` |
| 4 | `conv_dataflows` | Flujos OS / WS / RS de convolución | Vivado XSim + Síntesis ✅ EJECUTADO | `informes/04_conv_dataflows.md` |
| 5 | `kalagi_os4x4` | Arreglo sistólico 4×4 de Kalagi, barrido de tamaños | XSim + Síntesis ✅ EJECUTADO | `informes/05_kalagi_os4x4.md` |
| 6 | `soc_echo_common` | Línea base de copia por CPU (NEORV32 y PULPissimo) | Docker + Vivado XSim | `informes/06_soc_echo_common.md` |
| 7 | `vww_axi` | Capa puntual de VWW: C / AXI / CFU dot4 | Docker + Vivado XSim | `informes/07_vww_axi.md` |
| 8 | `vww_tile` | Tesela INT8 de VWW, 16 acumulados, compensación ZP | Docker + Icarus Verilog | `informes/08_vww_tile.md` |

## 5. Requisitos para correr los experimentos

Para poder ejecutar el flujo completo se necesita:

1. **Vivado 2025.2** instalado en `C:\AMDDesignTools\2025.2\Vivado\bin\vivado.bat` (ya verificado funcionando).
2. **Docker Desktop** en modo contenedores Linux, con el daemon iniciado.
3. Construir la imagen de desarrollo: `.\tools\setup-env.ps1` o `docker build -t xlr8ml-dev:local .`.
4. Para experimentos de simulación RTL pura (GHDL/Icarus): instalar GHDL e Icarus Verilog nativamente o usarlos dentro del contenedor Docker.

Cada experimento tiene su propia sección "Repetir" en su README con el comando exacto (generalmente `.\run.ps1` o `.\run.sh`).

## 6. Hallazgos principales (de la documentación existente)

- **axi_echo:** 42 corridas, cero discrepancias, 2.443 escrituras y 2.443 lecturas AXI. Modelo de ciclos: escritura `30+25n`, lectura `29+26n`.
- **axi_dma_probe:** CPU gana hasta 256 B; DMA gana a 1.024 B (punto de cruce entre ambos).
- **axi_gemm:** Aceleración 1,68× (GCC -O3) y 3,20× (GCC -O2) del arreglo AXI sobre C puro. El arreglo interna tarda 11 ciclos por tesela.
- **conv_dataflows:** OS es el mejor flujo (4,76× sobre C). RS reduce lecturas de activaciones de 576 a 240 B por franja (58,3 %) pero tiene ciclos de precarga adicionales.
- **kalagi_os4x4:** 11 ciclos (K=4), 15 ciclos (K=8). El 8×8 da 2,61× de cómputo aislado sobre 4×4 pero usa el doble de DSP (64 vs 32).
- **soc_echo_common:** NEORV32 completó 15 idas y vueltas. PULPissimo quedó en 0 ps (no se pudo simular).
- **vww_axi:** Capa completa VWW: C 8.850.511 ciclos vs AXI 5.898.295 ciclos (33,4 % reducción, 1,501×). La requantización domina el perfil AXI (67,3 %).
- **vww_tile:** 16 de 16 acumulados exactos, 128 MAC en 15 ciclos.

## 7. Estado de ejecución

| Experimento | Estado | Observación |
|-------------|--------|-------------|
| `conv_dataflows` | ✅ Ejecutado | XSim + síntesis con Vivado 2025.2, `FLOW_SWEEP_PASS` |
| `kalagi_os4x4` | ✅ Ejecutado | XSim + síntesis con Vivado 2025.2, `TILE_SWEEP_PASS` |
| `axi_echo` | ⏸️ Pendiente | Requiere Docker (GHDL en contenedor) |
| `axi_dma_probe` | ⏸️ Pendiente | Requiere Docker + Vivado XSim |
| `axi_gemm` | ⏸️ Pendiente | Requiere Docker + Vivado XSim |
| `soc_echo_common` | ⏸️ Pendiente | Requiere Docker + Vivado XSim |
| `vww_axi` | ⏸️ Pendiente | Requiere Docker + Vivado XSim |
| `vww_tile` | ⏸️ Pendiente | Requiere Docker + Icarus Verilog |

## 8. Cuellos de botella identificados

| Experimento | Cuello de botella principal |
|-------------|----------------------------|
| axi_echo | Overhead del handshake AXI por palabra (sin ráfagas) |
| axi_dma_probe | Sondeo (polling) del registro DONE y coste de configuración del descriptor DMA |
| axi_gemm | Empaquetado/carga de operandos y recuperación de resultados vía AXI |
| conv_dataflows | Empaquetado y carga hacia el bloque (89 % de la ventana AXI); tráfico externo igual para los 3 flujos |
| kalagi_os4x4 | Ciclos de llenado/vaciamiento del pipeline sistólico; uso de DSP (64 en 8×8) |
| soc_echo_common | Bucle de copia por CPU palabra a palabra |
| vww_axi | Requantización en CPU (67,3 % de ciclos AXI); tráfico de pesos sin residencia |
| vww_tile | Latencia de drenaje del arreglo sistólico (15 ciclos); transporte no incluido en la prueba aislada |

---

**Para ejecutar los 6 experimentos pendientes:** instalar **Docker Desktop** (el CLI está presente pero no el daemon), iniciar Docker, y ejecutar los lanzadores `.\run.ps1` de cada experimento. Vivado 2025.2 ya está configurado en todos los scripts en `C:\AMDDesignTools\2025.2\Vivado\bin\vivado.bat`. Los informes individuales en `informes/` contienen el detalle completo de cada experimento.