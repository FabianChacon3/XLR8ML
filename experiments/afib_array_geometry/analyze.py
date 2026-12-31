"""Validate completed runs and consolidate measured cycles and memory traffic."""
import csv
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
def parse(folder):
    manifest = json.loads((folder / "manifest.json").read_text())
    row = {"profile": manifest.get("profile", False), "variant": manifest["variant"], "target": folder.parent.name, "run": folder.name}
    if (folder / "simulation.log").exists():
        text = (folder / "simulation.log").read_text(errors="replace")
        summary = re.search(r"(?:CNN4_AT_SUMMARY|HAR_AT_SUMMARY|REAL_E2E_SUMMARY),([^\n]+)", text)
        assert len(re.findall(r"(?:CNN4_AT_SUMMARY|HAR_AT_SUMMARY|REAL_E2E_SUMMARY),",text))==1
        if not summary or re.search(r"Fatal:|Failure:|ERROR:|severity failure|CNN4_ERR|HAR_AT_ERR", text, re.I):
            raise ValueError(f"Incomplete or failing simulation: {folder}")
        fields = dict(re.findall(r"(\w+)=(\d+)", summary[1]))
        assert int(fields["logit_errors"]) == 0, fields
        if "zscore_errors" in fields: assert int(fields["zscore_errors"]) == 0
        assert fields["samples"] == fields["pred_correct"], fields
        expected = {"cnn4_at": 3, "har_at": 6, "cnn1_reg": 3}[folder.parent.name]
        assert int(fields["samples"]) == expected
        prefix = {"cnn4_at": "CNN4_SAMPLE", "har_at": "HAR_AT_SAMPLE", "cnn1_reg": "REAL_SAMPLE"}[folder.parent.name]
        samples = [line.split(",") for line in text.splitlines() if line.startswith(prefix + ",")]
        assert len(samples) == expected
        assert all(len(s)=={"cnn1_reg":16,"cnn4_at":16,"har_at":13}[folder.parent.name] for s in samples)
        assert len({s[1] for s in samples}) == expected
        total_idx = {"cnn4_at": 6, "har_at": 9, "cnn1_reg": 4}[folder.parent.name]
        row["cycles"] = sum(int(s[total_idx]) for s in samples) / expected
        diag = re.search(r"AFIB_RTL_DIAG,([\d,]+)", text)
        names = ["layers", "tiles", "autotile", "motor", "requant", "spad_in", "spad_out", "weights", "vector", "axi_write_service", "axi_read_service"]
        assert diag
        assert len(re.findall(r"AFIB_RTL_DIAG,",text))==1
        assert len(diag[1].split(",")) == len(names), "Truncated RTL counters"
        row.update({name: int(value) / expected for name, value in zip(names, diag[1].split(","))})
        memory = re.search(r"GEOMETRY_MEMORY,([\d,]+)", text)
        assert memory, "Missing memory counters"
        assert len(re.findall(r"GEOMETRY_MEMORY,",text))==1
        assert len(memory[1].split(",")) == 3, "Truncated memory counters"
        row.update({name: int(value) / expected for name, value in zip(["memory_reads", "memory_writes", "memory_bytes"], memory[1].split(","))})
        traces = re.findall(r"GEOMETRY_TILE,([\d,]+)", text)
        if manifest.get("profile") and manifest.get("schema", 1) >= 2:
            assert len(traces) == int(row["tiles"] * expected), "Incomplete tile trace"
            assert len(re.findall(r"GOLDEN_INT32_TILE,", text)) == len(traces), "Missing INT32 checks"
            assert "GOLDEN_INT8_CHECKS," in text, "Missing INT8 checks"
            if manifest.get("output_reference"):
                outputs=re.findall(r"GOLDEN_OUTPUT_LAYER,(\d+)",text)
                assert len(outputs)==int(row["layers"]*expected), "Missing layer output checks"
            events = re.findall(r"LAYER_PROFILE,([\d,]+)", text)
            if events:
                assert len(events) == int(row["layers"] * expected)
                with (folder / "peripheral.csv").open("w", newline="") as stream:
                    writer=csv.writer(stream)
                    writer.writerow("layer_sequence,cfg_cycle,start_cycle,end_cycle,orders,polls,reads,writes,bytes,busy,requant,write_overlap,output_blocked".split(","))
                    for event in events:
                        values=event.split(",")
                        assert len(values)==13
                        writer.writerow(values)
        if traces:
            layers = {}
            for trace in traces:
                layer, position, group, preload, run, other = map(int, trace.split(","))
                counts = layers.setdefault(layer, [0, 0, 0, 0])
                for i, value in enumerate([1, preload, run, other]):
                    counts[i] += value
            assert len(layers) == int(row["layers"] * expected), "Incomplete layer trace"
            with (folder / "layers.csv").open("w", newline="") as stream:
                writer = csv.writer(stream)
                writer.writerow(["layer_sequence", "tiles", "preload", "run", "other"])
                writer.writerows([layer, *counts] for layer, counts in sorted(layers.items()))
    else:
        text = (folder / "implementation.log").read_text(errors="replace")
        timing = re.search(r"SIGNOFF_SETUP_WNS_NS=([\d.-]+) SIGNOFF_HOLD_WHS_NS=([\d.-]+)", text)
        assert timing, "Missing timing signoff"
        row.update(wns=float(timing[1]), whs=float(timing[2]))
        assert row["wns"] >= 0 and row["whs"] >= 0
        utilization = (folder / "utilization-routed.rpt").read_text()
        for label, name in [("Slice LUTs", "lut"), ("Slice Registers", "ff"), ("Block RAM Tile", "bram"), ("DSPs", "dsp")]:
            match = re.search(r"\|\s*" + label + r"\s*\|\s*([\d.]+)", utilization)
            if match: row[name] = float(match[1])
    (folder / "validated.json").write_text(json.dumps(row, indent=2))
    return row

if __name__ == "__main__":
    if len(sys.argv) > 1:
        print(json.dumps(parse(Path(sys.argv[1])), indent=2))
    else:
        raise SystemExit("Use a selected campaign to consolidate. Historical summary.csv is preserved.")
