"""Stage variant sources and record the exact inputs to each experiment."""
import hashlib
import json
import shutil
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
work, variant, output = Path(sys.argv[1]), sys.argv[2], Path(sys.argv[3])
source = ROOT / "experiments/afib_multichannel_autotile" if variant == "A" else (
    HERE / "adaptive" if variant == "D" else HERE)
for name in ("conv1d_sliding_tile_v2.sv", "xlr8ml_axi_conv1d_target_v2.vhd"):
    shutil.copyfile(source / name, work / name)
if len(sys.argv)>5 and sys.argv[5]=="1":
    assert variant=="B", "The grouping control uses the experimental 32x2 RTL"
    peripheral=work/"xlr8ml_axi_conv1d_target_v2.vhd"
    peripheral.write_text(peripheral.read_text().replace("GROUP_WRITES : boolean := true", "GROUP_WRITES : boolean := false"))
unmonitored_sources={name:hashlib.sha256((work/name).read_bytes()).hexdigest()
                     for name in ("conv1d_sliding_tile_v2.sv","xlr8ml_axi_conv1d_target_v2.vhd")}
if len(sys.argv) > 4 and sys.argv[4] == "1":
    core = work / "conv1d_sliding_tile_v2.sv"
    monitor = """
    // synthesis translate_off
    integer trace_layer = -1, trace_preload = 0, trace_run = 0, trace_other = 0;
    always @(posedge clk) begin
      if (reset) trace_layer = -1;
      else begin
        if (cfg_write && !busy) trace_layer = trace_layer + 1;
        if (start && !busy) begin
          trace_preload = 0; trace_run = 0; trace_other = 0;
        end else if (busy) begin
          if (state == PRELOAD || state == PRELOAD_FAST || state == SHIFT_ALIGN)
            trace_preload = trace_preload + 1;
          else if (state == RUN) trace_run = trace_run + 1;
          else trace_other = trace_other + 1;
        end
        if (done)
          $display("GEOMETRY_TILE,%0d,%0d,%0d,%0d,%0d,%0d",
            trace_layer, out_pos_r, og_r, trace_preload, trace_run, trace_other);
      end
    end
    // synthesis translate_on
"""
    core.write_text(core.read_text().replace("endmodule", monitor + "\nendmodule"))
    reference=(HERE / "golden_core.sv.txt").read_text()
    if variant=="D":
        reference=reference.replace("gp<LANES","gp<effective_lanes").replace("gc<OUT_CH","gc<effective_out_ch")
        for value in ("gp","out_group","og_r"):
            reference=reference.replace(value+"*OUT_CH",value+"*effective_out_ch")
    core.write_text(core.read_text().replace("endmodule", reference + "\nendmodule"))
    rq = work / "xlr8ml_vww_requant.vhd"
    rq.write_text((ROOT / "experiments/axi_gemm/xlr8ml_vww_requant.vhd").read_text().replace(
        "end architecture;", (HERE / "golden_requant.vhd.txt").read_text() + "\nend architecture;"))
    peripheral = work / "xlr8ml_axi_conv1d_target_v2.vhd"
    peripheral.write_text(peripheral.read_text().replace(
        "end architecture;", (HERE / "profile_peripheral.vhd.txt").read_text() + "\nend architecture;"))
    reference=(HERE / "golden_output.vhd.txt").read_text()
    if variant=="D":
        reference=reference.replace("AFIB_LANES","active_lanes").replace("AFIB_OUT_CH","active_out_ch")
    peripheral.write_text(peripheral.read_text().replace(
        "end architecture;", reference + "\nend architecture;"))
bench = (ROOT / "experiments/afib_timing_closure/xlr8ml_board_tb.vhd").read_text()
end_tag={"cnn1_reg":"END_REAL_E2E","har_at":"END_HAR_AT","cnn4_at":"END_CNN4_AT","impl_unified":"END_REAL_E2E"}[output.parent.name]
bench=bench.replace("use ieee.std_logic_1164.all;","use ieee.std_logic_1164.all;\nuse ieee.numeric_std.all;\nlibrary neorv32;\nuse neorv32.neorv32_package.all;")
bench=bench.replace("  signal clk :",f'  constant END_TAG : string := "{end_tag}";\n  signal simulation_done : boolean := false;\n  signal clk :')
bench=bench.replace("    wait for REPORT_MS * 1 ms;","    wait until simulation_done for REPORT_MS * 1 ms;")
bench=bench.replace("    wait;\n  end process;","    wait for 20 ns;std.env.stop;wait;\n  end process;")
bench=bench.replace("  report_counters : process",(HERE/"finish_on_uart.vhd.txt").read_text()+"\n  report_counters : process")
# Count actual shared-memory transactions including vector operators.
bench = bench.replace("  report_counters : process", """
  memory_monitor : process
    alias enable is <<signal dut.spad_en : std_logic>>;
    alias mask is <<signal dut.spad_wstrb : std_logic_vector(3 downto 0)>>;
    variable reads, writes, bytes_written : natural := 0;
  begin
    wait until rising_edge(clk);
    if enable = '1' then
      if mask = "0000" then
        reads := reads + 1;
      else
        writes := writes + 1;
        for i in 0 to 3 loop
          if mask(i) = '1' then bytes_written := bytes_written + 1; end if;
        end loop;
      end if;
    end if;
    if simulation_done or now = REPORT_MS * 1 ms + 5 ns then
      report "GEOMETRY_MEMORY," & natural'image(reads) & "," &
        natural'image(writes) & "," & natural'image(bytes_written);
      wait;
    end if;
  end process;

  report_counters : process""")
(work / "xlr8ml_board_tb.vhd").write_text(bench)
def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
files = list(work.glob("*.vhd")) + list(work.glob("*.sv")) + list(work.glob("*.tcl"))
files += list((work / "neorv32/rtl").rglob("*.vhd"))
files += list((work / "firmware").glob("*"))
manifest = {
    "schema": 2,
    "output_reference": len(sys.argv)>4 and sys.argv[4]=="1",
    "unmonitored_sources": unmonitored_sources,
    "variant": variant,
    "profile": len(sys.argv) > 4 and sys.argv[4] == "1",
    "revision": subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT, text=True).strip(),
    "git_status": subprocess.check_output(["git", "status", "--short"], cwd=ROOT, text=True),
    "constraints_sha256": digest(ROOT / "experiments/afib_timing_closure/nexys_timed.xdc"),
    "command": sys.argv,
    "inputs": {f.relative_to(work).as_posix(): digest(f) for f in files if f.is_file()},
    "harness": {f.name: digest(f) for f in HERE.glob("*")
                if f.suffix in {".py", ".ps1", ".tcl", ".vhd", ".sv", ".txt"}},
}
(output / "manifest.json").write_text(json.dumps(manifest, indent=2))
(output / "workdir.txt").write_text(str(work))
