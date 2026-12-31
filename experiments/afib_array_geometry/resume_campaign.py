"""Reuse successful current-source runs and recover missing campaign coverage."""
import csv
import hashlib
import json
import sys
import uuid
from pathlib import Path
from run_campaign import HERE, execute
from verify_campaign import verify

previous=Path(sys.argv[1])
out=HERE/"results"/"campaigns"/uuid.uuid4().hex[:8]
out.mkdir(parents=True)
print(out,flush=True)
records=[]
for variant in "ABC":
    source=HERE.parent/"afib_multichannel_autotile" if variant=="A" else HERE
    expected={name:hashlib.sha256((source/name).read_bytes()).hexdigest() for name in
              ("conv1d_sliding_tile_v2.sv","xlr8ml_axi_conv1d_target_v2.vhd")}
    for target in ("cnn1_reg","cnn4_at","har_at"):
        for profile in (False,True):
            label=f"{variant}-{target}-{'profile' if profile else 'clean'}"
            candidate=previous/(label+".json")
            record=json.loads(candidate.read_text()) if candidate.exists() else None
            if not record or not record.get("validated"):
                for validated in sorted((HERE/"results"/variant/target).glob("*/validated.json"),
                                        key=lambda p:p.stat().st_mtime,reverse=True):
                    folder=validated.parent
                    m=json.loads((folder/"manifest.json").read_text())
                    launch=folder/"launch.json"
                    if m.get("profile",False)!=profile or not launch.exists():
                        continue
                    flags=json.loads(launch.read_text(encoding="utf-8-sig"))
                    if flags.get("firmware_profile") or flags.get("no_group_writes"):
                        continue
                    if profile and (not m.get("output_reference") or m.get("unmonitored_sources")!=expected):
                        continue
                    record=dict(variant=variant,target=target,profile=profile,
                                folder=str(folder.relative_to(HERE)),exit_code=0,validated=True)
                    break
            reuse=False
            if record and record.get("validated"):
                folder=HERE/record["folder"]
                manifest=json.loads((folder/"manifest.json").read_text())
                hashes={k.replace(chr(92),"/"):v for k,v in manifest["inputs"].items()}
                if profile:
                    reuse=manifest.get("output_reference",False) and manifest.get("unmonitored_sources")==expected
                else:
                    reuse=all(hashes[name]==digest for name,digest in expected.items())
            if not reuse:
                record=execute((variant,target,profile),out)
            else:
                (out/(label+".json")).write_text(json.dumps(record,indent=2))
                print("REUSED",label,flush=True)
            records.append(record)
            (out/"campaign.json").write_text(json.dumps(records,indent=2))
rows=[json.loads((HERE/r["folder"]/"validated.json").read_text()) for r in records]
fields=list(dict.fromkeys(k for row in rows for k in row))
with (out/"summary.csv").open("w",newline="") as stream:
    writer=csv.DictWriter(stream,fieldnames=fields);writer.writeheader();writer.writerows(rows)
verify(out)
print("RECOVERED_CAMPAIGN_PASS",out,flush=True)
