"""Independently verify routed reports and finish the implementation comparison."""
import hashlib
import json
import re
import subprocess
import uuid
from pathlib import Path
from run_manual import HERE, ROOT


def reports(folder):
    timing=(folder/"timing-routed.rpt").read_text()
    assert "All user specified timing constraints are met." in timing
    values=timing.split("WNS(ns)")[1].splitlines()[2].split()
    wns,whs=float(values[0]),float(values[4])
    assert wns>=0 and whs>=0
    route=(folder/"route-status.rpt").read_text()
    assert re.search(r"with routing errors.*:\s*0\s*:",route)
    util=(folder/"utilization-routed.rpt").read_text()
    result=dict(wns=wns,whs=whs)
    for label,key in [("Slice LUTs","lut"),("Slice Registers","ff"),("Block RAM Tile","bram"),("DSPs","dsp")]:
        result[key]=float(re.search(r"\|\s*"+label+r"\s*\|\s*([\d.]+)",util)[1])
    assert result["dsp"]==88
    result["evidence_sha256"]={name:hashlib.sha256((folder/name).read_bytes()).hexdigest()
        for name in ("timing-routed.rpt","route-status.rpt","utilization-routed.rpt","manifest.json")}
    return result


out=HERE/"results"/"implementation_campaigns"/uuid.uuid4().hex[:8]
out.mkdir(parents=True)
print(out,flush=True)
records=[]
# This run completed all routed reports and aborted exporting an optional checkpoint.
folder=HERE/"results/C/impl_unified/229af6b3"
record=dict(variant="C",target="impl_unified",no_group_writes=False,
    folder=str(folder.relative_to(HERE)),validation="independent_routed_reports",
    limitation="Vivado exited -1 during optional checkpoint export after all routed reports")
record.update(reports(folder))
records.append(record)
(out/"runs.json").write_text(json.dumps(records,indent=2))
for variant,no_group in (("B",False),("A",False),("B",True)):
    label=f"{variant}-{'ungrouped' if no_group else 'default'}"
    before=set((HERE/"results"/variant/"impl_unified").glob("*/manifest.json"))
    cmd=["powershell.exe","-NoProfile","-ExecutionPolicy","Bypass","-File",str(HERE/"run.ps1"),
         "-Variant",variant,"-Target","impl_unified"]
    if no_group:cmd.append("-NoGroupWrites")
    print("START",label,flush=True)
    with (out/(label+".txt")).open("w") as stream:
        result=subprocess.run(cmd,cwd=ROOT,stdin=subprocess.DEVNULL,stdout=stream,stderr=subprocess.STDOUT)
    created=set((HERE/"results"/variant/"impl_unified").glob("*/manifest.json"))-before
    assert len(created)==1,created
    folder=created.pop().parent
    assert result.returncode==0 and (folder/"validated.json").exists(),folder
    record=dict(variant=variant,target="impl_unified",no_group_writes=no_group,
                folder=str(folder.relative_to(HERE)),validation="clean_exit_and_routed_reports")
    record.update(reports(folder))
    records.append(record)
    (out/"runs.json").write_text(json.dumps(records,indent=2))
    print("PASS",label,flush=True)
print("ROUTED_COMPARISON_PASS",out,flush=True)
