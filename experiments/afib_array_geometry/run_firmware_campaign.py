"""Run software timing instrumentation independently from passive profiles."""
import csv
import json
import re
import subprocess
import uuid
from pathlib import Path
from run_manual import HERE, ROOT

out=HERE/"results"/"firmware_campaigns"/uuid.uuid4().hex[:8]
out.mkdir(parents=True)
print(out,flush=True)
records=[]
for variant in "ABC":
    for target in ("cnn4_at","har_at","cnn1_reg"):
        label=f"{variant}-{target}"
        before=set((HERE/"results"/variant/target).glob("*/manifest.json"))
        cmd=["powershell.exe","-NoProfile","-ExecutionPolicy","Bypass","-File",str(HERE/"run.ps1"),
             "-Variant",variant,"-Target",target,"-Profile","-FirmwareProfile","-Runtime",
             {"cnn1_reg":"25ms","cnn4_at":"20ms","har_at":"12ms"}[target]]
        print("START",label,flush=True)
        with (out/(label+".txt")).open("w") as stream:
            result=subprocess.run(cmd,cwd=ROOT,stdin=subprocess.DEVNULL,stdout=stream,stderr=subprocess.STDOUT)
        selected=[p.parent for p in set((HERE/"results"/variant/target).glob("*/manifest.json"))-before
                  if (p.parent/"launch.json").exists() and
                  json.loads((p.parent/"launch.json").read_text(encoding="utf-8-sig")).get("firmware_profile")]
        assert len(selected)==1,selected
        folder=selected[0]
        assert result.returncode==0 and (folder/"validated.json").exists(),folder
        log=(folder/"simulation.log").read_text(errors="replace")
        samples={"cnn1_reg":3,"cnn4_at":3,"har_at":6}[target]
        layers={"cnn1_reg":19,"cnn4_at":29,"har_at":3}[target]
        rows=re.findall(r"^FPROFILE,([\d,]+)",log,re.M)
        assert len(rows)==samples*layers,folder
        overhead=re.findall(r"^FPROFILE_OVERHEAD,(\d+)",log,re.M)
        assert len(overhead)==1,folder
        with (folder/"firmware_profile.csv").open("w",newline="") as stream:
            writer=csv.writer(stream)
            writer.writerow("layer_sequence,copy,setup,launch,wait,polls".split(","))
            for row in rows:
                assert len(row.split(","))==6
                writer.writerow(row.split(","))
        records.append(dict(variant=variant,target=target,folder=str(folder.relative_to(HERE)),counter_read_cost=int(overhead[0])))
        (out/"runs.json").write_text(json.dumps(records,indent=2))
        print("PASS",label,flush=True)
print("FIRMWARE_CAMPAIGN_PASS",out,flush=True)
