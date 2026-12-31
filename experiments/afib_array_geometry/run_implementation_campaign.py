"""Route current sources and compare grouping with the same experimental RTL."""
import json
import subprocess
import uuid
from run_manual import HERE, ROOT

out=HERE/"results"/"implementation_campaigns"/uuid.uuid4().hex[:8]
out.mkdir(parents=True)
print(out,flush=True)
records=[]
for variant,target,no_group in [
    ("B","har_at",True),("C","impl_unified",False),("B","impl_unified",False),
    ("A","impl_unified",False),("B","impl_unified",True)]:
    label=f"{variant}-{target}-{'ungrouped' if no_group else 'default'}"
    before=set((HERE/"results"/variant/target).glob("*/manifest.json"))
    cmd=["powershell.exe","-NoProfile","-ExecutionPolicy","Bypass","-File",str(HERE/"run.ps1"),
         "-Variant",variant,"-Target",target,"-Runtime","7ms"]
    if no_group:cmd.append("-NoGroupWrites")
    print("START",label,flush=True)
    with (out/(label+".txt")).open("w") as stream:
        result=subprocess.run(cmd,cwd=ROOT,stdin=subprocess.DEVNULL,stdout=stream,stderr=subprocess.STDOUT)
    candidates=[]
    for p in set((HERE/"results"/variant/target).glob("*/manifest.json"))-before:
        launch=json.loads((p.parent/"launch.json").read_text(encoding="utf-8-sig"))
        if launch.get("no_group_writes",False)==no_group and not launch.get("profile"):
            candidates.append(p.parent)
    assert len(candidates)==1,candidates
    folder=candidates[0]
    record=dict(variant=variant,target=target,no_group_writes=no_group,folder=str(folder.relative_to(HERE)),
                exit_code=result.returncode,validated=(folder/"validated.json").exists())
    records.append(record)
    (out/"runs.json").write_text(json.dumps(records,indent=2))
    assert record["exit_code"]==0 and record["validated"],record
    print("PASS",label,flush=True)
print("IMPLEMENTATION_CAMPAIGN_PASS",out,flush=True)
