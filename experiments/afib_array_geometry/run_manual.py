"""Run bounded manual-dispatch regressions and reproduce archived defects."""
import argparse
import hashlib
import json
import re
import shutil
import subprocess
import tempfile
import uuid
from pathlib import Path
from sim_lock import simulator_lock

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]


def stimulus(channels, full=True):
    lines = []
    def emit(s):
        lines.append(s)
    def write(offset, value, response="00"):
        emit(f'axi_write_expect(base_c+{offset},x"{value:08X}","{response}");')
    def mem(address, value):
        emit(f'dmem_write_word({address},x"{value:08X}");')
    def check(address, value):
        emit(f'dmem_read_word({address},word_v); assert word_v=x"{value:08X}" report "Memory mismatch at {address}" severity failure;')
    def launch(steps):
        write(0, (steps << 26) | (((steps+position+3)//4) << 20) | (position << 8) | 7)
        emit("""for poll in 0 to 255 loop
          axi_read_expect(base_c+4,mmio_v,"00");
          exit when mmio_v(0)='1';
          assert poll<255 report "Manual timeout" severity failure;
        end loop;""")
    cases = 0
    for cout_log in range(1, 5):
        cout = 1 << cout_log
        for steps in (1, 2, 3, (16 if channels==4 else 32)-1, (16 if channels==4 else 32)):
            for position in (0,1):
                span = (steps+1)//2 if cout==2 else (position+steps-1)*(cout//4)+1
                for location in ("safe", "last", "invalid"):
                    base = 0x3000//4 if location=="safe" else 16384-span+(location=="invalid")
                    emit("resetn<='0'; for i in 0 to 4 loop wait until rising_edge(clk); end loop; resetn<='1'; for i in 0 to 3 loop wait until rising_edge(clk); end loop;")
                    for word in range(9):
                        mem(0x1000+word*4, 0x01010101)
                    for oc in range(cout):
                        write(1024+4*oc,0)
                        write(1088+4*oc,0x40000000)
                        write(1152+4*oc,1)
                    for i in range(0,cout,4):
                        write(4096+i,sum((j+1)<<(8*(j-i)) for j in range(i,min(i+4,cout))))
                    write(1216,0x007F8000)
                    write(12,(((16 if channels==4 else 32)+1)<<12)|(cout_log<<3))
                    write(16,0x80001000)
                    write(20,0x80000000+4*base,"10" if base>=16384 else "00")
                    mem(0,0xA5A5A5A5)
                    for w in range(max(0,base-1),min(16384,base+span+1)):
                        mem(w*4,0xA5A5A5A5)
                    # Unsupported group must be rejected and leave the peripheral usable.
                    write(0,(steps<<26)|(1<<20)|(position<<8)|0x17,"10")
                    write(0,((17 if channels==4 else 33)<<26)|7,"10")
                    write(0,7,"10")
                    if location=="invalid":
                        if base<16384:
                            write(0,(steps<<26)|(1<<20)|(position<<8)|7,"10")
                        check(0,0xA5A5A5A5)
                        for w in range(base,16384):
                            check(w*4,0xA5A5A5A5)
                        base=0x3000//4
                        write(20,0x80003000)
                        for w in range(base-1,base+span+1):
                            mem(w*4,0xA5A5A5A5)
                    launch(steps)
                    expected={w:0xA5A5A5A5 for w in range(base,base+span)}
                    for p in range(steps):
                        for c in range(min(cout,channels)):
                            byte=(p+(position if cout>=4 else 0))*cout+c
                            w=base+byte//4
                            shift=8*(byte%4)
                            expected[w]=(expected[w]&~(255<<shift))|((c+1)<<shift)
                    for w,value in expected.items():
                        check(w*4,value)
                    check((base-1)*4,0xA5A5A5A5)
                    if base+span<16384:
                        check((base+span)*4,0xA5A5A5A5)
                    check(0,0xA5A5A5A5)
                    # A second command after completion must also work.
                    write(16,0x80001000)
                    write(20,0x80003000)
                    launch(steps)
                    cases+=1
                    if not full:
                        return "\n".join(lines)
    emit(f'report "MANUAL_PASS,{cases}"; stop; end process; end architecture;')
    return "\n".join(lines)


def run(variant, before):
    ident=uuid.uuid4().hex[:8]
    work=HERE/"w"/("m"+ident)
    work.mkdir(parents=True)
    output=HERE/"results"/"manual"/("before" if before else "after")/variant/ident
    output.mkdir(parents=True)
    source=(HERE.parent/"afib_multichannel_autotile" if variant=="A" else HERE/"before_fixes") if before else HERE
    for name in ("conv1d_sliding_tile_v2.sv","xlr8ml_axi_conv1d_target_v2.vhd"):
        shutil.copyfile(source/name,work/name)
    bench=(HERE/"tb_transport_edges.vhd").read_text()
    bench=bench[:bench.index("    -- Configure requant parameters")]
    if before:
        body=(HERE/"auditoria_manual/estimulo.vhd.txt").read_text()
        if variant=="A":
            body=body.replace("      exit when trial=1 and CHANNELS/=4;","")
    else:
        body=stimulus(4 if variant=="C" else 2)
    (work/"tb_transport_edges.vhd").write_text(bench+body)
    tcl=(HERE/"edges.tcl").read_text().replace("[file normalize [file join $here ../..]]","{"+ROOT.as_posix()+"}")
    tcl=tcl.replace("runtime all","runtime 2ms").replace("launch_simulation","update_compile_order -fileset sim_1\nlaunch_simulation")
    (work/"edges.tcl").write_text(tcl)
    cmd=["C:/Xilinx/Vivado/2024.2/bin/vivado.bat","-mode","batch","-nojournal","-log","simulation.log","-source","edges.tcl","-tclargs",".",*("16 4" if variant=="C" else "32 2").split()]
    with (output/"console.txt").open("w") as console, simulator_lock():
        completed=subprocess.run(cmd,cwd=work,stdin=subprocess.DEVNULL,stdout=console,stderr=subprocess.STDOUT,timeout=240)
    shutil.copyfile(work/"simulation.log",output/"simulation.log")
    shutil.copyfile(work/"tb_transport_edges.vhd",output/"testbench.vhd")
    log=(output/"simulation.log").read_text(errors="replace")
    assert completed.returncode==0 and not re.search(r"^(?:Fatal|Failure|ERROR):",log,re.M),output
    if before:
        assert "AUDIT_COMPLETE" in log
        if variant=="B":
            assert "AUDIT_DONE='0'" in log and "AUDIT_3000=A5A5A5A5" in log
        else:
            assert "AUDIT_AUTOTILE_REJECTED" in log
            assert ("AUDIT_0000=A5A50402" if variant=="A" else "AUDIT_0000=08060402") in log
    else:
        assert "MANUAL_PASS,120" in log,output
    manifest={"variant":variant,"before":before,"command":cmd,"workdir":str(work),
              "sha256":{n:hashlib.sha256((work/n).read_bytes()).hexdigest() for n in
                        ("conv1d_sliding_tile_v2.sv","xlr8ml_axi_conv1d_target_v2.vhd","tb_transport_edges.vhd","edges.tcl")}}
    (output/"validated.json").write_text(json.dumps(manifest,indent=2))
    print(output,flush=True)


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--variant",choices="ABC",required=True)
    parser.add_argument("--before",action="store_true")
    args=parser.parse_args()
    if not args.before and args.variant=="A":
        parser.error("A remains the unchanged diagnostic control")
    run(args.variant,args.before)
