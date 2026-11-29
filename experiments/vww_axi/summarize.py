#!/usr/bin/env python3
"""Validate the VWW AXI run against the independent quantized-layer reference."""

import argparse
import csv
import json
from pathlib import Path
import re


def read_record(log: str, tag: str, length: int) -> tuple[int, ...]:
    fields = re.findall(rf"\b{tag},\s*([0-9, ]+)\s*$", log, re.M)
    if len(fields) != 1:
        raise SystemExit(f"Falta un único registro {tag} en simulation.log.")
    values = tuple(map(int, fields[0].split(",")))
    if len(values) != length:
        raise SystemExit(f"Registro {tag} incompleto: {values}")
    return values


def write_record(path: Path, fields: dict) -> None:
    with path.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=fields.keys())
        writer.writeheader()
        writer.writerow(fields)


def phase_metrics(log: str, blocks: int, axi: int, tiles: int, polls: int) -> dict[str, int]:
    activation, weight, start_wait, read_acc, requant = read_record(log, "VWW_PHASES", 5)
    windows, empty, empty_min, empty_max = read_record(log, "VWW_PHASE_EMPTY", 4)
    measured = activation + weight + start_wait + read_acc + requant
    if (windows != blocks + 4 * tiles or not 0 < empty_min <= empty_max
            or not windows * empty_min <= empty <= windows * empty_max
            or min(activation, weight, start_wait, read_acc, requant) <= 0
            or not empty < measured <= axi):
        raise SystemExit("Desglose o calibración de fases inconsistentes. Revisa simulation.log.")

    return {
        "phase_activation_load_cycles": activation,
        "phase_weight_load_cycles": weight,
        "phase_pack_load_cycles": activation + weight,
        "phase_start_wait_cycles": start_wait,
        "phase_accumulator_read_cycles": read_acc,
        "phase_requantize_cycles": requant,
        "phase_measured_cycles": measured,
        "phase_unattributed_cycles": axi - measured,
        "phase_windows": windows,
        "phase_empty_cycles": empty,
        "phase_empty_min_cycles": empty_min,
        "phase_empty_max_cycles": empty_max,
        "activation_payload_bytes": 32 * blocks,
        "weight_payload_bytes": 128 * blocks,
        "accumulator_payload_bytes": 256 * blocks,
        "start_control_bytes": 4 * tiles,
        "status_control_bytes": 4 * polls,
        "output_int8_dmem_bytes": 64 * blocks,
    }


def resident_metrics(log: str, blocks: int, axi: int, reuse: int, active: int) -> dict[str, int]:
    actual_reuse, actual_active, refills, refill_cycles = read_record(log, "VWW_RESIDENT_B", 4)
    if (actual_reuse != reuse or actual_active != active or refills != (blocks + reuse - 1) // reuse
            or not 0 < refill_cycles <= axi or (refills == blocks) != (refill_cycles == axi)):
        raise SystemExit("Residencia de pesos o ciclos de recarga inconsistentes.")
    return {
        "weight_reuse_blocks": reuse,
        "active_pixels_per_block": active,
        "weight_refills": refills,
        "weight_payload_bytes": 128 * refills,
        "activation_payload_bytes": 32 * blocks,
        "activation_active_bytes": 8 * active * blocks,
        "useful_macs": 128 * active * blocks,
        "array_macs": 512 * blocks,
        "refill_block_cycles": refill_cycles,
        "reused_block_cycles": axi - refill_cycles,
    }


def main(directory: Path, blocks_expected: int, reference: Path, require_phases: bool = False,
         weight_reuse: int = 0, active_pixels: int = 4, require_cfu: bool = False) -> None:
    log = (directory / "simulation.log").read_text(encoding="utf-8-sig", errors="replace")
    if ("END_VWW_AXI" not in log or "VWW_ERROR" in log or "NEORV32-RTE-PANIC" in log):
        raise SystemExit("El firmware no terminó correctamente. Revisa simulation.log.")

    blocks, outputs, mismatches, sw, axi, tiles, sw_hash, axi_hash, polls = read_record(
        log, "VWW_RESULT", 9
    )
    sw_min, sw_max, axi_min, axi_max = read_record(log, "VWW_TIMINGS", 4)
    empty, empty_min, empty_max = read_record(log, "VWW_EMPTY", 3)
    writes, reads = read_record(log, "AXI_GEMM_COUNTS", 2)
    completed, compute, write_service, read_service = read_record(log, "AXI_VWW_TIMING", 4)

    reference_data = json.loads(reference.read_text(encoding="utf-8"))
    hashes = (reference_data["fnv1a32_by_block"] if active_pixels == 4
              else reference_data["fnv1a32_by_occupancy"][str(active_pixels)])
    expected_hash = int(hashes[blocks_expected - 1], 16)
    positions = active_pixels * blocks
    if (blocks != blocks_expected or outputs != 16 * positions or mismatches
            or sw_hash != expected_hash or axi_hash != expected_hash):
        raise SystemExit(
            f"Resultados incorrectos: {blocks=}, {outputs=}, {mismatches=}, "
            f"hashes {sw_hash:08x}/{axi_hash:08x}, referencia {expected_hash:08x}."
        )
    resident = resident_metrics(log, blocks, axi, weight_reuse, active_pixels) if weight_reuse else {}
    weight_bytes = resident.get("weight_payload_bytes", 128 * blocks)
    expected_writes = 8 * blocks + weight_bytes // 4 + tiles
    if (tiles != blocks * 4 or completed != tiles or compute != 15 * tiles or polls < tiles
            or writes != expected_writes or reads != 16 * positions + polls
            or not (0 < write_service < axi and 0 < read_service < axi)):
        raise SystemExit(
            f"Actividad AXI incorrecta: {tiles=}, {completed=}, {compute=}, "
            f"{polls=}, {writes=}, {reads=}, {write_service=}, {read_service=}."
        )
    if not (0 < empty_min <= empty_max < min(sw_min, axi_min)
            and empty_min * blocks <= empty <= empty_max * blocks
            and sw_min * blocks <= sw <= sw_max * blocks
            and axi_min * blocks <= axi <= axi_max * blocks):
        raise SystemExit("Totales o rangos de ciclos inconsistentes. Revisa simulation.log.")

    raw = {
        "blocks": blocks, "outputs_checked": outputs, "mismatches": mismatches,
        "sw_cycles": sw, "axi_total_cycles": axi, "sw_min_block_cycles": sw_min,
        "sw_max_block_cycles": sw_max, "axi_min_block_cycles": axi_min,
        "axi_max_block_cycles": axi_max, "empty_cycles": empty,
        "empty_min_block_cycles": empty_min, "empty_max_block_cycles": empty_max,
        "tiles": completed, "array_cycles": compute, "status_polls": polls,
        "axi_writes": writes, "axi_reads": reads, "axi_write_service_cycles": write_service,
        "axi_read_service_cycles": read_service, "sw_fnv1a32": f"{sw_hash:08x}",
        "axi_fnv1a32": f"{axi_hash:08x}",
    }
    summary = {
        "blocks": blocks, "positions": positions, "tiles": completed,
        "outputs_checked": outputs, "mismatches": mismatches,
        "sw_cycles": sw, "axi_total_cycles": axi, "array_cycles": compute,
        "axi_write_service_cycles": write_service, "axi_read_service_cycles": read_service,
        "axi_writes": writes, "axi_reads": reads, "input_payload_bytes": 32 * blocks + weight_bytes,
        "output_payload_bytes": 64 * positions, "empty_cycles": empty,
        "speedup_sw_over_axi": f"{sw / axi:.6f}", "fnv1a32": f"{expected_hash:08x}",
    }
    if require_phases or re.search(r"\bVWW_PHASE(?:S|_EMPTY),", log):
        phases = phase_metrics(log, blocks, axi, tiles, polls)
        raw.update(phases)
        summary.update(phases)

    if resident:
        resident["status_polls"] = polls
        resident["bytes_with_control"] = 4 * (writes + reads)
        raw.update(resident)
        summary.update(resident)

    if require_cfu or re.search(r"\bVWW_CFU_RESULT,", log):
        kernel, setup, cfu_min, cfu_max, cfu_hash, cfu_mismatches, vectors = read_record(
            log, "VWW_CFU_RESULT", 7
        )
        if (cfu_mismatches or cfu_hash != expected_hash or vectors != 8 or setup <= empty_max
                or not empty_max < cfu_min <= cfu_max
                or not cfu_min * blocks <= kernel <= cfu_max * blocks):
            raise SystemExit("CFU dot4 failed the value, hash, or cycle checks.")
        cfu = {
            "cfu_kernel_cycles": kernel, "cfu_setup_cycles": setup,
            "cfu_total_cycles": kernel + setup, "cfu_min_block_cycles": cfu_min,
            "cfu_max_block_cycles": cfu_max, "cfu_selftest_vectors": vectors,
            "cfu_fnv1a32": f"{cfu_hash:08x}",
            "speedup_sw_over_cfu": f"{sw / (kernel + setup):.6f}",
            "speedup_axi_over_cfu": f"{axi / (kernel + setup):.6f}",
        }
        raw.update(cfu)
        summary.update(cfu)
        print(f"CFU {kernel + setup} cycles, including {setup} for packing weights.")

    write_record(directory / "raw.csv", raw)
    write_record(directory / "summary.csv", summary)
    print(f"{outputs} salidas exactas, {completed} teselas y huella {expected_hash:08x}.")
    print(f"C {sw} ciclos, AXI {axi}, arreglo {compute}; razón C/AXI {sw / axi:.3f}.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("blocks", type=int, choices=range(1, 577), metavar="1..576")
    parser.add_argument("reference", type=Path)
    parser.add_argument("--require-phases", action="store_true")
    parser.add_argument("--weight-reuse", type=int, choices=range(1, 577), default=0, metavar="1..576")
    parser.add_argument("--active-pixels", type=int, choices=range(1, 5), default=4)
    parser.add_argument("--require-cfu", action="store_true")
    args = parser.parse_args()
    if not args.weight_reuse and args.active_pixels != 4:
        parser.error("--active-pixels requiere --weight-reuse.")
    main(args.directory, args.blocks, args.reference, args.require_phases,
         args.weight_reuse, args.active_pixels, args.require_cfu)
