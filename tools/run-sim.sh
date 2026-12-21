#!/usr/bin/env bash
set -euo pipefail

project=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
seed=${1:-20261127}
length=${2:-64}
if [[ ! "$seed" =~ ^-?[0-9]+$ ]]; then
    printf 'Uso: %s [semilla-entera] [64|2048]\n' "$0" >&2
    exit 2
fi

case "$length" in
    64) rom_kib=32; ram_kib=16; stop_time=15ms ;;
    2048) rom_kib=256; ram_kib=256; stop_time=300ms ;;
    *) printf 'La longitud debe ser 64 o 2048.\n' >&2; exit 2 ;;
esac

mkdir -p "$project/experiments/baseline_replicas/results"
result=$(mktemp -d "$project/experiments/baseline_replicas/results/conv1d-l${length}-${seed}-XXXXXX")
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT

printf 'Resultados: %s\n' "$result"
core_archive="$project/vendor/neorv32-6232d44c.tar.gz"
tar -xzf "$core_archive" -C "$work"
cp -R "$project/experiments/baseline_replicas/firmware" "$work/firmware"
python3 "$project/tools/generate_vectors.py" --seed "$seed" --length "$length" --output-dir "$work/firmware"
cp "$work/firmware/expected.csv" "$result/"
(
    cd "$work/firmware"
    sha256sum vectors.h expected.csv
) > "$result/vectors.sha256"

{
    printf 'seed=%s\n' "$seed"
    printf 'length=%s\n' "$length"
    printf 'imem_kib=%s\n' "$rom_kib"
    printf 'dmem_kib=%s\n' "$ram_kib"
    printf 'clock_hz=100000000\n'
    printf 'docker_image=%s\n' "${XLR8ML_DOCKER_IMAGE:-unspecified}"
    printf 'neorv32_commit=%s\n' "$(cat "$project/vendor/neorv32.commit")"
    sha256sum "$core_archive"
    python3 --version
    riscv64-unknown-elf-gcc --version
    ghdl --version
    cat "$work/firmware/Makefile"
} > "$result/environment.txt"

# Signal completion from the firmware on GPIO 31 of the simulated SoC.
python3 - "$work/neorv32/sim/neorv32_tb.vhd" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
text = path.read_text(encoding="utf-8")
marker = "  gpio_in <= std_ulogic_vector(gpio); -- sense"
if text.count(marker) != 1:
    raise SystemExit("No se encontró el punto de terminación en el testbench fijado.")
stop = """
  stop_conv1d: process
  begin
    wait until gpio_out(31) = '1';
    wait for 1 us;
    std.env.finish;
  end process;
"""
path.write_text(text.replace(marker, marker + "\n" + stop), encoding="utf-8")
PY

# Use a private process variable for the inferred RAM during simulation.
# Keep the clock, read-before-write behavior and registered outputs of the original.
python3 - "$work/neorv32/rtl/core/neorv32_prim.vhd" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
source = path.read_text(encoding="utf-8")
start = source.index("  memory_large:", source.index("architecture neorv32_prim_spram_rtl"))
end = source.index("  -- single entry only", start)
block = source[start:end]
old = """          if (rw_i = '1') then
            spram(to_integer(unsigned(addr_i))) <= data_i;
          end if;
          rdata <= spram(to_integer(unsigned(addr_i)));"""
new = """          rdata <= spram(to_integer(unsigned(addr_i)));
          if (rw_i = '1') then
            spram(to_integer(unsigned(addr_i))) := data_i;
          end if;"""
if block.count(old) != 1:
    raise SystemExit("No se encontró la RAM síncrona en la revisión fijada.")
block = block.replace("    signal spram : ram_t;\n", "")
block = block.replace("    memory_core: process(clk_i)\n", "    memory_core: process(clk_i)\n      variable spram : ram_t;\n")
block = block.replace(old, new)
path.write_text(source[:start] + block + source[end:], encoding="utf-8")
PY

make -C "$work/firmware" NEORV32_HOME="$work/neorv32" SIM_UART=1 \
    ROM_KIB="$rom_kib" RAM_KIB="$ram_kib" \
    GHDL_RUN_FLAGS="-gDUAL_CORE_EN=false -gTRACE_SIMLOG_EN=false -gIMEM_SIZE=$((rom_kib * 1024)) -gDMEM_SIZE=$((ram_kib * 1024)) --stop-time=$stop_time" \
    install sim 2>&1 | tee "$result/ghdl.log"

python3 - "$result" "$seed" "$length" <<'PY'
from pathlib import Path
import csv
import re
import sys

result, seed, length = Path(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
log = (result / "ghdl.log").read_text(encoding="utf-8", errors="replace")
if len(re.findall(r"^END_CONV1D\s*$", log, re.M)) != 1:
    raise SystemExit("La simulación no entregó el marcador final de la Conv1D.")
metrics = {}
for field in ("CYCLES", "OVERHEAD", "CHECKED", "MISMATCHES"):
    values = re.findall(rf"^{field},([0-9]+)\s*$", log, re.M)
    if len(values) != 1:
        raise SystemExit(f"Métrica ausente o repetida: {field}")
    metrics[field.lower()] = int(values[0])
with (result / "expected.csv").open(newline="", encoding="utf-8") as source:
    output_count = sum(1 for _ in csv.DictReader(source))
if metrics["checked"] != output_count or metrics["mismatches"] != 0:
    raise SystemExit(f"Falló la comparación con {output_count} salidas: {metrics}")
if metrics["cycles"] <= metrics["overhead"]:
    raise SystemExit(f"El contador no registró el trabajo de la convolución: {metrics}")

with (result / "metrics.csv").open("w", newline="", encoding="utf-8") as target:
    writer = csv.DictWriter(target, fieldnames=("seed", "length", "clock_hz", *metrics))
    writer.writeheader()
    writer.writerow({"seed": seed, "length": length, "clock_hz": 100_000_000, **metrics})
print(f"Verificadas {output_count} salidas. Resultados en {result / 'metrics.csv'}")
PY
