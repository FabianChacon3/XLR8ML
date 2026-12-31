"""Compare measured firmware phases and peripheral overlap in selected runs."""
import argparse
import csv
import json
import re
from pathlib import Path

HERE=Path(__file__).resolve().parent
parser=argparse.ArgumentParser()
parser.add_argument("campaign",type=Path)
parser.add_argument("firmware",type=Path)
args=parser.parse_args()
records=json.loads((args.campaign/"campaign.json").read_text())
firmware=json.loads((args.firmware/"runs.json").read_text())
expected={(v,t) for v in "ABC" for t in ("cnn1_reg","cnn4_at","har_at")}
assert len(firmware)==9 and {(r["variant"],r["target"]) for r in firmware}==expected
selected={(r["variant"],r["target"],r["profile"]):HERE/r["folder"] for r in records}
rows=[]
for record in firmware:
    v,t=record["variant"],record["target"]
    sample_count={"cnn1_reg":3,"cnn4_at":3,"har_at":6}[t]
    layer_count={"cnn1_reg":19,"cnn4_at":29,"har_at":3}[t]
    fw=HERE/record["folder"]
    clean=selected[v,t,False]
    passive=selected[v,t,True]
    f=list(csv.DictReader((fw/"firmware_profile.csv").open()))
    p=list(csv.DictReader((passive/"peripheral.csv").open()))
    assert len(f)==len(p)==sample_count*layer_count
    row=dict(variant=v,target=t)
    for key in ("copy","setup","launch","wait","polls"):
        row["firmware_"+key]=sum(int(x[key]) for x in f)/sample_count
    for key in ("orders","polls","reads","writes","bytes","busy","requant","write_overlap","output_blocked"):
        row["passive_"+key]=sum(int(x[key]) for x in p)/sample_count
    row["counter_read_cost"]=record["counter_read_cost"]
    row["clean_cycles"]=json.loads((clean/"validated.json").read_text())["cycles"]
    row["instrumented_cycles"]=json.loads((fw/"validated.json").read_text())["cycles"]
    row["instrumentation_delta"]=row["instrumented_cycles"]-row["clean_cycles"]
    row["writes_outside_busy"]=row["passive_writes"]-row["passive_write_overlap"]
    rows.append(row)
out=args.campaign/"phase_comparison.csv"
with out.open("w",newline="") as stream:
    writer=csv.DictWriter(stream,fieldnames=list(rows[0]))
    writer.writeheader();writer.writerows(rows)
cnn4={r["variant"]:r for r in rows if r["target"]=="cnn4_at"}
assert cnn4["A"]["passive_writes"]-cnn4["B"]["passive_writes"]==6176
assert cnn4["A"]["passive_write_overlap"]-cnn4["B"]["passive_write_overlap"]==6176
assert cnn4["A"]["writes_outside_busy"]==cnn4["B"]["writes_outside_busy"]==155
print(out)
