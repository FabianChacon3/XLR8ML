# Timing Methodology, DRC, & f_max Audit Report — `AFib-Bal` (`16x2`)

**Device:** `xc7a100tcsg324-1` (`100.000 MHz` target, `10.000 ns` period)  
**Evidence Artifacts:**
- SoC Post-Route Timing: [soc_timing_routed.rpt](file:///c:/Users/Fabia/Desktop/XLR8ML_Impl/board/neorv32_bringup/results/afib-conv1d-dsp-3cf9fe91ce/vivado_agentic_ai_reports/timing-methodology/results/soc_timing_routed.rpt)
- SoC Top-30 Timing Paths: [soc_top30_paths.rpt](file:///c:/Users/Fabia/Desktop/XLR8ML_Impl/board/neorv32_bringup/results/afib-conv1d-dsp-3cf9fe91ce/vivado_agentic_ai_reports/timing-methodology/results/soc_top30_paths.rpt)
- SoC Methodology & DRC: [soc_methodology.rpt](file:///c:/Users/Fabia/Desktop/XLR8ML_Impl/board/neorv32_bringup/results/afib-conv1d-dsp-3cf9fe91ce/vivado_agentic_ai_reports/timing-methodology/results/soc_methodology.rpt) | [soc_drc_routed.rpt](file:///c:/Users/Fabia/Desktop/XLR8ML_Impl/board/neorv32_bringup/results/afib-conv1d-dsp-3cf9fe91ce/vivado_agentic_ai_reports/timing-methodology/results/soc_drc_routed.rpt)
- OOC Accelerator Audit (`xlr8ml_axi_conv1d_target`): [accel_ooc_timing_routed.rpt](file:///c:/Users/Fabia/Desktop/XLR8ML_Impl/board/neorv32_bringup/results/afib-conv1d-dsp-3cf9fe91ce/vivado_agentic_ai_reports/timing-methodology/results/accel_ooc_timing_routed.rpt) | [accel_ooc_top20_paths.rpt](file:///c:/Users/Fabia/Desktop/XLR8ML_Impl/board/neorv32_bringup/results/afib-conv1d-dsp-3cf9fe91ce/vivado_agentic_ai_reports/timing-methodology/results/accel_ooc_top20_paths.rpt) | [accel_ooc_drc_routed.rpt](file:///c:/Users/Fabia/Desktop/XLR8ML_Impl/board/neorv32_bringup/results/afib-conv1d-dsp-3cf9fe91ce/vivado_agentic_ai_reports/timing-methodology/results/accel_ooc_drc_routed.rpt) | [accel_ooc_methodology.rpt](file:///c:/Users/Fabia/Desktop/XLR8ML_Impl/board/neorv32_bringup/results/afib-conv1d-dsp-3cf9fe91ce/vivado_agentic_ai_reports/timing-methodology/results/accel_ooc_methodology.rpt)

---

## 1. Timing Closure & Maximum Frequency (`f_max`) Summary

| Scope | WNS (ns) | WHS (ns) | WPWS (ns) | Failing Endpoints | Extrapolated `f_max` (MHz) | Limiting Factor |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| **Full SoC (`xlr8ml_nexys_top`)** | `+0.580` | `+0.054` | `+3.750` | `0 / 15858` | `106.16` | `packing_reg` -> `requantizer/CE` route (`8.688 ns`, fanout `116`) |
| **CPU Domain (Path #3 inside SoC)** | `+0.920` | — | — | `0` | `110.13` | `regfile_reg` -> `CARRY4` ALU chain -> `regfile_reg` (`11` levels) |
| **Conv1D DSP Path (Path #18 in SoC)** | `+1.313` | — | — | `0` | `115.11` | `win_reg` -> `DSP48E1/A` (`DPIP-1`/`DPOP-2` unpipelined MAC) |
| **OOC Accelerator (`xlr8ml_axi_conv1d_target`)** | `+1.171` | `+0.098` | `+4.020` | `0 / 10902` | `113.26` | `stride2_r_reg` -> `DSP48E1/A[28]` (`MREG=0`, `AREG=0`) |

> **Key Architectural Insight:** `AFib-Bal`'s SoC frequency headroom (`+0.580 ns`, `~106.2 MHz`) is throttled **not** by arithmetic depth, but by a zero-logic-level clock-enable net (`afib_target.conv1d/packing` driving `116` FFs inside `xlr8ml_vww_requant`, `95.01 %` routing delay). Once that CE fanout is resolved, the SoC ceiling rises to NEORV32's internal `~110.1 MHz` BRAM-to-ALU-to-BRAM path, while the standalone accelerator OOC ceiling is set at `~113.3 MHz` by `DPIP-1`/`DPOP-2` in `conv1d_sliding_tile`.

---

## 2. Methodology Checks (`report_methodology`)

| Rule ID | Severity | SoC Count | OOC Count | Affected Instances | Resolution / Cost Assessment |
| --- | --- | ---: | ---: | --- | --- |
| `SYNTH-6` | Warning | 23 | 2 | `act_ram_reg`, `weight_ram_reg` (2 accel) + `21` NEORV32 RAMs | Adding BRAM output reg (`DOA_REG`/`DOB_REG`) changes read latency `1 -> 2` cycles; unneeded because BRAMs are not on critical path once `DPIP-1`/`DPOP-2` are pipelined in `conv1d_sliding_tile`. |
| `SYNTH-10` | Warning | 4 | 0 | `neorv32` `multiplier_core_parallel.multiplier_inst` | Vendor 32x32 parallel multiplier (frozen CPU core). |
| `TIMING-18` | Warning | 3 | 387 | SoC: `resetn_0`, `uart0_rxd_i_0`, `uart0_txd_o_0` | Asynchronous board reset & 115200-baud UART; OOC `387` are expected raw AXI ports in out-of-context synthesis. Recommend `set_false_path` on async UART/reset if cleaning check_timing, or leaving synchronized UART untouched. |

---

## 3. DRC Audit (`report_drc` — `0` Errors)

| Rule ID | Severity | SoC Count | OOC Count | Root Cause | Fix & Resource / Latency Cost |
| --- | --- | ---: | ---: | --- | --- |
| `DPIP-1` | Warning | 30 | 30 | `g_lane[1..15].g_oc[0..1].sum_reg` DSP `A[29:0]` input driven without `AREG=1` (`win[2*p]` mux) | Register `lane_act_r` before product (`PIPE_DSP=1`). Cost: `0` DSP, `~256` FFs (`8b x 32` for `16x2`), `+1` cycle per kernel step. Eliminates `Setup_dsp48e1_CLK_A` critical path in OOC/array. |
| `DPOP-2` | Warning | 36 | 32 | `32` conv1d DSPs (`MREG=0`, combinational multiply into `sum_reg`) + `4` NEORV32 DSPs | Register `prod_r` (`16b x 32`, inferred inside `DSP48E1` `MREG=1`!). Cost: `0` DSP, `0` extra FFs (uses built-in DSP `MREG`!), `+1` cycle per kernel pass. Eliminates all `32` array `DPOP-2` warnings and saves DSP switching power. |
| `DPOP-1` | Warning | 2 | 0 | NEORV32 `multiplier_inst/res0` & `res0__0` (`PREG=0`) | Frozen NEORV32 vendor core. |
| `REQP-1839` | Warning | 20 (cap) | 18 | OOC: `weight_ram_reg` driven by async-reset FFs (`core_reset_reg`, `w_we_reg`, `w_waddr_reg`). SoC also hits NEORV32 `dmem` | Switch `xlr8ml_axi_conv1d_target.vhd` control/BRAM-interface registers (`act_push`, `w_we`, `w_waddr`, `core_reset`) to **synchronous reset** (zero LUT/DSP cost; removes all `18` `REQP-1839` checks in accel). |
| `REQP-1840` | Warning | 8 | 8 | `act_ram_reg` `WEA[1:0]` & `WEBWE[1:0]` driven by async-reset FFs (`act_push_reg`, `core_reset_reg`) | Resolved alongside `REQP-1839` by synchronous reset in `xlr8ml_axi_conv1d_target.vhd` (removes all `8` `REQP-1840` checks). |
| `CFGBVS-1` | Warning | 1 | 1 | Missing `CFGBVS` / `CONFIG_VOLTAGE` in XDC | Add `set_property CFGBVS VCCO [current_design]` and `set_property CONFIG_VOLTAGE 3.3 [current_design]` to `nexys.xdc` for Nexys A7 Bank 14/0 `3.3V` (`0` LUT/FF cost). |
| `PDRC-132/134` | Warning | 2 | 0 | Router LUT pair packing in `SLICE_X24Y31` | Benign Vivado placer/router advisory (`0` timing/functional impact). |

---

## 4. Quantitative Cost-Benefit Projection for `AFib-MaxEff` vs `AFib-Bal`

1. **Fixing `DPIP-1` + `DPOP-2` (`PIPE_DSP=1` in `conv1d_sliding_tile.sv`) + `packing` CE fanout:**
   - Adds **0 DSPs**, **~1 FF/bit (`lane_act_r`) + internal DSP `MREG`** (uses silicon `MREG` inside `DSP48E1`), and only **`+2` cycles per `RUN` window** (`~64` extra cycles out of `586k` Conv1D cycles = **`+0.01 %` latency** — completely negligible).
   - Expected benefit: raises standalone Conv1D OOC `f_max` well above NEORV32 (`>113 MHz`), removes the `8.688 ns` `packing_reg` route bottleneck (`+0.580 ns` -> bounded by CPU `~0.920 ns` / `110 MHz`), and reduces `DSP48E1` glitch dynamic power (`DPOP-2` notes significant power savings from `MREG=1`).
2. **However, per Amdahl's Law, `f_max` alone yields at most `~10 %` E2E speedup (`106 -> 110 MHz`), whereas `84.04 %` (`3,088,215` of `3,674,693` cycles) of `CNN1` E2E time is spent in NEORV32 software (`Residual Add = 1,124k`, `PreAct ReLU = 691k`, `MaxPool = 490k`, `AvgPool = 300k` cycles).**
   - Therefore, `AFib-MaxEff` must combine **hardware pipelining (`DPIP-1`/`DPOP-2`/`REQP`/`packing` CE fix)** with **lightweight co-acceleration of those dominant non-Conv1D CPU operators** rather than blindly expanding DSP lanes (`32x2`), while verifying bit-exact parity and full P&R metrics.
