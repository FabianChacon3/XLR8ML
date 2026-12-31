"""Preserve staged sources and a current harness snapshot alongside selected evidence."""
import hashlib
import json
import sys
import zipfile
from pathlib import Path

HERE=Path(__file__).resolve().parent
folder=Path(sys.argv[1])
records=json.loads((folder/("campaign.json" if (folder/"campaign.json").exists() else "runs.json")).read_text())
archives=[]
for record in records:
    run=HERE/record["folder"]
    work=Path((run/"workdir.txt").read_text())
    files=[p for pattern in ("*.vhd","*.sv","*.tcl","*.c") for p in work.glob(pattern)]
    files.extend(p for p in (work/"firmware").glob("*") if p.suffix in (".c",".h",".vhd",".elf"))
    for name in ("neorv32/rtl/core/neorv32_cpu_alu_cfu.vhd",
                 "neorv32/rtl/system_integration/neorv32_vivado_ip.vhd",
                 "neorv32/rtl/system_integration/xbus2axi4_bridge.vhd"):
        if (work/name).exists():files.append(work/name)
    archive=run/"staged_sources.zip"
    digests={p.relative_to(work).as_posix():hashlib.sha256(p.read_bytes()).hexdigest()
             for p in files if p.is_file()}
    manifest=json.loads((run/"manifest.json").read_text())
    inputs={k.replace(chr(92),"/"):v for k,v in manifest["inputs"].items()}
    for name,digest in digests.items():
        if name in inputs: assert digest==inputs[name],(run,name)
    with zipfile.ZipFile(archive,"w",zipfile.ZIP_DEFLATED) as stream:
        for p in files:
            if p.is_file():stream.write(p,p.relative_to(work).as_posix())
    launch=json.loads((run/"launch.json").read_text(encoding="utf-8-sig"))
    command=["powershell.exe","-NoProfile","-ExecutionPolicy","Bypass","-File",str(HERE/"run.ps1"),
             "-Variant",launch["variant"],"-Target",launch["target"],"-Runtime",launch["runtime"],
             "-Vivado",launch["vivado"],"-VitisRoot",launch["vitis_root"]]
    for field,flag in (("profile","-Profile"),("firmware_profile","-FirmwareProfile"),
                       ("no_group_writes","-NoGroupWrites"),("use_zscore_cfu","-UseZscoreCfu")):
        if launch.get(field):command.append(flag)
    archives.append(dict(folder=record["folder"],sha256=hashlib.sha256(archive.read_bytes()).hexdigest(),
                         files=digests,reproduction_command=command,
                         command_origin="Reconstructed from recorded effective launch parameters"))
(folder/"source_archives.json").write_text(json.dumps(archives,indent=2))
snapshot=folder/"harness.zip"
with zipfile.ZipFile(snapshot,"w",zipfile.ZIP_DEFLATED) as stream:
    for p in HERE.iterdir():
        if p.is_file() and (p.suffix in (".py",".ps1",".tcl",".vhd",".sv",".txt",".md") or p.name==".gitignore"):
            stream.write(p,p.name)
print("SOURCES_ARCHIVED",folder,len(archives))
