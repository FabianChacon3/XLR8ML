[CmdletBinding()]
param(
    [switch]$Simulate,
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$id = [guid]::NewGuid().ToString('N').Substring(0, 10)
$work = Join-Path ([IO.Path]::GetTempPath()) "afib-scratchpad-$id"
New-Item -ItemType Directory -Path $work | Out-Null
Write-Output "Work and results in $work"

$options = @('ROM_KIB=64', 'AFIB_LANES=32', 'AFIB_OUT_CH=2',
    'AFIB_VEC_ACCEL=1', 'CFLAGS=-DAFIB_SCRATCHPAD=1')
& (Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1') -WorkDir $work `
    -Source (Join-Path $PSScriptRoot 'firmware/main.c') -VitisRoot $VitisRoot `
    -SimUart ([int]$Simulate.IsPresent) -BuildOptions $options

$top = Join-Path $work 'xlr8ml_nexys_top.vhd'
$rtl = Join-Path $work 'neorv32/rtl'
& python -E -B (Join-Path $PSScriptRoot 'prepare-scratchpad.py') $rtl (Join-Path $PSScriptRoot 'xlr8ml_nexys_top.vhd') $top
if ($LASTEXITCODE -ne 0) { throw 'Could not stage the scratchpad SoC.' }

$log = Join-Path $work 'vivado.log'
$mode = if ($Simulate) { 'sim' } else { 'implement' }
Push-Location -LiteralPath $work
try {
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'build.tcl') -tclargs $mode
    if ($LASTEXITCODE -ne 0) { throw "Vivado failed. Check $log" }
} finally {
    Pop-Location
}
if ($Simulate) {
    & python -B (Join-Path $repo 'experiments/afib_1d/validate_e2e.py') $log
    if ($LASTEXITCODE -ne 0) { throw "CNN1 oracle validation failed. Check $log" }
}
