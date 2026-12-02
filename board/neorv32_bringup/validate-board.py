"""Validate UART payloads from the integrated board RTL XSim runs."""
import argparse
import importlib.util
import json
from pathlib import Path
import re


def records(log: str, tag: str) -> list[tuple[int, ...]]:
    return [tuple(map(int, match.split(","))) for match in
            re.findall(rf"\b{tag},([0-9]+(?:,[0-9]+)*)[ \t\r]*$", log, re.M)]


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("firmware", choices=("vww", "echo", "gemm", "afib"))
    parser.add_argument("log", type=Path)
    reference = Path(__file__).resolve().parents[2] / "experiments/vww_axi/reference.json"
    parser.add_argument("reference", type=Path, nargs="?", default=reference)
    parser.add_argument("blocks", type=int, nargs="?", default=16, choices=range(1, 577), metavar="1..576")
    parser.add_argument("--packed-int8", action="store_true",
                        help="Valida la salida VWW empaquetada en el periférico.")
    args = parser.parse_args()
    if args.packed_int8 and args.firmware == "gemm":
        parser.error("El firmware GEMM usa K=4 y lee acumulados INT32.")
    if args.firmware == "afib":
        e2e_path = Path(__file__).resolve().parents[2] / "experiments/afib_1d/validate_e2e.py"
        spec = importlib.util.spec_from_file_location("validate_e2e", e2e_path)
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
        mod.validate_log(args.log)
        return
    log = args.log.read_text(encoding="utf-8", errors="replace")
    if "NEORV32-RTE-PANIC" in log or "VWW_ERROR," in log or "\nERROR," in log:
        raise SystemExit("El firmware reportó un error.")
    if args.firmware == "vww":
        reference = json.loads(args.reference.read_text(encoding="utf-8"))
        hash_ref = int(reference["fnv1a32_by_block"][args.blocks - 1], 16)
        result = records(log, "VWW_RESULT")
        if len(result) != 1 or len(result[0]) != 9 or "END_VWW_AXI" not in log:
            raise SystemExit("Resultado VWW incompleto.")
        blocks, outputs, errors, sw, axi, tiles, sw_hash, axi_hash, polls = result[0]
        if ((blocks, outputs, errors, tiles) != (args.blocks, 64 * args.blocks, 0, 4 * args.blocks)
                or sw_hash != hash_ref or axi_hash != hash_ref or polls < tiles or min(sw, axi) <= 0):
            raise SystemExit(f"Resultado VWW incorrecto: {result[0]}")
        packed = records(log, "VWW_PACKED_INT8")
        if args.packed_int8:
            if len(packed) != 1 or len(packed[0]) != 2:
                raise SystemExit("Falta una única medición de configuración VWW INT8.")
            config_cycles, config_bytes = packed[0]
            if config_cycles <= 0 or config_bytes != 4 * (3 * 16 + 1):
                raise SystemExit(f"Configuración VWW INT8 incorrecta: {packed[0]}")
            print(f"{outputs} salidas VWW INT8 exactas, FNV {hash_ref:08x}, C={sw}, "
                  f"AXI={axi + config_cycles} ciclos incluida configuración de {config_cycles} ciclos "
                  f"y {config_bytes} B, sondeos={polls}.")
            print(f"Retorno útil={outputs} B, retorno AXI con sondeo={outputs + 4 * polls} B.")
        else:
            if packed:
                raise SystemExit("El log de VWW INT8 requiere --packed-int8.")
            print(f"{outputs} salidas VWW, FNV {hash_ref:08x}, C={sw}, AXI={axi}, sondeos={polls}.")
    elif args.firmware == "echo":
        result = records(log, "RESULT")
        expected = {(size, repetition) for size in (4, 16, 32, 64, 256, 1024)
                    for repetition in range(7)}
        if ("END_AXI_ECHO" not in log or len(result) != len(expected)
                or any(len(row) != 6 or row[5] or not 0 < row[4] < min(row[2], row[3])
                       for row in result)
                or {(row[0], row[1]) for row in result} != expected):
            raise SystemExit("El barrido de eco tiene errores o está incompleto.")
        words = sum(row[0] // 4 for row in result)
        print(f"{len(result)} casos de eco exactos, {words} palabras en cada sentido.")
    else:
        result = records(log, "RESULT")
        if ("END_AXI_GEMM" not in log or len(result) != 9
                or any(len(row) != 7 or row[6] or row[3] != 11 or row[5] < 1
                       or not 0 < row[4] < min(row[1], row[2]) for row in result)
                or [row[0] for row in result] != list(range(9))):
            raise SystemExit("Los nueve casos de GEMM tienen errores o están incompletos.")
        print(f"{len(result)} casos GEMM, {16 * len(result)} acumulados INT32 exactos.")


if __name__ == "__main__":
    main()

