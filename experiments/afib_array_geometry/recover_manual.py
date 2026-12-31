"""Run a completed XSim snapshot when the Vivado launcher fails after elaboration."""
import hashlib
import json
import shutil
import subprocess
import sys
from pathlib import Path
from run_manual import HERE

out=Path(sys.argv[1]).resolve()
work=HERE/"w"/("m"+out.name)
sim=work/"project/geometry_edges.sim/sim_1/behav/xsim"
snapshot=sim/"xsim.dir/tb_vec_dmem_edges_behav/xsimk.exe"
assert snapshot.exists()
assert (work/"tb_transport_edges.vhd").read_bytes()==(out/"testbench.vhd").read_bytes()
script=sim/"manual_standalone.tcl"
script.write_text("run 2ms\nquit\n")
cmd=["C:/Xilinx/Vivado/2024.2/bin/xsim.bat","tb_vec_dmem_edges_behav",
     "-tclbatch",script.as_posix(),"-log",(out/"standalone.log").as_posix()]
with (out/"standalone_console.txt").open("w") as stream:
    result=subprocess.run(cmd,cwd=sim,stdin=subprocess.DEVNULL,stdout=stream,stderr=subprocess.STDOUT,timeout=120)
log=(out/"standalone.log").read_text(errors="replace")
assert result.returncode==0 and "MANUAL_PASS,120" in log and not any(
    error in log for error in ("Fatal:","Failure:","ERROR:")),out
(out/"standalone_validated.json").write_text(json.dumps(dict(
    command=cmd,cases=120,exit_code=result.returncode,
    source_sha256={name:hashlib.sha256((work/name).read_bytes()).hexdigest() for name in
        ("conv1d_sliding_tile_v2.sv","xlr8ml_axi_conv1d_target_v2.vhd","tb_transport_edges.vhd")},
    original_failure="Vivado could not read elaborate.log after successfully building the snapshot"),indent=2))
print("MANUAL_STANDALONE_PASS",out)
