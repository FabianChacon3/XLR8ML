"""Auditoria de integridad de la microarquitectura CPU NEORV32 (Plan TG sec. 2.c.ii).

Extrae vendor/neorv32-6232d44c.tar.gz a un directorio temporal, calcula SHA-256 de
todos los archivos neorv32/rtl/core/neorv32_cpu*.vhd (y del resto de rtl/core/),
aplica prepare-scratchpad.py (Variante C / afib_timing_closure) y verifica que:
  1. NINGUN archivo del nucleo CPU (neorv32_cpu*.vhd) es modificado (salvo la copia
     explicita del plugin estandar CFU neorv32_cpu_alu_cfu.vhd cuando CFU_EN=true).
  2. Lista exactamente que archivos wrapper del SoC cambian para conectar el puerto B
     de la DMEM compartida.
"""
from __future__ import annotations

import hashlib
import shutil
import subprocess
import sys
import tarfile
import tempfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
TARBALL = REPO / "vendor" / "neorv32-6232d44c.tar.gz"
PREPARE_SCRIPT = REPO / "experiments" / "afib_vec_transport" / "prepare-scratchpad.py"
TIMING_TOP = REPO / "experiments" / "afib_timing_closure" / "xlr8ml_nexys_top.vhd"
REAL_CONV1D = REPO / "experiments" / "afib_real_e2e" / "xlr8ml_axi_conv1d_target.vhd"
CFU_RTL = REPO / "experiments" / "vww_axi" / "rtl" / "neorv32_cpu_alu_cfu.vhd"
OUT_FILE = REPO / "experiments" / "ecosystem_validation" / "results" / "cpu_integrity.txt"


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def snapshot_hashes(rtl_root: Path) -> dict[str, str]:
    out = {}
    for p in sorted(rtl_root.rglob("*.vhd")):
        out[p.relative_to(rtl_root).as_posix()] = sha256(p)
    return out


def main() -> int:
    OUT_FILE.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="xlr8ml-cpu-audit-") as td:
        work = Path(td)
        with tarfile.open(TARBALL, "r:gz") as tf:
            tf.extractall(work, filter="data")
        rtl_dir = work / "neorv32" / "rtl"
        before = snapshot_hashes(rtl_dir)

        staged_top = work / "xlr8ml_nexys_top.vhd"
        subprocess.run(
            [sys.executable, "-E", "-B", str(PREPARE_SCRIPT), str(rtl_dir), str(TIMING_TOP), str(staged_top)],
            check=True,
        )
        after_spad = snapshot_hashes(rtl_dir)

        # Also check CFU plugin replacement separately
        shutil.copy2(CFU_RTL, rtl_dir / "core" / "neorv32_cpu_alu_cfu.vhd")
        after_cfu = snapshot_hashes(rtl_dir)

    changed_spad = sorted(k for k in before if before[k] != after_spad.get(k))
    changed_cfu_only = sorted(k for k in after_spad if after_spad[k] != after_cfu.get(k))
    cpu_files = sorted(k for k in before if k.startswith("core/neorv32_cpu"))
    cpu_changed_spad = [k for k in changed_spad if k.startswith("core/neorv32_cpu")]
    cpu_changed_cfu = [k for k in changed_cfu_only if k.startswith("core/neorv32_cpu")]

    lines = [
        "=== AUDITORIA DE INTEGRIDAD MICROARQUITECTONICA NEORV32 (Plan TG sec. 2.c.ii) ===",
        f"Archivo fuente fijado: {TARBALL.relative_to(REPO).as_posix()}",
        f"SHA-256 tarball:       {sha256(TARBALL)}",
        f"Total archivos RTL VHDL auditados: {len(before)}",
        f"Total archivos core/neorv32_cpu*.vhd auditados: {len(cpu_files)}",
        "",
        "--- Paso 1: Tras aplicar prepare-scratchpad.py (puerto B DMEM compartida) ---",
        f"Archivos modificados en neorv32/rtl/: {len(changed_spad)}",
    ]
    for k in changed_spad:
        lines.append(f"  MODIFICADO: {k}  ({before[k][:12]} -> {after_spad[k][:12]})")
    lines.append(f"Archivos core/neorv32_cpu*.vhd modificados: {len(cpu_changed_spad)}")
    lines.extend([
        "",
        "--- Paso 2: Tras instalar plugin estandar CFU (experiments/vww_axi/rtl/neorv32_cpu_alu_cfu.vhd) ---",
        f"Archivos adicionales modificados: {len(changed_cfu_only)}",
    ])
    for k in changed_cfu_only:
        lines.append(f"  PLUGIN_CFU: {k}  ({after_spad[k][:12]} -> {after_cfu[k][:12]})")
    lines.extend([
        "",
        "--- Inventario completo SHA-256 de core/neorv32_cpu*.vhd (referencia vendor) ---",
    ])
    for k in cpu_files:
        tag = " [INTACTO]" if k not in cpu_changed_spad and k not in cpu_changed_cfu else (
              " [PLUGIN ESTANDAR CFU - NO PIPELINE]" if k in cpu_changed_cfu else " [MODIFICADO!]")
        lines.append(f"  {before[k]}  {k}{tag}")

    ok = (len(cpu_changed_spad) == 0) and (cpu_changed_cfu == ["core/neorv32_cpu_alu_cfu.vhd"]) and (
        changed_spad == ["core/neorv32_top.vhd", "system_integration/neorv32_vivado_ip.vhd"]
    )
    lines.append("")
    lines.append(f"SHA-256 acelerador final (afib_real_e2e/xlr8ml_axi_conv1d_target.vhd): {sha256(REAL_CONV1D)}")
    lines.append(f"VEREDICTO: {'PASS' if ok else 'FAIL'} — Nucleo CPU/pipeline/ALU/LSU/control/regfile 100% intactos; "
                 "solo se cablea el puerto B de DMEM en los 2 wrappers SoC y, cuando CFU_EN=true, "
                 "se usa la interfaz oficial neorv32_cpu_alu_cfu.vhd (custom-0).")
    report = "\n".join(lines) + "\n"
    OUT_FILE.write_text(report, encoding="utf-8")
    print(report)
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
