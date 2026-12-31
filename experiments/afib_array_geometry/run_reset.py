"""Check abort and recovery from active accelerator phases."""
from pathlib import Path
import subprocess
import tempfile
import uuid
import json
import re
import sys
from run_manual import HERE, ROOT, stimulus
from sim_lock import simulator_lock

variant=sys.argv[1]
assert variant in ("B","C")
channels=4 if variant=="C" else 2
work=HERE/"w"/("r"+uuid.uuid4().hex[:8])
work.mkdir(parents=True)
out=HERE/"results"/"reset"/variant/uuid.uuid4().hex[:8]
out.mkdir(parents=True)
bench=(HERE/"tb_transport_edges.vhd").read_text()
bench=bench[:bench.index("    -- Configure requant parameters")]
aliases="\n".join(f"    alias audit_{name} is <<signal dut.{name} : std_logic>>;" for name in
                  ("core_busy","requant_active","spad_writing","spad_out_pending"))
aliases+='\n    alias audit_run is <<signal dut.simulation_run : std_logic>>;'
bench=bench.replace("    variable a_buf,",aliases+"\n    variable a_buf,")
body=[]
for phase in ("core_busy","run","requant_active","spad_out_pending","spad_writing"):
    body.append("""
      resetn<='0';for i in 0 to 4 loop wait until rising_edge(clk);end loop;
      resetn<='1';for i in 0 to 4 loop wait until rising_edge(clk);end loop;
      dmem_write_word(0,x"A5A5A5A5");
      for i in 0 to 8 loop dmem_write_word(4096+i*4,x"01010101");end loop;
      dmem_write_word(8192,x"04030201");
      for c in 0 to 3 loop
        axi_write_expect(reg_qbias_c+c*4,x"00000000","00");
        axi_write_expect(reg_qmult_c+c*4,x"40000000","00");
        axi_write_expect(reg_qshift_c+c*4,x"00000001","00");
      end loop;
      axi_write_expect(reg_qglob_c,x"007F8000","00");
      axi_write_expect(base_c+12,x"00021010","00");
      axi_write_expect(base_c+16,x"80001000","00");
      axi_write_expect(base_c+20,x"80003000","00");
      axi_write_expect(base_c+28,x"80002000","00");
      axi_write_expect(base_c+24,x"0000000F","00");
""")
    body.append(f"wait until audit_{phase}='1';")
    body.append("""
      resetn<='0';for i in 0 to 4 loop wait until rising_edge(clk);end loop;
      resetn<='1';
      for i in 0 to 50 loop
        wait until rising_edge(clk);
        assert spad_en='0' report "Stale transaction after reset" severity failure;
      end loop;
      dmem_read_word(0,word_v);
      assert word_v=x"A5A5A5A5" report "Memory zero damaged" severity failure;
""")
    # Recovery is exercised by the same exhaustive manual matrix.
    body.append(stimulus(channels,full=False))
    body.append(f'report "RESET_PHASE_PASS,{phase}";')
body.append('report "RESET_PASS,5";stop;end process;end architecture;')
(work/"tb_transport_edges.vhd").write_text(bench+"\n".join(body))
tcl=(HERE/"edges.tcl").read_text().replace("[file normalize [file join $here ../..]]","{"+ROOT.as_posix()+"}")
for name in ("conv1d_sliding_tile_v2.sv","xlr8ml_axi_conv1d_target_v2.vhd"):
    (work/name).write_bytes((HERE/name).read_bytes())
core=work/"conv1d_sliding_tile_v2.sv"
core.write_text(core.read_text().replace("output reg         busy,",
    "output wire audit_run,\n    output reg         busy,").replace(
    "endmodule","assign audit_run = pipe_v1;\nendmodule"))
peripheral=work/"xlr8ml_axi_conv1d_target_v2.vhd"
peripheral.write_text(peripheral.read_text().replace("      busy, done     : out std_logic;",
    "      audit_run : out std_logic;\n      busy, done     : out std_logic;").replace(
    "  signal core_reset,","  signal simulation_run : std_logic;\n  signal core_reset,").replace(
    "      busy => core_busy,","      audit_run => simulation_run,\n      busy => core_busy,"))
(work/"edges.tcl").write_text(tcl.replace("runtime all","runtime 5ms"))
cmd=["C:/Xilinx/Vivado/2024.2/bin/vivado.bat","-mode","batch","-nojournal","-log","simulation.log",
     "-source","edges.tcl","-tclargs",".",*("16 4" if variant=="C" else "32 2").split()]
with (out/"console.txt").open("w") as stream, simulator_lock():
    result=subprocess.run(cmd,cwd=work,stdin=subprocess.DEVNULL,stdout=stream,stderr=subprocess.STDOUT,timeout=240)
log=(work/"simulation.log").read_text(errors="replace")
(out/"simulation.log").write_text(log)
(out/"testbench.vhd").write_bytes((work/"tb_transport_edges.vhd").read_bytes())
assert result.returncode==0 and "RESET_PASS,5" in log and not re.search(r"^(?:Fatal|Failure|ERROR):",log,re.M),out
(out/"validated.json").write_text(json.dumps({"variant":variant,"phases":5,"workdir":str(work)},indent=2))
print(out)
