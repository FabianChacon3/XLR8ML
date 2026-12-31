# Guía de reproducción y validación en placa — XLR8ML

> Cómo preparar el entorno, qué corre **sin Docker** (solo Vivado + Vitis 2024.2 en Windows) y qué usa Docker, comandos clave de simulación y *checklist* para la tarjeta física **Digilent Nexys A7-100T** (`xc7a100tcsg324-1`).

---

## 1. Requisitos e instalación inicial

En Windows x86-64:
- **Git** (`core.autocrlf=false` para conservar saltos de línea Linux en scripts `.sh`).
- **Vivado 2024.2 + Vitis 2024.2** con soporte para Artix-7 (`xc7a100tcsg324-1`).
- **Python 3.10+** en `PATH`.
- **Docker Desktop** (motor Linux) — *solo* necesario para las 2 tareas listadas en la sección 2 (reserva ~17 GB si bajas la imagen `iic-osic-tools`).

```powershell
git clone -c core.autocrlf=false https://github.com/FabianChacon3/XLR8ML.git
cd XLR8ML

# Comprueba compilador RISC-V en Docker y referencia C de Conv1D (32.768 salidas)
.\tools\setup-env.ps1

# Añade simulación integrada NEORV32 + GEMM-4x4 por AXI en Vivado XSim
.\tools\setup-env.ps1 -Check XSim
```

---

## 2. Qué corre en Windows (SIN Docker) vs qué usa Docker

| Entorno | Herramientas | Qué se ejecuta ahí |
| --- | --- | --- |
| **Windows nativo (SIN Docker)** | Vivado 2024.2 + Vitis 2024.2 (`C:/Xilinx/Vitis/2024.2/gnu/riscv/nt/riscv64-unknown-elf`) | **Siempre** XSim, simulación *gate-level*, síntesis, *Place & Route*, timing/potencia (`SAIF`) y carga en Nexys (`JTAG`/`UART`). Además compila el firmware de los experimentos AFib recientes, `ddr2_burst_dma`, `ddr2_integrated_soc`, `har_1d_cnn`, `ecosystem_validation`, `neorv32_isa_explore`, `sdf_timing_sim` y `axi_gemm/firmware/build-vitis.ps1`. |
| **Docker — Toolchain libre** ([`tools/docker/Dockerfile`](../tools/docker/Dockerfile)) | Debian + `xpack-riscv-none-elf-gcc 15.2.0-1` (verificado con `sha256sum`) + `ghdl-mcode` + `iverilog` *(imagen fijada en `tools/run-sim.ps1`: `sha256:b87b3f1a...` con GCC `16.1.0`)* | **Obligatorio** para las simulaciones VHDL rápidas en **`GHDL`** (`tools/run-sim.ps1`) y `Bender` de PULPissimo. También lo usan los bancos antiguos (`afib_1d`, `afib_profile`, `afib_cfu_profile`, `axi_dma_probe`, `axi_gemm/run.ps1`, `conv_dataflows/run-axi.ps1`, `soc_echo_common`, `ddr2_transport`) para fijar GCC entre PCs (aunque al ser `rv32im` pueden recompilarse con el GCC de Vitis). |
| **Docker — Cumplimiento RISC-V** ([`experiments/riscof_compliance/Dockerfile`](../experiments/riscof_compliance/Dockerfile)) | `xlr8ml-dev:local` (`GHDL 5.0.1`) + **`Spike 1.1.1-dev`** + **`riscof 1.25.3`** + `riscv-arch-test 3.9.1` | **Obligatorio** para el examen oficial de conformidad RISC-V (`62/63 PASS`), exclusivo de Linux. |

---

## 3. Comandos principales por experimento

```powershell
$image  = 'hpretl/iic-osic-tools@sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c'
$vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat'

# Réplica Conv1D inicial (GHDL en Docker, salida en experiments/baseline_replicas/results/)
.\tools\run-sim.ps1              # L=64 en NEORV32
.\tools\run-sim.ps1 -HostCheck   # L=2048 en C nativo (32.768 salidas)

# GEMM-4x4 integrado en XSim
.\experiments\axi_gemm\run.ps1 -Image $image -Vivado $vivado -Optimization O3
```

Para cualquier otro experimento, entra a su carpeta `experiments/<nombre>/` y sigue su `README.md` (cada uno contiene sus parámetros y salidas en `results/`):
- **Acelerador unificado (`CNN1`, `HAR`, `CNN4`):** [experiments/afib_multichannel_autotile/README.md](../experiments/afib_multichannel_autotile/README.md)
- **Cierre de despliegue y potencia `SAIF` (`xlr8ml-unified-a-nexys.bit`):** [experiments/afib_unified_signoff/README.md](../experiments/afib_unified_signoff/README.md)
- **Optimización `z-score`:** [experiments/afib_zscore_opt/README.md](../experiments/afib_zscore_opt/README.md)
- **DDR2 dual-clock integrado:** [experiments/ddr2_integrated_soc/README.md](../experiments/ddr2_integrated_soc/README.md)
- **Reset `xpm_cdc_async_rst` y *gate-level*:** [experiments/sdf_timing_sim/README.md](../experiments/sdf_timing_sim/README.md)
- **Validación `10/10` / ISA / RISCOF:** [ecosystem_validation](../experiments/ecosystem_validation/README.md) · [neorv32_isa_explore](../experiments/neorv32_isa_explore/README.md) · [riscof_compliance](../experiments/riscof_compliance/README.md)

---

## 4. *Checklist* para validar en la Digilent Nexys A7-100T física

> **Estado actual:** Pendiente. Las consultas JTAG del 30 de nov., 5 de dic. y 29 de dic. de 2026 reportaron `0` dispositivos detectados ([log 5 dic.](../board/neorv32_bringup/results/jtag-2026-12-05-auditoria.log)).

1. Conectar la Nexys A7-100T por USB (alimentación + JTAG + UART).
2. Verificar detección JTAG desde `board/neorv32_bringup/`:
   ```powershell
   & 'C:\Xilinx\Vivado\2024.2\bin\vivado.bat' -mode batch -source board\neorv32_bringup\check-jtag.tcl
   ```
3. Abrir terminal serie en **`19200 baudios, 8N1`**.
4. Programar el **bitstream oficial de producción** y, opcionalmente, los de referencia histórica en orden de complejidad siguiendo [board/neorv32_bringup/README.md](../board/neorv32_bringup/README.md):
   - **Principal (producción unificada `A`, `0` DRC/`CFGBVS-1`, CDC limpio):** [`experiments/afib_unified_signoff/results/xlr8ml-unified-a-nexys.bit`](../experiments/afib_unified_signoff/results/xlr8ml-unified-a-nexys.bit) (`SHA-256: 03113d7f59526948f87e636f7611a612ac24805684227f6764c7fd9a72dbaf7d`).
   - Referencia histórica / diagnóstico: arranque base (`neorv32_profiler_base.bit`), `AXI-Echo`, `GEMM-4x4`, `VWW576` y `AFib-MinArea` / `Bal` / `MaxEff16` / `MaxEff32` (anotar `logits`, ciclos reales y huellas `SHA-256` del bitstream/firmware frente a XSim).
5. Guardar el log de placa en `board/neorv32_bringup/results/` con fecha (ej. `jtag-YYYY-MM-DD.log`).

---

## 5. Cómo ubicar la biblioteca de papers (`TG_Lectures`)

Los PDFs y la escritura académica **no están dentro de este repositorio** (para mantener Git liviano y no duplicar documentos): viven en la carpeta hermana `../TG_Lectures/` dividida en dos carpetas principales: `01_Lecturas/` (PDFs, catálogo, fichas y `README.md` dentro de cada grupo temático) y `02_Guia_del_Proyecto/` (Plan TG, publicación, glosario, manual didáctico, figuras, evidencia e historial).
