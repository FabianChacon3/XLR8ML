"""Estimate layer selection using elapsed controller intervals and an explicit area model."""
import argparse
import csv
import json
from pathlib import Path
from run_manual import HERE

parser=argparse.ArgumentParser()
parser.add_argument("campaign",type=Path)
parser.add_argument("implementation",type=Path)
args=parser.parse_args()
records=json.loads((args.campaign/"campaign.json").read_text())
selected={(r["variant"],r["target"],r["profile"]):HERE/r["folder"] for r in records}
walls={}
for variant in ("A","C"):
    data=list(csv.DictReader((selected[variant,"cnn4_at",True]/"peripheral.csv").open()))
    values=[int(r["end_cycle"])-int(r["start_cycle"]) for r in data]
    assert len(values)==87 and values[:29]==values[29:58]==values[58:]
    walls[variant]=values[:29]
base=json.loads((selected["A","cnn4_at",False]/"validated.json").read_text())["cycles"]
c_cycles=json.loads((selected["C","cnn4_at",False]/"validated.json").read_text())["cycles"]
minimum=sum(min(a,c) for a,c in zip(walls["A"],walls["C"]))
projection=base-sum(walls["A"])+minimum
resources=json.loads((args.implementation/"runs.json").read_text())
c_lut=next(r["lut"] for r in resources if r["variant"]=="C")
envelope=next(r["lut"] for r in resources if r["variant"]=="B" and r["no_group_writes"])
report=dict(controller_A=sum(walls["A"]),controller_C=sum(walls["C"]),
    controller_selected=minimum,inference_scenario=projection,
    scenario_gain_vs_C_percent=(c_cycles-projection)*100/c_cycles,
    fixed_C_lut=c_lut,representative_32x2_lut=envelope,
    area_delay_break_even_lut=c_lut*c_cycles/projection,
    area_delay_ratio_using_32x2_envelope=envelope*projection/(c_lut*c_cycles),
    assumptions=["Free geometry change","Same elapsed intervals as fixed geometries",
                 "Outside-controller time remains equal to A",
                 "32x2 corrected implementation is a representative area envelope, not a proven lower bound",
                 "LUT multiplied by inference cycles is a provisional selection criterion"])
(args.campaign/"selector_estimate.json").write_text(json.dumps(report,indent=2))
with (args.campaign/"selector_layers.csv").open("w",newline="") as stream:
    writer=csv.writer(stream);writer.writerow(["layer","A_controller","C_controller","selected","geometry"])
    for i,(a,c) in enumerate(zip(walls["A"],walls["C"])):
        writer.writerow([i+1,a,c,min(a,c),"32x2" if a<c else "16x4"])
print(json.dumps(report,indent=2))
