#!/usr/bin/env python3
"""Stage the 24 KiB L2 experiment from a prepared PULPissimo Nexys reference."""

import argparse
from difflib import unified_diff
from hashlib import sha256
from pathlib import Path
import re
import shutil


def replace_once(text, old, new):
    if text.count(old) != 1:
        raise ValueError(f"Expected one match: {old}")
    return text.replace(old, new)


def main(reference: Path, work: Path) -> None:
    reference = reference.resolve(strict=True)
    work = work.resolve()
    if work.exists():
        raise FileExistsError(work)
    source_board = reference / "fpga/pulpissimo-nexys"
    board = work / "fpga/pulpissimo-nexys"
    config = work / "fpga/pulpissimo/tcl"
    overlay = work / "overlay"

    for subdir in ("tcl", "constraints", "rtl"):
        shutil.copytree(source_board / subdir, board / subdir)
    for ip in ("xilinx_clk_mngr", "xilinx_slow_clk_mngr"):
        ip_source = source_board / f"ips/{ip}/{ip}.srcs/sources_1/ip/{ip}/{ip}.xci"
        ip_target = board / ip_source.relative_to(source_board)
        ip_target.parent.mkdir(parents=True)
        shutil.copyfile(ip_source, ip_target)
        # Preserve the out-of-context clock synthesis products with each XCI.
        products = source_board / f"ips/{ip}/{ip}.gen"
        checkpoint = products / f"sources_1/ip/{ip}/{ip}.dcp"
        if not checkpoint.is_file():
            raise FileNotFoundError(f"Synthesize the reference clock IP first: {checkpoint}")
        shutil.copytree(products, board / products.relative_to(source_board))
    (config / "generated").mkdir(parents=True)
    shutil.copyfile(reference / "fpga/pulpissimo/tcl/add_sources.tcl", config / "add_sources.tcl")
    shutil.copytree(reference / "rtl/includes", overlay / "includes")

    compile_tcl = (reference / "fpga/pulpissimo/tcl/generated/compile.tcl").read_text(encoding="utf-8")
    matches = re.findall(r"(\$ROOT/\.bender/git/checkouts/pulp_soc-[^/]+/rtl/pulp_soc)/pulp_soc\.sv", compile_tcl)
    if len(matches) != 1:
        raise ValueError("Cannot identify the single pulp_soc checkout from compile.tcl.")
    block = matches[0]
    rtl = reference / block.removeprefix("$ROOT/")

    originals = {
        name: (rtl / name).read_text(encoding="utf-8")
        for name in ("pulp_soc.sv", "l2_ram_multi_bank.sv", "soc_interconnect_wrap.sv")
    }
    originals["includes/soc_mem_map.svh"] = (overlay / "includes/soc_mem_map.svh").read_text(encoding="utf-8")
    modified = originals.copy()

    name = "pulp_soc.sv"
    soc = replace_once(modified[name], "L2_BANK_SIZE          = 32768;", "L2_BANK_SIZE          = 1024; ")
    soc = replace_once(
        soc,
        "    //The L2 parameter do not influence the size of the memories. Change them in the l2_ram_multibank. This parameters\n"
        "    //are only here to save area in the uDMA by only storing relevant bits.",
        "    // Four interleaved banks with a separate uDMA offset width.",
    )
    old_width = next(line for line in soc.splitlines() if re.match(r"\s*localparam L2_MEM_ADDR_WIDTH\s*=", line))
    soc = replace_once(soc, old_width,
                       "    localparam L2_UDMA_ADDR_WIDTH    = 17;               // Keep original uDMA offset width.")
    modified[name] = replace_once(soc, "L2_MEM_ADDR_WIDTH+$clog2(NB_L2_BANKS)", "L2_UDMA_ADDR_WIDTH")

    name = "l2_ram_multi_bank.sv"
    for port in ("PRI0", "PRI1"):
        modified[name] = replace_once(modified[name], f"BANK_SIZE_{port}       = 8192;",
                                     f"BANK_SIZE_{port}       = 1024;")

    name = "soc_interconnect_wrap.sv"
    xbar = replace_once(modified[name], "localparam NR_RULES_L2_DEMUX = 3;", "localparam NR_RULES_L2_DEMUX = 4;")
    prior = next(line for line in xbar.splitlines() if "Both , bank0 and bank1 are in" in line)
    modified[name] = replace_once(
        xbar, prior,
        "       '{ idx: 1 , start_addr: `SOC_MEM_MAP_PRIVATE_BANK0_START_ADDR , end_addr: `SOC_MEM_MAP_PRIVATE_BANK0_END_ADDR} ,\n"
        "       '{ idx: 1 , start_addr: `SOC_MEM_MAP_PRIVATE_BANK1_START_ADDR , end_addr: `SOC_MEM_MAP_PRIVATE_BANK1_END_ADDR} ,",
    )
    name = "includes/soc_mem_map.svh"
    new_limits = {
        "TCDM_END_ADDR": ("1C09_0000", "1C01_4000"),
        "PRIVATE_BANK0_END_ADDR": ("1C00_8000", "1C00_1000"),
        "PRIVATE_BANK1_END_ADDR": ("1C01_0000", "1C00_9000"),
    }
    for symbol, (before, after) in new_limits.items():
        lines = [line for line in modified[name].splitlines()
                 if re.match(rf"\x60define SOC_MEM_MAP_{symbol} +32'h{before}$", line)]
        if len(lines) != 1:
            raise ValueError(symbol)
        modified[name] = replace_once(modified[name], lines[0], lines[0].replace(before, after))

    patch = []
    for name, text in modified.items():
        (overlay / name).write_text(text, encoding="utf-8", newline="\n")
        patch.extend(unified_diff(originals[name].splitlines(keepends=True), text.splitlines(keepends=True),
                                  fromfile=f"a/{name}", tofile=f"b/{name}"))
    (work / "l2-24k.patch").write_text("".join(patch), encoding="utf-8", newline="\n")
    root_line = next(line for line in compile_tcl.splitlines() if line.startswith("set ROOT "))
    compile_tcl = replace_once(compile_tcl, root_line, f"set ROOT {{{reference.as_posix()}}}")
    compile_tcl = compile_tcl.replace("$ROOT/rtl/includes", "{" + (overlay / "includes").as_posix() + "}")
    for leaf in ("pulp_soc.sv", "l2_ram_multi_bank.sv", "soc_interconnect_wrap.sv"):
        compile_tcl = replace_once(compile_tcl, f"{block}/{leaf}", "{" + (overlay / leaf).as_posix() + "}")
    (config / "generated/compile.tcl").write_text(compile_tcl, encoding="utf-8", newline="\n")

    hashes = [f"{sha256((reference / 'Bender.lock').read_bytes()).hexdigest()}  reference/Bender.lock"]
    for src in sorted(p for p in work.rglob("*") if p.is_file()):
        hashes.append(f"{sha256(src.read_bytes()).hexdigest()}  {src.relative_to(work).as_posix()}")
    (work / "inputs.sha256").write_text("\n".join(hashes) + "\n", encoding="utf-8", newline="\n")
    print(board)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("reference", type=Path, help="Prepared and locked checkout with generated XCI and Tcl")
    parser.add_argument("work", type=Path, help="New scratch directory for the 24 KiB variant")
    args = parser.parse_args()
    main(args.reference, args.work)
