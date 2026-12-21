# Verificación formal de cumplimiento ISA con RISCOF (`NEORV32 6232d44c` vs `Spike 1.1.1-dev`)

Validación local reproducible del núcleo **NEORV32** fijado en el proyecto (`vendor/neorv32-6232d44c.tar.gz`, versión interna `v01.13.07.03`, perfil puro `RV32IM_Zicsr_Zifencei` con `RISCV_ISA_C = false`) usando el framework oficial **RISCOF 1.25.3** y la suite **riscv-arch-test 3.9.1** ejecutada en Docker (`GHDL 5.0.1` vs `Spike 1.1.1-dev`).

## Resumen de resultados

| Suite (`riscv-arch-test 3.9.1`) | Tests ejecutados | Aprobados | Fallidos | Notas |
|---|---:|---:|---:|---|
| `rv32i_m/I` | 39 | **39** | 0 | 100% bit-exacto vs Spike |
| `rv32i_m/M` | 8 | **8** | 0 | 100% bit-exacto vs Spike |
| `rv32i_m/Zifencei` | 1 | **1** | 0 | 100% bit-exacto vs Spike |
| `rv32i_m/privilege` | 15 | **14** | 1 | Única discrepancia: `ebreak.S` (ver análisis abajo) |
| **Total** | **63** | **62** | **1** | `98,4%` en reporte oficial (`report.html`) |

Archivos archivados en `results/`:
- [`results/summary.csv`](results/summary.csv): resultado por test (`PASS`/`FAIL`).
- [`results/report.html`](results/report.html): reporte HTML oficial generado por RISCOF 1.25.3.

> **Alcance de la evidencia:** Esta verificación cubre el RTL exacto del CPU NEORV32 (`neorv32_top` con `BOOT_MODE_SELECT=1`, `BOOT_ADDR_CUSTOM=0x80000000`, `RISCV_ISA_C=false`, `RISCV_ISA_M=true`, `RISCV_ISA_Zicntr=true`, `CPU_FAST_MUL_EN=true`, `CPU_FAST_SHIFT_EN=true`) simulado en GHDL 5.0.1 sobre un bus XBUS de `4 MiB`. No cubre las extensiones propietarias `Xcfu` (`dot4` / `z-score`) ni la integración física en la Nexys A7-100T.

## Análisis de la única discrepancia: `rv32i_m/privilege/src/ebreak.S`

No corresponde a un defecto funcional del CPU, sino a una **divergencia legal según la especificación RISC-V Privileged §3.1.16** entre NEORV32 y Spike respecto al valor escrito en `mtval` ante una excepción `ebreak` (`mcause = 3`):

| Línea de firma | Campo | DUT (`NEORV32`) | Referencia (`Spike`) | Causa |
|---:|---|---:|---:|---|
| 1 | `test_A_res[0]` | `deadbeef` | `00000000` | El handler `arch_test.h` abortó antes de retornar |
| 2 | `test_A_res[1]` | `deadbeef` | `11111111` | El handler `arch_test.h` abortó antes de retornar |
| 3 | `mtrap_sigptr[0]` | `000008d3` | `000008d3` | **Coincide** (`ebreak` disparó trap correctamente) |
| 6 | `mtrap_sigptr[3]` | `deadbeef` | `0000003c` | `mtval` relativo (`0x80000268 - 0x8000022c`) |
| 7 | `canary` | `6f5ca309` | `6f5ca309` | **Coincide** |

- En `neorv32_cpu_control.vhd`, para excepciones síncronas `ecause(1 downto 0) = "11"` (como `ebreak`), NEORV32 asigna `csr.mtval <= (others => '0')`, comportamiento explícitamente permitido por la especificación privilegiada (*"`mtval` is either set to zero or written with exception-specific information"*).
- En cambio, `Spike 1.1.1-dev` escribe `mtval = PC` (`0x80000268`).
- El handler de `riscv-arch-test 3.9.1` (`env/arch_test.h`, línea 1456) ejecuta `bltu T2, T3, cleanup_epilogs` al intentar relocalizar `mtval`; cuando `mtval == 0` (`< rvtest_data_begin`), salta directamente a `cleanup_epilogs`, omitiendo el guardado de `mtrap_sigptr[3]` y el retorno a las instrucciones `sw` posteriores al `ebreak`.

## Infraestructura y correcciones aplicadas al arnés

- **Imagen Docker:** `xlr8ml-riscof:local` construida desde [`Dockerfile`](Dockerfile) sobre `xlr8ml-dev:local` (`GHDL 5.0.1` + `xPack GCC 15.2.0`), agregando `device-tree-compiler` (`dtc` requerido por Spike), `/opt/spike` (`1.1.1-dev`), `riscof==1.25.3` y `riscv-arch-test` fijado en el tag `3.9.1`.
- **Mapa de memoria XBUS ([`neorv32_riscof_tb.vhd`](neorv32_riscof_tb.vhd)):** RAM byte-addressable de `4 MiB` (`0x80000000..0x803FFFFF`, ampliada porque `jal-01.S` ocupa `1.765.792 B`) y registros MMIO de control de firma en **`0x90000000..0x90000008`** (fuera de la región IO interna `0xF0000000` de NEORV32).
- **Compatibilidad `tohost` ([`env/model_test.h`](env/model_test.h), [`spike_plugin/env/model_test.h`](spike_plugin/env/model_test.h)):** La definición de `.tohost` / `tohost` / `fromhost` se colocó dentro de `RVMODEL_DATA_BEGIN` para garantizar su emisión en todos los tests de `riscv-arch-test 3.9.1`.
- **Parche `.option rvc` → `.option norvc` ([`run_in_docker.sh`](run_in_docker.sh)):** La macro `LA()` de `riscv-arch-test 3.9.1` (`env/arch_test.h:486`) activa `.option rvc` antes de `.align UNROLLSZ`, lo que bajo GNU `binutils 2.45` (`xPack GCC 15.2.0`) emite relleno `0x0001` (`c.nop`) ilegal en compilaciones puras `RV32IM` (`RISCV_ISA_C = false`). Se copia `env` a `/work/env_norvc` y se sustituye `.option rvc` por `.option norvc`.
- **Normalización hexadecimal ([`neorv32_plugin/riscof_neorv32.py`](neorv32_plugin/riscof_neorv32.py)):** VHDL `hwrite` escribe hexadecimal en mayúsculas mientras Spike escribe en minúsculas y RISCOF 1.25.3 compara de forma sensible a mayúsculas; el plugin normaliza la firma DUT a minúsculas.
- **Paralelismo:** Ambos plugins ejecutan compilación y simulación con `ThreadPoolExecutor(max_workers=4)` (`jobs=4` en [`config.ini`](config.ini)), completando los 63 tests en **~1 min 38 s**.

## Reproducción

```powershell
docker build -t xlr8ml-riscof:local experiments/riscof_compliance
.\experiments\riscof_compliance\run_riscof.ps1
```
