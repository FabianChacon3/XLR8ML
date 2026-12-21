#!/usr/bin/env bash
set -euo pipefail

mkdir -p /work/ghdl_build /work/riscof_work
rm -rf /work/neorv32
tar -xzf /repo/vendor/neorv32-6232d44c.tar.gz -C /work

# Compile NEORV32 + minimal XBUS testbench in GHDL (once!)
cd /work/ghdl_build
rm -rf work-obj08.cf
GHDL_FLAGS="--std=08 --work=neorv32 -Wno-hide -Wno-shared"
ghdl -i $GHDL_FLAGS /work/neorv32/rtl/core/*.vhd
ghdl -i --std=08 --work=work -Wno-hide /repo/experiments/riscof_compliance/neorv32_riscof_tb.vhd
ghdl -m --std=08 --work=work -P/work/ghdl_build -Wno-hide -Wno-shared neorv32_riscof_tb

# Copy plugins, env, config
cp -r /repo/experiments/riscof_compliance/neorv32_plugin /work/
cp -r /repo/experiments/riscof_compliance/spike_plugin /work/
cp -r /repo/experiments/riscof_compliance/env /work/
cp /repo/experiments/riscof_compliance/config.ini /work/

# Copy arch-test env and patch LA() macro's '.option rvc' -> '.option norvc' so GNU binutils 2.45
# does not emit illegal 0x0001 (c.nop) padding on pure RV32IM (RISCV_ISA_C=false) builds.
rm -rf /work/env_norvc
cp -r /opt/riscv-arch-test/riscv-test-suite/env /work/env_norvc
sed -i 's/\.option rvc/.option norvc/g' /work/env_norvc/arch_test.h

# Run official RISCOF suite (rv32i_m/I + rv32i_m/M + rv32i_m/Zifencei)
riscof run --config=/work/config.ini \
  --suite=/opt/riscv-arch-test/riscv-test-suite/ \
  --env=/work/env_norvc \
  --work-dir=/work/riscof_work \
  --no-browser

cp -f /work/riscof_work/report.html /repo/experiments/riscof_compliance/results/ 2>/dev/null || true
python3 - <<'PY'
import glob, os, csv
base = '/work/riscof_work'
passed = 0
failed = 0
rows = []
for ref in sorted(glob.glob(os.path.join(base, '**', 'Reference-spike.signature'), recursive=True)):
    ref_dir = os.path.dirname(ref)
    test_dir = os.path.dirname(ref_dir)
    dut = os.path.join(test_dir, 'dut', 'DUT-neorv32.signature')
    if not os.path.exists(dut):
        rows.append((os.path.relpath(test_dir, base), 'MISSING'))
        failed += 1
        continue
    r_txt = [l.strip().lower() for l in open(ref) if l.strip()]
    d_txt = [l.strip().lower() for l in open(dut) if l.strip()]
    ok = (r_txt == d_txt and len(r_txt) > 0)
    rows.append((os.path.relpath(test_dir, base), 'PASS' if ok else 'FAIL'))
    if ok: passed += 1
    else: failed += 1
out = '/repo/experiments/riscof_compliance/results/summary.csv'
os.makedirs(os.path.dirname(out), exist_ok=True)
with open(out, 'w', newline='') as f:
    w = csv.writer(f)
    w.writerow(['test', 'status'])
    w.writerows(rows)
print(f'RISCOF_LOCAL_SUMMARY,total={passed+failed},pass={passed},fail={failed}')
PY
