"""Check source isolation, CPU identity and analytical transaction counts."""
import hashlib
import json
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
OBJCOPY = Path("C:/Xilinx/Vitis/2024.2/gnu/riscv/nt/riscv64-unknown-elf/bin/riscv64-unknown-elf-objcopy.exe")
runs = []
def executable_hash(folder):
    saved = folder / "firmware-comparison.bin"
    if saved.exists():
        return hashlib.sha256(saved.read_bytes()).hexdigest()
    work = Path((folder / "workdir.txt").read_text())
    output = work / "firmware/comparison.bin"
    subprocess.run([str(OBJCOPY), "-O", "binary", "--remove-section=.note.gnu.build-id",
                    str(work / "firmware/main.elf"), str(output)], check=True)
    saved.write_bytes(output.read_bytes())
    return hashlib.sha256(saved.read_bytes()).hexdigest()

for validated in (HERE / "results").glob("*/*/*/validated.json"):
    data = json.loads(validated.read_text())
    manifest = json.loads((validated.parent / "manifest.json").read_text())
    manifest["inputs"] = {name.replace(chr(92), "/"): value for name, value in manifest["inputs"].items()}
    manifest["executable_sha256"] = executable_hash(validated.parent)
    runs.append((data, manifest))
assert runs
for target in ("har_at", "cnn4_at", "cnn1_reg", "impl_unified"):
    selected = [(d, m) for d, m in runs if d["target"] == target]
    if not selected:
        continue
    baseline = next(m for d, m in selected if d["variant"] == "A")
    cpu = {name: digest for name, digest in baseline["inputs"].items()
           if "neorv32_cpu" in name or name.endswith("xbus2axi4_bridge.vhd")
           or name.endswith("neorv32_top.vhd") or name.endswith("neorv32_vivado_ip.vhd")}
    for data, manifest in selected:
        for name, digest in cpu.items():
            assert manifest["inputs"][name] == digest, (data, name)
        # Compare the instruction memory image, excluding ELF debug paths.
        assert manifest["executable_sha256"] == baseline["executable_sha256"], data
        if target in ("har_at", "cnn4_at"):
            expected = {"har_at": (1792, 896), "cnn4_at": (17483, 11307)}[target]
            assert data["spad_out"] == expected[data["variant"] != "A"], data
    print(target, "CPU, wrappers, bridge and firmware identical;", len(selected), "validated runs")
for data, manifest in runs:
    if data["variant"] == "A" and not data.get("profile"):
        for name in ("conv1d_sliding_tile_v2.sv", "xlr8ml_axi_conv1d_target_v2.vhd"):
            ref = ROOT / "experiments/afib_multichannel_autotile" / name
            assert manifest["inputs"][name] == hashlib.sha256(ref.read_bytes()).hexdigest()
changes = subprocess.check_output(["git", "diff", "--name-only", "HEAD"], cwd=ROOT, text=True)
historical_changes = [name for name in changes.splitlines()
                      if not name.startswith("experiments/afib_array_geometry/")]
assert not historical_changes, historical_changes
print("Original tracked project sources match HEAD.")
report = [{"variant": d["variant"], "target": d["target"], "run": d["run"],
           "executable_sha256": m["executable_sha256"]} for d, m in runs]
(HERE / "results/integrity.json").write_text(json.dumps(report, indent=2))
