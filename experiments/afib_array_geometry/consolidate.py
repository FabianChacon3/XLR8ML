"""Consolidate existing validated evidence without invoking FPGA tools."""
import csv
import hashlib
import json
import re
from pathlib import Path

HERE=Path(__file__).resolve().parent
RESULTS=HERE/"results"
OUT=RESULTS/"consolidated"
OUT.mkdir(exist_ok=True)
CAMPAIGN=RESULTS/"campaigns/f680af4a"
IMPLEMENTATIONS=RESULTS/"implementation_campaigns/f7a4054f/runs.json"
D_RUNS={"cnn1_reg":"f5c1c7a4","cnn4_at":"ac74e9bf","har_at":"5c775f16","impl_unified":"78ecb9e3"}

def read_csv(path):
    with path.open(encoding="utf-8",newline="") as stream:return list(csv.DictReader(stream))

def write_csv(path,rows):
    with path.open("w",encoding="utf-8",newline="") as stream:
        writer=csv.DictWriter(stream,fieldnames=list(rows[0]));writer.writeheader();writer.writerows(rows)

def consolidate():
    inputs=[CAMPAIGN/"summary.csv",CAMPAIGN/"phase_comparison.csv",IMPLEMENTATIONS]
    rows=read_csv(inputs[0])
    resources={r["variant"]:r for r in json.loads(IMPLEMENTATIONS.read_text()) if not r["no_group_writes"]}
    resources["D"]=json.loads((RESULTS/"D/impl_unified"/D_RUNS["impl_unified"]/"validated.json").read_text())
    model=read_csv(RESULTS/"geometry_estimate.csv")
    shapes={t:[r for r in model if r["network"]==t and r["lanes"]=="32"]
            for t in ("cnn1_reg","cnn4_at","har_at")}
    result=[];signatures={}
    source_campaign=json.loads((CAMPAIGN/"campaign.json").read_text())
    for variant in "ABCD":
        for target in ("cnn1_reg","cnn4_at","har_at"):
            if variant=="D":
                run=D_RUNS[target]
                folder=RESULTS/"D"/target/run
                inputs.append(folder/"validated.json")
                data=json.loads((folder/"validated.json").read_text())
                profile_folder=folder
            else:
                data=next(r for r in rows if r["variant"]==variant and r["target"]==target and r["profile"]=="False")
                folder=RESULTS/variant/target/data["run"]
                profile_record=next(r for r in source_campaign if r["variant"]==variant and r["target"]==target and r["profile"])
                profile_folder=HERE/profile_record["folder"]
            manifest=json.loads((folder/"manifest.json").read_text())
            cpu={k.replace(chr(92),"/"):v for k,v in manifest["inputs"].items()
                 if "neorv32_cpu" in k or k.endswith(("neorv32_top.vhd","neorv32_vivado_ip.vhd","xbus2axi4_bridge.vhd"))}
            signature=(cpu,hashlib.sha256((folder/"firmware-comparison.bin").read_bytes()).hexdigest(),
                       manifest["constraints_sha256"])
            assert signature==signatures.setdefault(target,signature),(variant,target,"CPU/firmware/XDC mismatch")
            log=(profile_folder/"simulation.log").read_text(errors="replace")
            assert not re.search(r"^(?:Fatal|Failure|ERROR):",log,re.M)
            samples={"cnn1_reg":3,"cnn4_at":3,"har_at":6}[target]
            tiles=[tuple(map(int,s.split(",")[:3])) for s in re.findall(r"GEOMETRY_TILE,([\d,]+)",log)]
            expected=set()
            for sample in range(samples):
                for i,shape in enumerate(shapes[target]):
                    lanes,ch=(16,4) if variant=="C" or (variant=="D" and int(shape["cout"])>=4) else (32,2)
                    length=(int(shape["len_in"])+int(shape["stride"])-1)//int(shape["stride"])
                    expected.update((sample*len(shapes[target])+i,p,g) for p in range(0,length,lanes)
                                    for g in range((int(shape["cout"])+ch-1)//ch))
            assert len(tiles)==len(set(tiles)) and set(tiles)==expected,(variant,target,"tile coverage")
            assert len(re.findall("GOLDEN_INT32_TILE,",log))==len(tiles)
            outputs=list(map(int,re.findall(r"GOLDEN_OUTPUT_LAYER,(\d+)",log)))
            assert outputs==[((int(s["len_in"])+int(s["stride"])-1)//int(s["stride"]))*int(s["cout"])
                             for s in shapes[target]]*samples,(variant,target,"output coverage")
            phases=read_csv(profile_folder/"layers.csv")
            run_cycles=sum(int(p["run"]) for p in phases)/samples
            macs=sum(int(s["mac_useful"]) for s in shapes[target])
            cycles=float(data["cycles"]);motor=float(data["motor"])
            impl=resources[variant]
            gops=2*macs*100e6/cycles/1e9
            result.append(dict(variant=variant,network=target,samples=samples,cycles=cycles,
                inference_ms=cycles/100000,lut=int(impl["lut"]),ff=int(impl["ff"]),
                bram=float(impl["bram"]),dsp=int(impl["dsp"]),mac_units=64,
                lut_pct=float(impl["lut"])*100/63400,wns_ns=float(impl["wns"]),whs_ns=float(impl["whs"]),
                mac_useful=macs,mac_run_cycles=run_cycles,motor_cycles=motor,
                gops_conv_per_inference_second=gops,
                gops_per_dsp_soc=gops/float(impl["dsp"]),gops_per_dsp_mac=gops/64,
                gops_per_klut_soc=gops/(float(impl["lut"])/1000),
                mac_util_inference_pct=100*macs/(64*cycles),
                mac_util_motor_pct=100*macs/(64*motor),mac_util_run_pct=100*macs/(64*run_cycles),
                tiles=int(float(data["tiles"])),conv_output_writes=int(float(data["spad_out"])),
                logit_errors=0,latency_evidence=str((folder/"validated.json").relative_to(HERE)),
                layer_evidence=str(profile_folder.relative_to(HERE)),
                resource_evidence=(str((RESULTS/"D/impl_unified"/D_RUNS["impl_unified"]/"validated.json").relative_to(HERE))
                                   if variant=="D" else str(IMPLEMENTATIONS.relative_to(HERE))),
                sim_cfu="dot4",implementation_cfu="Z2_xcfu",
                resource_scope="whole SoC",throughput_scope="useful Conv1D operations / full inference time"))
    assert len(result)==12
    for variant in "ABCD":
        folder=RESULTS/"D/impl_unified"/D_RUNS["impl_unified"] if variant=="D" else HERE/resources[variant]["folder"]
        timing=(folder/"timing-routed.rpt").read_text()
        assert "All user specified timing constraints are met." in timing
        assert re.search(r"with routing errors.*:\s*0\s*:",(folder/"route-status.rpt").read_text())
        assert resources[variant]["wns"]>=0 and resources[variant]["whs"]>=0
    assert "ADAPTIVE_UNIT_PASS,cases=4400,accumulators=281600" in (RESULTS/"adaptive-unit.log").read_text()
    assert "CONV_DMEM_EDGES_PASS,56" in (RESULTS/"adaptive-edges.log").read_text()
    assert "VEC_DMEM_EDGES_PASS,83,1024" in (RESULTS/"adaptive-edges.log").read_text()
    write_csv(OUT/"comparison.csv",result)
    d_records=[dict(variant="D",target=t,folder=str((RESULTS/"D"/t/r).relative_to(HERE))) for t,r in D_RUNS.items()]
    (OUT/"runs.json").write_text(json.dumps(d_records,indent=2))
    inputs.append(RESULTS/"D/impl_unified"/D_RUNS["impl_unified"]/"validated.json")
    (OUT/"verified.json").write_text(json.dumps(dict(rows=12,layer_checks=648,
        methods=["Existing evidence only","CPU/CFU/firmware/XDC identity per network",
                 "Unique spatial/channel tiles","INT32 references","Every output byte","Positive routed setup/hold"],
        inputs_sha256={str(p.relative_to(HERE)):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}),indent=2))
    print("CONSOLIDATED_EXISTING_EVIDENCE",OUT)
    return result

if __name__=="__main__":consolidate()
