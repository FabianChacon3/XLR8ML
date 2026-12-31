"""Execute and consolidate an explicitly selected simulation campaign."""
import concurrent.futures
import csv
import json
import subprocess
import uuid
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]


def execute(job, output):
    variant,target,profile=job
    label=f"{variant}-{target}-{'profile' if profile else 'clean'}"
    before=set((HERE/"results"/variant/target).glob("*/manifest.json"))
    cmd=["powershell.exe","-NoProfile","-ExecutionPolicy","Bypass","-File",
         str(HERE/"run.ps1"),"-Variant",variant,"-Target",target,"-Runtime",
         {"cnn1_reg":"17ms","cnn4_at":"13ms","har_at":"7ms"}[target]]
    if profile: cmd.append("-Profile")
    print("START",label,flush=True)
    with (output/(label+".txt")).open("w") as stream:
        result=subprocess.run(cmd,cwd=ROOT,stdin=subprocess.DEVNULL,stdout=stream,stderr=subprocess.STDOUT)
    created={p for p in set((HERE/"results"/variant/target).glob("*/manifest.json"))-before
             if json.loads(p.read_text()).get("profile",False)==profile and
             not json.loads((p.parent/"launch.json").read_text(encoding="utf-8-sig")).get("firmware_profile",False)}
    assert len(created)==1,(label,created)
    folder=created.pop().parent
    record={"variant":variant,"target":target,"profile":profile,"folder":str(folder.relative_to(HERE)),
            "exit_code":result.returncode,"validated":(folder/"validated.json").exists()}
    (output/(label+".json")).write_text(json.dumps(record,indent=2))
    assert result.returncode==0 and record["validated"],record
    print("PASS",label,str(folder),flush=True)
    return record


if __name__=="__main__":
    out=HERE/"results"/"campaigns"/uuid.uuid4().hex[:8]
    out.mkdir(parents=True)
    print(out,flush=True)
    jobs=[(v,t,p) for v in "ABC" for t in ("cnn1_reg","cnn4_at","har_at") for p in (False,True)]
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
        futures=[pool.submit(execute,job,out) for job in jobs]
        records=[future.result() for future in futures]
    expected={(v,t,p) for v in "ABC" for t in ("cnn1_reg","cnn4_at","har_at") for p in (False,True)}
    assert {(r["variant"],r["target"],r["profile"]) for r in records}==expected
    rows=[json.loads((HERE/r["folder"]/"validated.json").read_text()) for r in records]
    fields=list(dict.fromkeys(k for row in rows for k in row))
    with (out/"summary.csv").open("w",newline="") as stream:
        writer=csv.DictWriter(stream,fieldnames=fields)
        writer.writeheader();writer.writerows(rows)
    (out/"campaign.json").write_text(json.dumps(records,indent=2))
    print("CAMPAIGN_PASS",out,flush=True)
