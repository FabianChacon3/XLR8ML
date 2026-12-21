# Validación del ecosistema XLR8ML: ISA → CPU → SoC

Este experimento aislado cierra las brechas de validación del ecosistema base exigidas por el **Plan TG** (secs. `2.b.viii` estándares RISC-V, `2.c.ii` integridad microarquitectónica del núcleo, `6.3` cierre del SoC elegido y `6.5` verificación funcional).

> **Estrategia de validación en 3 capas (alcance honesto):** esta suite dirigida **no reemplaza** una corrida exhaustiva de cumplimiento formal como `RISCOF` / `riscv-arch-test` con oráculo `Spike`/`Sail`. La evidencia del proyecto se apoya en tres capas complementarias:
> 1. **Cumplimiento *upstream* de NEORV32** (`v01.13.07.03`, commit `6232d44c`), validado por su repositorio oficial contra `riscv-arch-test`.
> 2. **Integridad SHA-256 del núcleo intacto** ([`verify_cpu_integrity.py`](verify_cpu_integrity.py)), que demuestra que los `18` archivos `core/neorv32_cpu*.vhd` no fueron modificados (salvo el *hook* oficial `neorv32_cpu_alu_cfu.vhd` cuando `CFU_EN=true`).
> 3. **Suite dirigida `10/10` de frontera SoC con oráculo externo en host** ([`generate_oracle.py`](generate_oracle.py) + [`firmware/soc_val_main.c`](firmware/soc_val_main.c) + [`validate_soc.py`](validate_soc.py)), ejecutada en **Vivado XSim 2024.2 @ 100 MHz** sobre el RTL final de producción ([`experiments/afib_real_e2e/xlr8ml_axi_conv1d_target.vhd`](../afib_real_e2e/xlr8ml_axi_conv1d_target.vhd)). Complementada posteriormente con cumplimiento formal local **[`RISCOF` (`62/63`)](../riscof_compliance/README.md)** y simulación gate-level **[SDF posruteo](../sdf_timing_sim/README.md)**. La validación física en la Digilent Nexys A7-100T permanece pendiente al no disponer de tarjeta física.

---

## 1. Perfil ISA y compilador congelado

La justificación cuantitativa de cada extensión y parámetro elegido (`M`, `FAST_MUL/SHIFT`, `FAST_MUL_REGS=1`, `C`, `Zba/Zbb/Zicond`, `Xcfu`, `Zfinx`) se mide en [`experiments/neorv32_isa_explore/`](../neorv32_isa_explore/README.md).

| Parámetro | Valor congelado | Evidencia |
|---|---|---|
| Núcleo / Revisión | `NEORV32` `v01.13.07.03` (commit fijado `6232d44c`) | `vendor/neorv32-6232d44c.tar.gz` |
| SHA-256 tarball vendor | `4bd93a841765882a5e0dae0d7801226ecde74627102e5eb93689dcb5339ffee1` | [`results/cpu_integrity.txt`](results/cpu_integrity.txt) |
| ISA hardware reportada | `rv32imx_zicntr_zicsr_zifencei_zkt_xcfu` (`misa = 0x40801100`, `mxisa = 0x0000009b`) | [`results/soc-validation/simulation.log`](results/soc-validation/simulation.log) |
| Opciones de ajuste CPU | `CPU_FAST_MUL_EN=true` (`fast_mul_regs=1`), `CPU_FAST_SHIFT_EN=true`, sin caché (`ICACHE=DCACHE=false`), `BOOT_MODE_SELECT=2` | [`build_soc_val.tcl`](build_soc_val.tcl) |
| Compilador / Flags | Vitis 2024.2 GCC `13.3.0`, `-march=rv32im_zicsr_zifencei -mabi=ilp32 -O3 -mstrict-align` | [`results/soc-validation/compiler.txt`](results/soc-validation/compiler.txt) |
| Memoria interna SoC | `IMEM = 64 KiB`, `DMEM = 64 KiB` (doble puerto `xlr8ml_shared_dmem.vhd`) | [`xlr8ml_nexys_top.vhd`](../afib_timing_closure/xlr8ml_nexys_top.vhd) |
| Acelerador final validado | `experiments/afib_real_e2e/xlr8ml_axi_conv1d_target.vhd` (SHA-256 `40a6ba6139dd...`) | [`results/cpu_integrity.txt`](results/cpu_integrity.txt) |
| Reloj / Bus externo | `100 MHz`, `XBUS_EN=true`, `XBUS_TIMEOUT=2048`, puente `xbus2axi4_bridge` | [`build_soc_val.tcl`](build_soc_val.tcl) |

---

## 2. Auditoría de integridad de la microarquitectura CPU (Plan TG sec. 2.c.ii)

El script [`verify_cpu_integrity.py`](verify_cpu_integrity.py) extrae el tarball oficial `neorv32-6232d44c.tar.gz`, calcula el SHA-256 de los **61 archivos VHDL** de `neorv32/rtl/` (incluidos los **18 archivos `core/neorv32_cpu*.vhd`**), aplica `prepare-scratchpad.py`, instala el plugin estándar CFU y registra el SHA-256 del acelerador final `afib_real_e2e/xlr8ml_axi_conv1d_target.vhd`. Resultado completo en [`results/cpu_integrity.txt`](results/cpu_integrity.txt):

- **Archivos `core/neorv32_cpu*.vhd` modificados por el puerto B de DMEM:** **`0`** (pipeline, ALU, `muldiv`, `shifter`, `control`, `counters`, `frontend`, `lsu`, `pmp`, `regfile` **100 % intactos**).
- **Wrappers SoC modificados para cablear el segundo puerto de DMEM:** exactamente **`2`**:
  1. `core/neorv32_top.vhd` (`5de15d28258d → 5fd2a07c457b`)
  2. `system_integration/neorv32_vivado_ip.vhd` (`0404c874ab61 → 93bfd1f07faf`)
- **Interfaz estándar CFU (cuando `CFU_EN=true`):** reemplaza únicamente `core/neorv32_cpu_alu_cfu.vhd` (`f6172da1bee4 → 4463f968e42d`), que es el *hook* oficial de NEORV32 para `custom-0` (`0x0b`), sin alterar el pipeline del procesador.
- **Veredicto:** **`PASS`**.

---

## 3. Suite dirigida ISA → CPU → SoC con oráculo externo (`10/10 PASS`)

A diferencia de `neorv32/sw/example/processor_check` (diseñado solo para el testbench completo `neorv32_tb` con >20 periféricos), [`firmware/soc_val_main.c`](firmware/soc_val_main.c) valida la integración real de XLR8ML sobre `afib_real_e2e`.

**Correcciones metodológicas aplicadas (auditoría del 20 dic. 2026):**
- **Eliminación de autocomparación circular en `TEST_RV32M_MULDIV`:** anteriormente comparaba `mul`/`div`/`rem` en ensamblador contra operadores C compilados en el mismo NEORV32 con `-march=rv32im`. Ahora [`generate_oracle.py`](generate_oracle.py) precalcula en Python (enteros exactos en el host) 4 pares × 8 instrucciones + 6 casos borde y emite constantes literales en `firmware/val_oracle.h` y hashes esperados en [`results/soc-validation/oracle_expected.json`](results/soc-validation/oracle_expected.json).
- **Dos bugs reales detectados y corregidos en `run_conv_once()`:** al añadir verificación de hash `FNV-1a` de `buf_out` en `TEST_BUS_DETERMINISM`, se descubrió que la prueba original escribía `REG_SHAPE` desplazado 1 bit de menos (`<< 7` / `<< 11` en lugar de `<< 8` / `<< 12`) y `REG_QGLOB = 0` (que fijaba `clamp = [0, 0]`). Corregidos ambos, la salida coincide bit a bit con Python (`0x2668e7a0`, `conv_cpu=129/129`, `conv_rtl=33/33`).
- **Cobertura de `REG_VEC_ADD_CFG (0x118)` y `VD_RES_MUL`:** añadida la prueba #9 (`TEST_VEC_ADD_CFG`) con dos pares reales de pesos de `afib_real_e2e` (`red2_add`: `66/103`, `blue0_add`: `72/132`).
- **Validación externa en host:** [`validate_soc.py`](validate_soc.py) coteja los valores `misa/mxisa/marchid/mimpid` y todos los hashes `FNV-1a` impresos por UART contra `oracle_expected.json`.

| # | Prueba | Qué valida | Resultado observado |
|---|---|---|---|
| 1 | **`TEST_ISA_CSR`** | `misa`, `mxisa`, `marchid`, `mimpid`, monotonicidad y calibración de `mcycle` / `minstret` | **`PASS`** — `misa=0x40801100`, `mxisa=0x0000009b`, `marchid=0x00000013`, `mimpid=0x01130703`, `empty=3`, `loop=944`, `instret=200` |
| 2 | **`TEST_RV32I_ALU_MEM`** | ALU RV32I, *barrel shifter* (`CPU_FAST_SHIFT_EN=true`, shifts `0, 1, 31`), saltos y `lb/lbu/lh/lhu/lw/sb/sh/sw` | **`PASS`** — `err=0x0` |
| 3 | **`TEST_RV32M_MULDIV`** | 4 pares × 8 ops RV32M (`mul/mulh/mulhsu/mulhu/div/rem/divu/remu`) + 6 bordes vs. **literales Python** | **`PASS`** — `vecs=4`, `ops=8`, `hash=0x92acc051`, `err=0x0` |
| 4 | **`TEST_TRAPS_CPU`** | Instalación RTE + disparo y recuperación limpia de ilegal (`mcause=2`), `ecall` (`mcause=11`) y `lw` desalineado (`mcause=4`) | **`PASS`** — `ill=1/2`, `ecall=1/11`, `misal_ld=1/4` |
| 5 | **`TEST_FENCE_ORDERING`** | Barreras `fence rw, rw` y `fence.i` sin excepciones ni corrupción | **`PASS`** — `val=0x88888888`, `traps=0` |
| 6 | **`TEST_CFU_DOT4`** | Instrucción `Xcfu dot4` (`custom-0 = 0x0b`) en 8 vectores INT8 extremos vs. **literales Python** | **`PASS`** — `vectors=8`, `hash=0x4b21982e`, `errors=0` |
| 7 | **`TEST_AXI_SLVERR_TRAP`** | Lectura/escritura MMIO no mapeada (`0xF00003FC`) → AXI `SLVERR` → trampa `mcause=5/7` y recuperación | **`PASS`** — `rd=1/5/0xf00003fc`, `wr=1/7/0xf00003fc` |
| 8 | **`TEST_SHARED_DMEM_GUARD`** | `+Vec` DMEM (pesos default `69/59`) con canarios `0xA5`, cola de `7 B` (`wstrb`) y `SLVERR` por desalineación/`count=0` | **`PASS`** — `tail=7`, `canary_ok=1`, `misalign_slverr=1`, `zero_cnt_slverr=1`, `hash=0xfdf0ef83` |
| 9 | **`TEST_VEC_ADD_CFG`** | `REG_VEC_ADD_CFG (0x118)` + `VD_RES_MUL` con `red2_add (66/103)` y `blue0_add (72/132)` vs. **literales Python** | **`PASS`** — `cases=2`, `hash=0x970d2f06`, `err=0x0` |
| 10 | **`TEST_BUS_DETERMINISM`** | Repetición consecutiva de `+Vec` DMEM y `Conv1D` Auto-Tile+WDMA (ciclos **y** hash `FNV-1a` de `buf_out`) | **`PASS`** — `vec_cpu=173/173`, `vec_rtl=96/96`, `vec_hash=0xc75d1273`, `conv_cpu=129/129`, `conv_rtl=33/33`, `conv_hash=0x2668e7a0` |

Resumen del validador: **`ECOSYSTEM_VALIDATION PASS (10/10 tests + external oracle hashes verified)`** ([`results/soc-validation/simulation.log`](results/soc-validation/simulation.log), [`manifest.txt`](results/soc-validation/manifest.txt)).

---

## 4. Cierre del contraste de SoC (Plan TG sec. 6.3)

Con esta suite + el desglose posruteo archivado en [`docs/00_Proyecto_y_Guias/03_Comparacion_NEORV32_PULPissimo.md`](../../docs/00_Proyecto_y_Guias/03_Comparacion_NEORV32_PULPissimo.md), **`NEORV32-SoC`** queda fijado como plataforma única de trabajo frente a **`PULPissimo-Ref`** (`v7.0.0`, variante `24 KiB` L2):
- **Área y temporización en `xc7a100tcsg324-1`:** `NEORV32-SoC` (`1.689` LUT base / `1.661–1.984` LUT con `64K/64K`, `WNS > +1,0 ns` @ `100 MHz`) frente a `PULPissimo-Ref` (`53.748` LUT = `84,78 %`, `WHS −0,276 ns`, `154` violaciones de *hold*). Incluso sustituyendo el núcleo `CV32E40P` por `Ibex`, la infraestructura periférica/interconexión de PULPissimo retiene `~34.700 LUT`.
- **Alcance pendiente declarado:** el contraste de ciclos `AXI-Echo` en `PULPissimo-Ref` quedó bloqueado en `0 ps` dentro de XSim, y la validación física en la Nexys A7-100T sigue pendiente al no disponer de tarjeta física. El cumplimiento formal ISA local sobre `NEORV32 6232d44c` ya se completó en [`riscof_compliance`](../riscof_compliance/README.md) (`62/63 PASS`, con `ebreak.S` divergente solo por `mtval=0` legal según §3.1.16), y la verificación posruteo gate-level (`xpm_cdc_async_rst` + `report_cdc` limpio + `timesim_func.log PASS` + diagnóstico del bug `INTERCONNECT=0 ps` de XSim 2024.2) en [`sdf_timing_sim`](../sdf_timing_sim/README.md).

---

## 5. Reproducción

```powershell
# 1. Auditoría SHA-256 de integridad del CPU NEORV32 + acelerador final
python -B .\experiments\ecosystem_validation\verify_cpu_integrity.py

# 2. Regenerar oráculo externo + ejecutar suite 10/10 en Vivado XSim 2024.2 (100 MHz)
.\experiments\ecosystem_validation\run_soc_validation.ps1 -Runtime 3ms
```
