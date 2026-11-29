param(
    [string]$ProjectRoot = (Join-Path $PSScriptRoot '../..'),
    [string]$Image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat'
)

$ErrorActionPreference = 'Stop'
$project = (Resolve-Path -LiteralPath $ProjectRoot).Path
$vendor = Join-Path $project 'vendor'
$runner = Join-Path $project 'experiments/axi_gemm'
$leaf = 'conv-dataflows-axi-' + [guid]::NewGuid().ToString('N').Substring(0, 8)
$stage = Join-Path ([IO.Path]::GetTempPath()) $leaf
$firmware = Join-Path $stage 'firmware'
New-Item -ItemType Directory -Path $firmware | Out-Null
Write-Output "AXI evidence directory $stage"

$dockerArgs = @(
    'run', '--rm', '--pull=never', '--network', 'none',
    '--mount', "type=bind,source=$PSScriptRoot,target=/experiment,readonly",
    '--mount', "type=bind,source=$runner,target=/runner,readonly",
    '--mount', "type=bind,source=$vendor,target=/vendor,readonly",
    '--mount', "type=bind,source=$firmware,target=/out",
    '--env', "XLR8ML_DOCKER_IMAGE=$Image",
    '--env', 'XLR8ML_GCC_EFFORT=-O3',
    '--entrypoint', '/bin/bash', $Image, '-lc', 'bash /runner/build_firmware.sh'
)
& docker @dockerArgs
if ($LASTEXITCODE -ne 0) { throw 'Firmware compilation failed.' }

$names = @('os', 'ws', 'rs')
for ($flow = 0; $flow -lt $names.Count; $flow++) {
    $work = Join-Path $stage $names[$flow]
    New-Item -ItemType Directory -Path $work | Out-Null
    & tar.exe -xzf (Join-Path $vendor 'neorv32-6232d44c.tar.gz') -C $work
    if ($LASTEXITCODE -ne 0) { throw 'NEORV32 extraction failed.' }
    $neo = Join-Path $work 'neorv32'
    & python (Join-Path $PSScriptRoot 'prepare_axi.py') $project $stage $neo $flow
    if ($LASTEXITCODE -ne 0) { throw 'AXI setup failed.' }

    Push-Location -LiteralPath $work
    try {
        $rtl = Join-Path $PSScriptRoot 'conv_dataflow_tile.sv'
        & $Vivado -mode batch -nojournal -log simulation.log -source (Join-Path $runner 'run_xsim.tcl') -tclargs $neo $rtl 10ms
        if ($LASTEXITCODE -ne 0) { throw "XSim failed for $($names[$flow])." }
    } finally {
        Pop-Location
    }
}

& python (Join-Path $PSScriptRoot 'summarize.py') $stage --axi
if ($LASTEXITCODE -ne 0) { throw 'AXI comparison validation failed.' }
Write-Output "AXI results in $stage"
