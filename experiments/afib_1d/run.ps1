param(
    [string]$ProjectRoot = (Join-Path $PSScriptRoot '../..'),
    [string]$Image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat'
)

$ErrorActionPreference = 'Stop'
$project = (Resolve-Path -LiteralPath $ProjectRoot).Path
$vendor = Join-Path $project 'vendor'
$runner = Join-Path $project 'experiments/axi_gemm'
$stage = Join-Path ([IO.Path]::GetTempPath()) ('afib-1d-' + [guid]::NewGuid().ToString('N').Substring(0,8))
$fw = Join-Path $stage 'firmware'
$sim = Join-Path $stage 'sim'
New-Item -ItemType Directory -Path $fw, $sim | Out-Null
Write-Output "AFib 1D staging in $stage"

& docker run --rm --pull=never --network none `
    --mount "type=bind,source=$PSScriptRoot,target=/experiment,readonly" `
    --mount "type=bind,source=$runner,target=/runner,readonly" `
    --mount "type=bind,source=$vendor,target=/vendor,readonly" `
    --mount "type=bind,source=$fw,target=/out" `
    --entrypoint /bin/bash $Image -lc 'bash /experiment/build.sh'
if ($LASTEXITCODE -ne 0) { throw 'Firmware build failed.' }

& tar.exe -xzf (Join-Path $vendor 'neorv32-6232d44c.tar.gz') -C $sim
if ($LASTEXITCODE -ne 0) { throw 'NEORV32 extraction failed.' }
$neo = Join-Path $sim 'neorv32'
Copy-Item -LiteralPath (Join-Path $fw 'neorv32_imem_image.vhd') -Destination (Join-Path $neo 'rtl/core')
& python (Join-Path $PSScriptRoot 'prepare_axi.py') $project $neo
if ($LASTEXITCODE -ne 0) { throw 'AXI setup failed.' }

Push-Location -LiteralPath $sim
try {
    $rtl = Join-Path $PSScriptRoot 'conv1d_sliding_tile.sv'
    & $Vivado -mode batch -nojournal -log simulation.log -source (Join-Path $runner 'run_xsim.tcl') -tclargs $neo $rtl 150ms
    if ($LASTEXITCODE -ne 0) { throw 'XSim failed.' }
} finally {
    Pop-Location
}

& python (Join-Path $PSScriptRoot 'validate.py') (Join-Path $sim 'simulation.log') --output $stage
if ($LASTEXITCODE -ne 0) { throw 'Validation failed.' }
Write-Output "AFib 1D results in $stage"
