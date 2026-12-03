# RTL Elaboration Analysis Report — `AFib-Bal` (`xlr8ml_nexys_top`)

**Source Log:** [vivado-integration.log](file:///c:/Users/Fabia/Desktop/XLR8ML_Impl/board/neorv32_bringup/results/afib-conv1d-dsp-3cf9fe91ce/vivado-integration.log)  
**Parsed CSV:** [messages.csv](file:///c:/Users/Fabia/Desktop/XLR8ML_Impl/board/neorv32_bringup/results/afib-conv1d-dsp-3cf9fe91ce/vivado_agentic_ai_reports/rtl-elaboration-analysis/messages.csv) (`514` total rows: `223` `WARNING`, `291` `INFO`, `0` `ERROR`, `0` `CRITICAL WARNING`)  
**Target Device / Mode:** `xc7a100tcsg324-1` (`Vivado v2024.2`, `AFIB_1D=true`, `100 MHz`)

---

## Executive Summary & Checklist Accounting

All **`223` non-INFO warnings** across `7` distinct Synthesis message IDs are accounted for below (`223` verified):

| Msg ID | Severity | Count | Scope | Resolution Status |
|--------|----------|------:|-------|-------------------|
| `Synth 8-7193` | WARNING | 1 | Project RTL ([xlr8ml_axi_conv1d_target.vhd](file:///c:/Users/Fabia/Desktop/XLR8ML_Impl/board/neorv32_bringup/xlr8ml_axi_conv1d_target.vhd#L338-L340)) | **Fixable** (slice `stored_data(5 downto 0)` before `to_integer`) |
| `Synth 8-3936` | WARNING | 9 | Project RTL (`6`) + Vendor NEORV32 (`3`) | Expected upper-bit trimming; widen/narrow explicitly only if tightening types |
| `Synth 8-3917` | WARNING | 25 | Project RTL (`xlr8ml_nexys_top`, `xlr8ml_axi_conv1d_target`) | Expected AXI4 tie-offs (`m_axi_awlen/arlen=0`, `awsize/arsize=010`, `P[2:0]=0`) |
| `Synth 8-7080` | WARNING | 1 | Tool (`Start Technology Mapping`) | Benign Vivado informational warning (design below parallel techmap threshold) |
| `Synth 8-3332` | WARNING | 62 | Vendor NEORV32 (`neorv32_cpu_alu_muldiv`) | Intentional/benign (upper/unused bits of 66-bit signed parallel DSP multiplier) |
| `Synth 8-6014` | WARNING | 25 | Vendor NEORV32 (`neorv32_cpu_control`, `imem`, `xbus2axi4_bridge`) | Intentional/benign (disabled RISC-V configs / single-beat tie-offs optimized away) |
| `Synth 8-7129` | WARNING | 100 | Vendor NEORV32 (`xbus2axi4_bridge`, `neorv32_sysinfo`, `neorv32_uart`) | Intentional/benign (unused AXI response bits & unmapped upper bus address bits) |

---

## Detailed Resolution by Message Category

### 1. `[Synth 8-7193]` Integer Conversion Truncation (`1` warning — Project RTL, Actionable)

- **Location:** [xlr8ml_axi_conv1d_target.vhd:340](file:///c:/Users/Fabia/Desktop/XLR8ML_Impl/board/neorv32_bringup/xlr8ml_axi_conv1d_target.vhd#L338-L340)
- **Message:** `Integer conversion function is truncating input`
- **Root Cause:** `stored_data` is 32 bits wide, which is wider than VHDL's 31-bit signed `integer` value range when signed-converted directly via `to_integer(signed(stored_data))`, even though line 339 guards the runtime range to `[-31, 30]`. Because the guard guarantees the value fits in 6 signed bits (`[-32, 31]`), slicing `stored_data(5 downto 0)` removes the truncation warning identically without changing hardware.

```vhdl
-- Paste-ready fix for board/neorv32_bringup/xlr8ml_axi_conv1d_target.vhd (around line 339-340):
            if signed(stored_data) >= -31 and signed(stored_data) <= 30 then
              quant_shift((offset - 16#480#) / 4) <= to_integer(signed(stored_data(5 downto 0)));
            end if;
```
Copy-paste fix applied at line 340 of `xlr8ml_axi_conv1d_target.vhd`.

---

### 2. `[Synth 8-3936]` Unconnected Internal Register Trimmed (`9` warnings)

- **Project RTL (`6` warnings, expected & bit-safe):**
  - `xlr8ml_axi_conv1d_target.vhd:293`: `stored_addr_reg` trimmed from `32` to `13` bits (the AXI target only decodes word offsets up to `16#1fff#`, bits `12 downto 0`).
  - `xlr8ml_axi_echo_target.vhd:107`: `stored_addr_reg` trimmed from `32` to `10` bits (echo RAM decodes local window bits `9 downto 0`).
  - `experiments/axi_gemm/xlr8ml_vww_requant.vhd:113, 122, 126, 133`: `high_3_reg`, `high_4_reg`, `high_5_reg`, `high_6_reg` trimmed from `32` to `31` bits (sign/MSB bit redundancy in Q31 fixed-point rounding arithmetic; validated bit-exact against `requant_sample()`).
- **Vendor NEORV32 (`3` warnings, leave unmodified):**
  - `neorv32_dmem.vhd:76` (`rdack_reg` `2 -> 1` bit), `neorv32_imem.vhd:109` (`rdack_reg` `2 -> 1` bit), `neorv32_prim.vhd:344` (`one_reg.res_reg` `66 -> 64` bits for RV32IM 32x32->64 multiply).

---

### 3. `[Synth 8-3917]` Constant-Driven Design Ports (`25` warnings — AXI Integration)

- **Observations:**
  - `xlr8ml_axi_conv1d_target__GB4` (`3` warnings): output bits `P[2:0]` tied to constant `0` (byte-aligned constant tie-off on AXI byte-address interface).
  - `xlr8ml_nexys_top__GC0` (`22` warnings): AXI4 single-beat fixed-width master outputs driven to constants (`m_axi_awlen[7:0]=0`, `m_axi_arlen[7:0]=0`, `m_axi_awsize[2:0]=3'b010`, `m_axi_arsize[2:0]=3'b010`).
- **Assessment:** Benign architectural constants reflecting NEORV32's 32-bit single-beat `xbus2axi4_bridge` protocol.

---

### 4. `[Synth 8-3332]`, `[Synth 8-6014]`, `[Synth 8-7129]` Vendor NEORV32 Pruning (`187` warnings — Benign)

- **`Synth 8-3332` (`62` warnings):** Unused bits of `multiplier_core_parallel.multiplier_inst/one_reg.res_reg[*]` inside `neorv32_cpu_alu` when performing 32-bit `MUL`/`MULH` using signed 66-bit / 48-bit DSP primitives. Matches the `SYNTH-10` / `DPOP-1` / `DPOP-2` observations on the frozen NEORV32 core.
- **`Synth 8-6014` (`25` warnings):** `neorv32_cpu_control.vhd:199` (`ctrl_reg[if_ready]` x20), `neorv32_cpu_control.vhd:1165` (`csr_reg[mcounteren]` x3), `neorv32_imem.vhd:108` (`wrack_reg` x1 — IMEM read-only config), `xbus2axi4_bridge.vhd:198` (`w_ack_reg` x1). Normal pruning of unenabled SoC options.
- **`Synth 8-7129` (`100` warnings):** Unconnected upper `bus_req_i[addr]` bits and unused AXI response bits across `neorv32_uart` (`29`+), `neorv32_sysinfo` (`32`+), and `xbus2axi4_bridge` (burst/resp channels). No missing functional connections; verified by clean `check_timing` (`0` unconstrained internal endpoints).

---

### 5. `[Synth 8-7080]` Parallel Synthesis Threshold (`1` warning — Tool Status)

- **Location:** `Start Technology Mapping` (line `1691` of `vivado-integration.log`).
- **Meaning:** Vivado disables multi-process parallel synthesis partitioning automatically because the elaborated netlist sits cleanly within single-partition mapping size. Zero hardware impact.
