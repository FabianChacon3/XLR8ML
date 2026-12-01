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


def hybrid_metrics(directory: Path, blocks: int, reference: Path, log: str) -> None:
    reference_data = json.loads(reference.read_text(encoding="utf-8"))
    expected_hash = int(reference_data["fnv1a32_by_block"][blocks - 1], 16)
    reported_blocks, outputs, checksum, packing = read_record(log, "VWW_HYBRID_REF", 4)
    if (reported_blocks, outputs, checksum) != (blocks, 64 * blocks, expected_hash) or packing <= 0:
        raise SystemExit("Referencia o empaquetado de VWW híbrido incorrectos.")

    fields = ("mode", "outputs_checked", "mismatches", "checksum", "total_cycles",
              "min_block_cycles", "max_block_cycles", "first_block_cycles", "activation_copy_cycles",
              "weight_load_cycles", "start_wait_cycles", "read_cycles", "requantize_cycles",
              "accelerator_poll_cycles", "dma_poll_cycles", "dma_jobs", "dma_polls", "status_polls")
    records = [tuple(map(int, line.split(",")))
               for line in re.findall(r"^VWW_HYBRID,([0-9,]+)[ \t]*$", log, re.M)]
    if len(records) != 2 or any(len(record) != len(fields) for record in records) or [r[0] for r in records] != [0, 1]:
        raise SystemExit("Faltan resultados de CPU o DMA híbrido.")

    raw_rows = [dict(zip(fields, record)) for record in records]
    rows = []
    tiles = 4 * blocks
    for raw in raw_rows:
        row = raw.copy()
        mode = row.pop("mode")
        phases = ("activation_copy_cycles", "weight_load_cycles", "start_wait_cycles", "read_cycles", "requantize_cycles")
        if (row["outputs_checked"] != outputs or row.pop("checksum") != expected_hash or row["mismatches"]
                or row["dma_jobs"] != mode * blocks or bool(row["dma_poll_cycles"]) != bool(mode)
                or row["dma_poll_cycles"] > row["activation_copy_cycles"]
                or (row["dma_polls"] < blocks if mode else row["dma_polls"] != 0)
                or row["status_polls"] < tiles
                or not 0 < row["accelerator_poll_cycles"] < row["start_wait_cycles"]
                or not 0 < row["min_block_cycles"] <= row["first_block_cycles"] <= row["max_block_cycles"]
                or not blocks * row["min_block_cycles"] <= row["total_cycles"] <= blocks * row["max_block_cycles"]
                or min(row[phase] for phase in phases) <= 0
                or sum(row[phase] for phase in phases) > row["total_cycles"]):
            raise SystemExit(f"Resultados incoherentes para el método VWW {mode}: {row}")
        rows.append({
            "method": ("cpu_load_cpu_read", "dma_load_cpu_read")[mode], "blocks": blocks,
            **row, "pack_to_dmem_cycles": packing, "cycles_with_packing": row["total_cycles"] + packing,
            "cpu_poll_cycles": row["dma_poll_cycles"] + row["accelerator_poll_cycles"],
            "tiles": tiles, "array_cycles": 15 * tiles, "activation_bytes": 32 * blocks, "weight_bytes": 128,
            "result_bytes": 256 * blocks, "axi_write_bytes": 32 * blocks + 128 + 4 * tiles,
            "axi_read_bytes": 256 * blocks + 4 * row["status_polls"], "fnv1a32": f"{expected_hash:08x}",
        })

    writes, reads = read_record(log, "AXI_GEMM_COUNTS", 2)
    completed, compute, write_service, read_service = read_record(log, "AXI_VWW_TIMING", 4)
    if (completed != 2 * tiles or compute != 15 * completed
            or 4 * writes != sum(row["axi_write_bytes"] for row in rows)
            or 4 * reads != sum(row["axi_read_bytes"] for row in rows)
            or min(write_service, read_service) <= 0):
        raise SystemExit("El monitor de AXI y el firmware VWW híbrido discrepan.")

    for name, csv_rows in (("summary.csv", rows), ("raw.csv", raw_rows)):
        with (directory / name).open("w", encoding="utf-8", newline="") as stream:
            writer = csv.DictWriter(stream, fieldnames=csv_rows[0].keys())
            writer.writeheader()
            writer.writerows(csv_rows)
    for row in rows:
        print(f"{row['method']}: {row['total_cycles']} ciclos, {outputs} salidas exactas, "
              f"{row['cpu_poll_cycles']} ciclos de sondeo.")


def phase_metrics(log: str, blocks: int, axi: int, tiles: int, polls: int,
                  packed_int8: bool = False) -> dict[str, int]:
    activation, weight, start_wait, read_output, postprocess = read_record(log, "VWW_PHASES", 5)
    windows, empty, empty_min, empty_max = read_record(log, "VWW_PHASE_EMPTY", 4)
    measured = activation + weight + start_wait + read_output + postprocess
    if (windows != blocks + 4 * tiles or not 0 < empty_min <= empty_max
            or not windows * empty_min <= empty <= windows * empty_max
            or min(activation, weight, start_wait, read_output, postprocess) <= 0
            or not empty < measured <= axi):
        raise SystemExit("Desglose o calibración de fases inconsistentes. Revisa simulation.log.")

    read_phase = "phase_packed_read_cycles" if packed_int8 else "phase_accumulator_read_cycles"
    output_phase = "phase_unpack_store_cycles" if packed_int8 else "phase_requantize_cycles"
    payload_field = "packed_int8_payload_bytes" if packed_int8 else "accumulator_payload_bytes"
    return {
        "phase_activation_load_cycles": activation,
        "phase_weight_load_cycles": weight,
        "phase_pack_load_cycles": activation + weight,
        "phase_start_wait_cycles": start_wait,
        read_phase: read_output,
        output_phase: postprocess,
        "phase_measured_cycles": measured,
        "phase_unattributed_cycles": axi - measured,
        "phase_windows": windows,
        "phase_empty_cycles": empty,
        "phase_empty_min_cycles": empty_min,
        "phase_empty_max_cycles": empty_max,
        "activation_payload_bytes": 32 * blocks,
        "weight_payload_bytes": 128 * blocks,
        payload_field: (64 if packed_int8 else 256) * blocks,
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
         weight_reuse: int = 0, active_pixels: int = 4, require_cfu: bool = False,
         packed_int8: bool = False, hybrid: bool = False, pipelined_int8: bool = False) -> None:
    log = (directory / "simulation.log").read_text(encoding="utf-8-sig", errors="replace")
    if ("END_VWW_AXI" not in log or "VWW_ERROR" in log or "NEORV32-RTE-PANIC" in log):
        raise SystemExit("El firmware no terminó correctamente. Revisa simulation.log.")
    if hybrid:
        hybrid_metrics(directory, blocks_expected, reference, log)
        return

    blocks, outputs, mismatches, sw, axi, tiles, sw_hash, axi_hash, polls = read_record(
        log, "VWW_RESULT", 9
    )
    sw_min, sw_max, axi_min, axi_max = read_record(log, "VWW_TIMINGS", 4)
    empty, empty_min, empty_max = read_record(log, "VWW_EMPTY", 3)
    writes, reads = read_record(log, "AXI_GEMM_COUNTS", 2)
    completed, compute, write_service, read_service = read_record(log, "AXI_VWW_TIMING", 4)
    config_cycles = config_bytes = 0
    if packed_int8:
        config_cycles, config_bytes = read_record(log, "VWW_PACKED_INT8", 2)
        requant_cycles, = read_record(log, "AXI_VWW_REQUANT", 1)
        requant_cycles_per_tile = 28 if pipelined_int8 else 16
        if (config_bytes != 4 * (3 * 16 + 1) or config_cycles <= empty_max
                or requant_cycles != requant_cycles_per_tile * tiles):
            raise SystemExit("Configuración o ciclos de requantización en hardware inconsistentes.")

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
    expected_writes = 8 * blocks + weight_bytes // 4 + tiles + config_bytes // 4
    output_words = (4 if packed_int8 else 16) * positions
    if (tiles != blocks * 4 or completed != tiles or compute != 15 * tiles or polls < tiles
            or writes != expected_writes or reads != output_words + polls
            or not (0 < write_service < axi + config_cycles and 0 < read_service < axi)):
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
        "output_payload_bytes": 4 * output_words, "empty_cycles": empty,
        "speedup_sw_over_axi": f"{sw / (axi + config_cycles):.6f}", "fnv1a32": f"{expected_hash:08x}",
    }
    if packed_int8:
        packed = {
            "requant_config_cycles": config_cycles,
            "requant_config_payload_bytes": config_bytes,
            "requant_hardware_cycles": requant_cycles,
            "axi_layer_cycles_with_config": axi + config_cycles,
            "axi_total_read_bytes_with_status": 4 * reads,
            "axi_total_write_bytes_with_config_and_start": 4 * writes,
        }
        if pipelined_int8:
            packed["requant_cycles_per_tile"] = requant_cycles_per_tile
        raw.update(packed)
        summary.update(packed)
        print(f"Requantización RTL {requant_cycles} ciclos, configuración {config_cycles} ciclos "
              f"y {config_bytes} B, salida {4 * output_words} B.")

    if require_phases or re.search(r"\bVWW_PHASE(?:S|_EMPTY),", log):
        phases = phase_metrics(log, blocks, axi, tiles, polls, packed_int8)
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
            "speedup_axi_over_cfu": f"{(axi + config_cycles) / (kernel + setup):.6f}",
        }
        raw.update(cfu)
        summary.update(cfu)
        print(f"CFU {kernel + setup} cycles, including {setup} for packing weights.")

    write_record(directory / "raw.csv", raw)
    write_record(directory / "summary.csv", summary)
    print(f"{outputs} salidas exactas, {completed} teselas y huella {expected_hash:08x}.")
    print(f"C {sw} ciclos, AXI {axi + config_cycles}, arreglo {compute}; "
          f"razón C/AXI {sw / (axi + config_cycles):.3f}.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("blocks", type=int, choices=range(1, 577), metavar="1..576")
    parser.add_argument("reference", type=Path)
    parser.add_argument("--require-phases", action="store_true")
    parser.add_argument("--weight-reuse", type=int, choices=range(1, 577), default=0, metavar="1..576")
    parser.add_argument("--active-pixels", type=int, choices=range(1, 5), default=4)
    parser.add_argument("--require-cfu", action="store_true")
    parser.add_argument("--packed-int8", action="store_true")
    parser.add_argument("--pipelined-int8", action="store_true")
    parser.add_argument("--hybrid", action="store_true")
    args = parser.parse_args()
    if args.pipelined_int8 and not args.packed_int8:
        parser.error("--pipelined-int8 requiere --packed-int8.")
    if not args.weight_reuse and args.active_pixels != 4:
        parser.error("--active-pixels requiere --weight-reuse.")
    main(args.directory, args.blocks, args.reference, args.require_phases,
         args.weight_reuse, args.active_pixels, args.require_cfu, args.packed_int8, args.hybrid,
         args.pipelined_int8)
