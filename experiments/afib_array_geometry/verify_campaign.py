"""Verify a selected campaign without merging historical measurements."""
import argparse
import csv
import hashlib
import json
import subprocess
import re
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
OBJCOPY="C:/Xilinx/Vitis/2024.2/gnu/riscv/nt/riscv64-unknown-elf/bin/riscv64-unknown-elf-objcopy.exe"


def validate_matrix(records):
    expected={(v,t,p) for v in "ABC" for t in ("cnn1_reg","cnn4_at","har_at") for p in (False,True)}
    keys=[(r["variant"],r["target"],r["profile"]) for r in records]
    if len(keys)!=len(set(keys)) or set(keys)!=expected:
        raise ValueError("Missing or duplicate campaign run")


def verify(folder):
    records=json.loads((folder/"campaign.json").read_text())
    validate_matrix(records)
    signatures={}
    cycles={}
    shapes=list(csv.DictReader((HERE/"results/geometry_estimate.csv").open()))
    measured=[]
    for record in records:
        d=HERE/record["folder"]
        data=json.loads((d/"validated.json").read_text())
        manifest=json.loads((d/"manifest.json").read_text())
        assert record["exit_code"]==0
        target=record["target"]
        hashes={k.replace(chr(92),"/"):v for k,v in manifest["inputs"].items()}
        cpu={k:v for k,v in hashes.items() if "neorv32_cpu" in k or k.endswith(
            ("neorv32_top.vhd","neorv32_vivado_ip.vhd","xbus2axi4_bridge.vhd","xlr8ml_nexys_top.vhd"))}
        executable=d/"firmware-comparison.bin"
        if not executable.exists():
            work=Path((d/"workdir.txt").read_text())
            subprocess.run([OBJCOPY,"-O","binary","--remove-section=.note.gnu.build-id",
                            str(work/"firmware/main.elf"),str(executable)],check=True)
        signature=(cpu,hashlib.sha256(executable.read_bytes()).hexdigest(),manifest["constraints_sha256"])
        assert signature==signatures.setdefault(target,signature),(record,"CPU, firmware or constraints mismatch")
        pair=(record["variant"],target)
        assert data["cycles"]==cycles.setdefault(pair,data["cycles"]),(record,"Passive monitor altered latency")
        assert data["layers"]=={"cnn1_reg":19,"cnn4_at":29,"har_at":3}[target]
        model=[r for r in shapes if r["network"]==target and
               r["lanes"]==("16" if record["variant"]=="C" else "32")]
        data["mac_useful"]=sum(int(r["mac_useful"]) for r in model)
        data["errors"]=0
        if record["profile"]:
            assert manifest.get("output_reference"),"Missing byte reference"
            log=(d/"simulation.log").read_text(errors="replace")
            tiles=[tuple(map(int,t.split(",")[:3])) for t in re.findall(r"GEOMETRY_TILE,([\d,]+)",log)]
            expected_tiles=set()
            lanes,channels=(16,4) if record["variant"]=="C" else (32,2)
            samples={"cnn1_reg":3,"cnn4_at":3,"har_at":6}[target]
            for sample in range(samples):
                for i,shape in enumerate(model):
                    length=(int(shape["len_in"])+int(shape["stride"])-1)//int(shape["stride"])
                    groups=(int(shape["cout"])+channels-1)//channels
                    expected_tiles.update((sample*len(model)+i,pos,group)
                        for pos in range(0,length,lanes) for group in range(groups))
            assert len(tiles)==len(set(tiles)) and set(tiles)==expected_tiles,"Missing or duplicate spatial/channel tile"
            outputs=list(map(int,re.findall(r"GOLDEN_OUTPUT_LAYER,(\d+)",log)))
            expected_outputs=[((int(r["len_in"])+int(r["stride"])-1)//int(r["stride"]))*int(r["cout"])
                              for r in model]*samples
            assert outputs==expected_outputs,"Incomplete or duplicate layer output"
            events=list(csv.DictReader((d/"peripheral.csv").open()))
            for name in ("write_overlap","output_blocked"):
                data[name]=sum(int(e[name]) for e in events)/samples
        measured.append(data)
        if not record["profile"]:
            source=HERE.parent/"afib_multichannel_autotile" if record["variant"]=="A" else HERE
            for name in ("conv1d_sliding_tile_v2.sv","xlr8ml_axi_conv1d_target_v2.vhd"):
                assert hashes[name]==hashlib.sha256((source/name).read_bytes()).hexdigest(),record
    changed=subprocess.check_output(["git","diff","--name-only","HEAD"],cwd=ROOT,text=True).splitlines()
    assert all(p.startswith("experiments/afib_array_geometry/") for p in changed),changed
    (folder/"integrity.json").write_text(json.dumps({"runs":len(records),"pairs":len(cycles),
        "checks":["matrix","CPU","CFU","wrappers","firmware","constraints","cycles","layers","RTL","historical_sources"]},indent=2))
    with (folder/"summary.csv").open("w",newline="") as stream:
        fields=list(dict.fromkeys(k for row in measured for k in row))
        writer=csv.DictWriter(stream,fieldnames=fields);writer.writeheader();writer.writerows(measured)
    print("CAMPAIGN_INTEGRITY_PASS",folder)


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("folder",type=Path)
    verify(parser.parse_args().folder)
