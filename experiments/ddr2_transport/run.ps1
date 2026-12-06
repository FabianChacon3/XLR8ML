[CmdletBinding()]
param(
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$Image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c',
    [string]$VitisRoot,
    [string]$MigPreset,
    [switch]$FullSweep
)

$ErrorActionPreference = 'Stop'
$project = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$runner = Join-Path $project 'experiments/axi_gemm'
$vendor = Join-Path $project 'vendor'
$archive = Join-Path $vendor 'neorv32-6232d44c.tar.gz'
$runId = [guid]::NewGuid().ToString('N').Substring(0, 10)
$scratch = Join-Path ([IO.Path]::GetTempPath()) "ddr2-$runId"
$build = Join-Path $scratch 'firmware'
New-Item -ItemType Directory -Path $build -Force | Out-Null
Write-Output "Work and diagnostics in $scratch"

$boardRevision = 'd8d43ed9f3f7e367ee3de82782ed601d88305677'
$presetSha = 'B3BD26E09A9DFCB47DE33FE70343C42B5EF7600849AC759C41CA3C1578707770'
$original = Join-Path $scratch 'digilent-mig.prj'
if ($MigPreset) {
    Copy-Item -LiteralPath $MigPreset -Destination $original
} else {
    $path = 'new/board_files/nexys-a7-100t/D.0/1.3/mig.prj'
    Invoke-WebRequest -UseBasicParsing -Uri "https://raw.githubusercontent.com/Digilent/vivado-boards/$boardRevision/$path" -OutFile $original
}
if ((Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash -ne $presetSha) {
    throw 'The Digilent preset does not match the pinned revision and byte hash.'
}
$xml = [xml](Get-Content -LiteralPath $original -Raw)
$xml.Project.ModuleName = 'ddr2_mig'
$xml.Project.Controller.AXIParameters.C0_S_AXI_DATA_WIDTH = '32'
$preset = Join-Path $scratch 'ddr2-mig.prj'
$xml.Save($preset)

& tar.exe -xzf $archive -C $scratch
if ($LASTEXITCODE -ne 0) { throw 'Could not extract the pinned NEORV32 tree.' }
$neo = Join-Path $scratch 'neorv32'
$imem = Join-Path $build 'neorv32_imem_image.vhd'
$flags = if ($FullSweep) { '-DXLR8ML_DDR2_FULL_SWEEP=1' } else { '' }
$runtime = if ($FullSweep) { '41ms' } else { '2ms' }

if ($VitisRoot) {
    $gcc = Join-Path $VitisRoot 'gnu/riscv/nt/riscv64-unknown-elf'
    $mingw = Join-Path $VitisRoot 'tps/mingw/10.0.0/win64.o/nt/bin'
    $gitRoot = Split-Path -Parent (Split-Path -Parent (Get-Command git.exe).Source)
    $gitBin = Join-Path $gitRoot 'usr/bin'
    $bash = (Join-Path $gitBin 'bash.exe').Replace('\', '/')
    $lib = (Join-Path $gcc 'riscv32-xilinx-elf/usr/lib/rv32im/ilp32').Replace('\', '/')
    $makefile = Join-Path $build 'Makefile'
    Copy-Item -LiteralPath (Join-Path $runner 'firmware/Makefile'), (Join-Path $runner 'firmware/dma_poll.h'),
        (Join-Path $PSScriptRoot 'firmware/main.c') -Destination $build
    # MinGW make treats .s and .S as the same suffix on Windows. Bind crt0 explicitly.
    @'

build/crt0.S.o: ../neorv32/sw/common/crt0.S | build
	$(CC) -c $(NEO_ASFLAGS) -I $(NEORV32_INC_PATH) $< -o $@
'@ | Add-Content -LiteralPath $makefile -Encoding ascii
    $priorPath = $env:PATH
    $env:PATH = "$(Join-Path $gcc 'bin');$mingw;$gitBin;$priorPath"
    try {
        & (Join-Path $mingw 'mingw32-make.exe') -C $build PLATFORM=windows "SHELL=$bash" `
            "USER_LIBS=-L$lib" "CFLAGS=$flags" SIM_UART=1 EFFORT=-O3 ROM_KIB=16 RAM_KIB=64 install asm
        if ($LASTEXITCODE -ne 0) { throw 'Vitis GCC firmware build failed.' }
        @('toolchain=Vitis Windows', 'gcc_effort=-O3', 'rom_kib=16', 'ram_kib=64') +
            (& (Join-Path $gcc 'bin/riscv64-unknown-elf-gcc.exe') --version) +
            (& (Join-Path $gcc 'bin/riscv64-unknown-elf-size.exe') (Join-Path $build 'main.elf')) |
            Set-Content -LiteralPath (Join-Path $build 'compiler.txt') -Encoding utf8
    } finally {
        $env:PATH = $priorPath
    }
} else {
    $docker = @('run', '--rm', '--pull=never', '--network', 'none',
        '--mount', "type=bind,source=$PSScriptRoot,target=/experiment,readonly",
        '--mount', "type=bind,source=$runner,target=/runner,readonly",
        '--mount', "type=bind,source=$vendor,target=/vendor,readonly",
        '--mount', "type=bind,source=$build,target=/out",
        '--env', "CFLAGS=$flags", '--env', 'RAM_KIB=64', '--env', 'XLR8ML_GCC_EFFORT=-O3',
        '--env', "XLR8ML_DOCKER_IMAGE=$Image",
        '--entrypoint', '/bin/bash', $Image, '/runner/build_firmware.sh')
    & docker @docker
    if ($LASTEXITCODE -ne 0) { throw 'Docker firmware build failed. Use -VitisRoot for the local Vitis toolchain.' }
}
Add-Content -LiteralPath (Join-Path $build 'compiler.txt') -Value "full_sweep=$($FullSweep.IsPresent)" -Encoding utf8

$log = Join-Path $scratch 'simulation.log'
Push-Location -LiteralPath $scratch
try {
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'run_xsim.tcl') -tclargs $neo $imem $preset $runtime
    if ($LASTEXITCODE -ne 0) { throw 'Vivado XSim failed.' }
} finally {
    Pop-Location
}
$validatorArgs = @($scratch)
if ($FullSweep) { $validatorArgs += '--full-sweep' }
& python -B (Join-Path $PSScriptRoot 'summarize.py') @validatorArgs
if ($LASTEXITCODE -ne 0) { throw 'DDR2 transport validation failed.' }

$result = Join-Path $PSScriptRoot "results/xsim-ddr2-$runId"
New-Item -ItemType Directory -Path $result -Force | Out-Null
Copy-Item -LiteralPath $log, (Join-Path $scratch 'raw.csv'), (Join-Path $scratch 'summary.csv'),
    (Join-Path $build 'compiler.txt') -Destination $result
$inputs = @($archive, $original, $preset, $imem, (Join-Path $runner 'firmware/Makefile'),
    (Join-Path $runner 'firmware/dma_poll.h'), (Join-Path $PSScriptRoot 'firmware/main.c'))
$inputs += (Get-ChildItem -LiteralPath $PSScriptRoot -File | Where-Object { $_.Extension -ne '.md' }).FullName
$hashes = Get-FileHash -LiteralPath $inputs -Algorithm SHA256 | ForEach-Object {
    '{0}  {1}' -f $_.Hash.ToLowerInvariant(), (Split-Path -Leaf $_.Path)
}
$hashes | Set-Content -LiteralPath (Join-Path $result 'inputs.sha256') -Encoding ascii
Write-Output "Verified results in $result"
