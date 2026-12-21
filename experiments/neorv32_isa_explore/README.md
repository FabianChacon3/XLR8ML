# Exploración ISA y microarquitectura de NEORV32 (`6232d44c`) en XLR8ML

Experimento aislado que evalúa de forma controlada **qué extensiones ISA y parámetros de ajuste de `NEORV32 v01.13.07.03` (`6232d44c`)** convienen realmente para XLR8ML en la **Nexys A7-100T (`xc7a100tcsg324-1`, `100 MHz`)**, respaldando con mediciones reproducibles cada decisión congelada del proyecto.

> **Alcance de la evidencia:** los ciclos, `instret` y paridades `FNV-1a` provienen de simulación conductual **Vivado XSim 2024.2 @ 100 MHz** contra el oráculo externo en host [`oracle.py`](oracle.py) ([`results/oracle_expected.json`](results/oracle_expected.json)). La utilización, temporización (`WNS`/`WHS`/`f_max`) y conteos DRC `DPOP-1/2` provienen de **síntesis y P&R posruteo en Vivado 2024.2** del SoC base NEORV32 (`IMEM = 64 KiB`, `DMEM = 64 KiB`, sin caché, sin acelerador externo para aislar el delta del procesador). Todas las variantes se compilaron con **un único compilador**: **Vitis 2024.2 GCC 13.3.0** (`-O3`, ABI `ilp32`).

---

## 1. Cargas reales del banco (`firmware/explore_main.c`)

Datos extraídos en modo solo lectura de [`afib_real_e2e/firmware/cnn1_real_model.h`](../afib_real_e2e/firmware/cnn1_real_model.h) (muestra real `AFib_pac457` y pesos reales `CNN1_cal_INT8`):

| Kernel | Descripción | Hash dorado (`FNV-1a`) |
|---|---|---|
| **`K1_zscore`** | Normalización `zscore_q12_to_int8()` exacta sobre `2.049` muestras ECG Q12 | `0x4ecb76f1` |
| **`K2_dense`** | `Dense(1026 → 3)` INT8 empaquetada (`logits = [0, -17, 0]`; ruta escalar en `N0..N5, N7` y `Xcfu dot4` en `N6`) | `0x52b6e770` |
| **`K3_conv1d_sw`** | `Conv1D(len=256, Cin=2, Cout=2, K=16, pad_left=7)` + requantización INT8 exacta (`512` salidas) | `0x49194117` |
| **`K4_vec_sw`** | `Residual Add (69, 59)` + `PreAct ReLU` + `MaxPool2 s=2` en SW (`1.024 B → 512 B`) | `0x4d7705c5` |
| **`K5_fp32`** *(sonda aparte)* | Acumulación de varianza FP32 (`fadd/fsub/fmul/fcvt`, sin `fdiv/fsqrt`) sobre `AFib_pac457` en `N2_softfloat` vs. `N7_zfinx` | `var_int = 357071` |

---

## 2. Resultados consolidados (`results/summary.csv`)

### 2.1 Rendimiento en simulación, tamaño de código y área/timing posruteo (`N0..N7`)

| Config | `-march` | `text` (B) | `K1_zscore` | `K2_dense` | `K3_conv1d_sw` | `K4_vec_sw` | Total `K1–K4` | LUT | FF | BRAM | DSP | `WNS` (ns) · `f_max` | DRC `DPOP-1/2` |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|:---:|
| **`N0_rv32i`** | `rv32i_zicsr_zifencei` | `20.320` | `7.378.486`* | —* | —* | —* | —* | `1.286` | `966` | `25` | `0` | `+1,219` · `113,88 MHz` | `0 / 0` |
| **`N1_rv32im_slow`** | `rv32im_zicsr_zifencei` | `17.316` | `884.180` | `315.409` | `1.034.984` | `234.658` | `2.469.231` | `1.596` | `1.141` | `25` | `0` | `+0,842` · `109,19 MHz` | `0 / 0` |
| **`N2_rv32im_fast1`** *(base)* | `rv32im_zicsr_zifencei` | `17.316` | `305.764` | `71.381` | `446.696` | `108.658` | `932.499` | `1.661` | `1.102` | `25` | `4` | `+1,111` · `112,50 MHz` | `2 / 4` |
| **`N3_rv32im_fast2`** | `rv32im_zicsr_zifencei` | `17.316` | `318.087` | `74.465` | `463.848` | `108.658` | `965.058` | `1.661` | `1.165` | `25` | `4` | `+1,100` · `112,36 MHz` | `2 / 4` |
| **`N4_rv32imc`** | `rv32imc_zicsr_zifencei` | **`15.216`** | `310.407` | `72.168` | `447.520` | `110.494` | `940.589` | `1.823` | `1.121` | **`21`** | `4` | `+1,130` · `112,74 MHz` | `2 / 4` |
| **`N5_bitmanip`** | `rv32im_zba_zbb_zicond_...` | `17.200` | `300.281` | `66.749` | `445.000` | `98.160` | `910.190` | `2.014` | `1.240` | `25` | `4` | `+0,966` · `110,69 MHz` | `2 / 4` |
| **`N6_prod_xcfu`** *(prod.)* | `rv32im_zicsr_zifencei` + `Xcfu` | `17.208` | `305.764` | **`21.250`** | `446.696` | `108.658` | **`882.368`** | `1.984` | `1.187` | `25` | `4` | `+1,020` · `111,36 MHz` | `2 / 4` |
| **`N7_zfinx`** | `rv32im_zfinx_zicsr_zifencei` | `17.524` | `305.764` | `71.381` | `446.696` | `108.658` | `932.499` | `2.633` | `1.677` | `25` | `6` | `+0,383` · `103,98 MHz` | `3 / 6` |

*\*En `N0_rv32i`, solo `K1_zscore` (`ok=1`) consumió **`7.378.486` ciclos (`73,8 ms` @ 100 MHz, `24,1×` más lento que `N2`)** y agotó el horizonte de `90 ms` de XSim antes de ejecutar `K2–K4` (`note=K1_only_90ms_cap` en `summary.csv`). Todas las configuraciones `N1–N7` completaron `K1–K4` con `ok=1`.*

### 2.2 Sonda FP32 (`K5_fp32`): `N2_softfloat` vs. `N7_zfinx`

| Variante | Ciclos `K5_fp32` | `instret` | `var_int` | Aceleración | Nota |
|---|---:|---:|---:|---:|---|
| **`N2_softfloat`** *(libgcc SW)* | `2.532.285` | `796.301` | `357071` | `1,00×` | Mismo hardware que `N2`; solo `soft-float` añadió ~4,4 KiB al `.text` en la sonda preliminar (`21.692 B` vs. `17.316 B`) |
| **`N7_zfinx`** *(FP32 en regs enteros)* | **`331.510`** | **`24.607`** | `357071` | **`7,64×`** | `9` instr. FP32 nativas; cuesta **`+972 LUT`, `+575 FF`, `+2 DSP`** y baja `f_max` en **`−8,52 MHz`** |

![Exploración ISA y Microarquitectura de NEORV32 en Nexys A7-100T](results/neorv32_isa_tradeoff.png)

---

## 3. Hallazgos clave y matriz de decisiones para XLR8ML

| Parámetro / Extensión | Evidencia medida vs. `N2` (`1.661 LUT`, `932.499` cic, `112,50 MHz`) | Decisión en XLR8ML | Justificación técnica |
|---|---|---|---|
| **`RISCV_ISA_M`** (`N0 → N1/N2`) | Sin `M`, `text` crece `+3.004 B` (`+17,3 %`) y `K1_zscore` se dispara **`24,1×`** (`7,38 M` vs. `305,8 k` cic) por ahorrar solo `375 LUT` y `4 DSP`. | **Activada (`true`)** | Imprescindible para aritmética entera y `z-score` / requantización en SW. |
| **`CPU_FAST_MUL_EN` + `CPU_FAST_SHIFT_EN`** (`N1 → N2`) | Cuesta solo **`+65 LUT`, `4 DSP`** (y `−39 FF`); mejora `f_max` (`109,19 → 112,50 MHz`) y acelera **`2,65×`** el total (`K2_dense`: **`4,42×`**, `K1`: **`2,89×`**, `K3`: **`2,32×`**, `K4`: **`2,16×`**). | **Activada (`true`)** | Mejor retorno rendimiento/área de todo el barrido; explica también la brecha histórica de ciclos C en los builds de placa VWW/GEMM. |
| **`CPU_FAST_MUL_REGS = 2`** (`N2 → N3`) | **`+63 FF`**, **`+3,5 %` ciclos** (`932.499 → 965.058`), `f_max` sin mejora (`112,50 → 112,36 MHz`) y **mismos avisos `DPOP-1/2 = 2/4`**. | **Mantener `1`** | No limpia los avisos `DPOP` ni sube `WNS`; añade latencia innecesaria al multiplicador. |
| **`RISCV_ISA_C`** (`N2 → N4`) | Emite `1.066` instr. de 16 bits, reduce `.text` **`−12,1 %`** (`17.316 → 15.216 B`) y **ahorra `4` tiles `RAMB36`** en `IMEM` (`8 → 4` al bajar de `16 KiB`!); cuesta **`+162 LUT`**, `+0,9 %` ciclos y mantiene `f_max = 112,74 MHz`. | **Opcional (`false` en prod. actual; recomendada si crece IMEM)** | Excelente opción si `CNN4` o varios modelos llenan `IMEM` o se busca recortar BRAM. |
| **`Zba + Zbb + Zicond`** (`N2 → N5`) | Emite `7 Zba`, `15 Zbb` y `0 Zicond`. Cuesta **`+353 LUT` (`+21,3 %`)** y `−1,81 MHz` para apenas **`−2,4 %` ciclos** (`K4_vec_sw`: `−9,7 %`, `K2`: `−6,5 %`, `K1`: `−1,8 %`). | **Descartada (`false`)** | En NEORV32 el coprocesador *bitmanip* es multiciclo; rinde mucho menos por LUT que `Xcfu dot4`. |
| **`RISCV_ISA_Xcfu` (`dot4`)** (`N2 → N6`) | Cuesta **`+323 LUT` (`+19,4 %`)**, **`0` DSP extra**, y acelera `K2_dense` **`3,36×`** (`71.381 → 21.250` cic; en la red `afib_autotile_cfu` con `unroll ×4` alcanzó **`5,61×`**). | **Activada (`true`)** | Más pequeña que `N5_bitmanip` y >10× mayor ganancia en `Dense(1026→3)`. |
| **`RISCV_ISA_Zfinx`** (`N2 → N7`) | Acelera **`7,64×`** la sonda FP32 frente a `soft-float`, pero cuesta **`+972 LUT` (`+58,5 %`), `+575 FF`, `+2 DSP`** y degrada **`f_max` a `103,98 MHz`** (`−8,52 MHz`, `WNS +0,383 ns`). | **Descartada (`false`)** | El flujo de XLR8ML es 100 % entero `INT8/INT32` (incluido `z-score` Q12); no justifica el costo en área ni la caída de `f_max`. |

---

## 4. Reproducción

Desde la raíz del repositorio en PowerShell (Vivado/Vitis 2024.2 y Python en `PATH`):

```powershell
# 1. Ejecutar simulaciones XSim (N0..N7 + N2_softfloat)
.\experiments\neorv32_isa_explore\run_explore.ps1 -Configs N0_rv32i,N1_rv32im_slow,N2_rv32im_fast1,N3_rv32im_fast2,N4_rv32imc,N5_bitmanip,N6_prod_xcfu,N7_zfinx,N2_softfloat -SkipImpl

# 2. Ejecutar síntesis y P&R posruteo (N0..N7, xc7a100tcsg324-1 @ 100 MHz)
.\experiments\neorv32_isa_explore\run_explore.ps1 -Configs N0_rv32i,N1_rv32im_slow,N2_rv32im_fast1,N3_rv32im_fast2,N4_rv32imc,N5_bitmanip,N6_prod_xcfu,N7_zfinx -SkipSim

# 3. Consolidar summary.csv y regenerar figura
python -B .\experiments\neorv32_isa_explore\analyze_explore.py
```

*Nota: los directorios temporales de Vivado se crean en `%TEMP%` y se eliminan automáticamente al finalizar cada configuración.*
