[CmdletBinding()]
param(
    [string]$OutputDir,
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2',
    [int]$RuntimeMs = 35
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$id = [guid]::NewGuid().ToString('N').Substring(0, 10)
$work = Join-Path ([IO.Path]::GetTempPath()) "har-1d-cnn-$id"
New-Item -ItemType Directory -Path $work | Out-Null
if (-not $OutputDir) {
    $OutputDir = Join-Path $PSScriptRoot 'results/sim'
}
New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null
$OutputDir = (Resolve-Path -LiteralPath $OutputDir).Path
Write-Output "Work in $work"
Write-Output "Results in $OutputDir"

$fwInc = ((Join-Path $PSScriptRoot 'firmware') -replace '\\', '/')
$cflags = "CFLAGS=-DAFIB_DENSE_CFU=1 -I$fwInc"
$options = @('ROM_KIB=64', 'AFIB_LANES=32', 'AFIB_OUT_CH=2', 'AFIB_VEC_ACCEL=1', $cflags)
& (Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1') -WorkDir $work `
    -Source (Join-Path $PSScriptRoot 'firmware/main.c') -VitisRoot $VitisRoot `
    -SimUart 1 -BuildOptions $options

$rtl = Join-Path $work 'neorv32/rtl'
$cfuRtl = Join-Path $repo 'experiments/vww_axi/rtl/neorv32_cpu_alu_cfu.vhd'
Copy-Item -LiteralPath $cfuRtl -Destination (Join-Path $rtl 'core/neorv32_cpu_alu_cfu.vhd') -Force

$log = Join-Path $work 'vivado.log'
Push-Location -LiteralPath $work
try {
    $reportMs = $RuntimeMs - 1
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'build.tcl') -tclargs "${RuntimeMs}ms" "$reportMs"
    $vivadoExit = $LASTEXITCODE
} finally {
    Pop-Location
}
if (Test-Path -LiteralPath $log) {
    Copy-Item -LiteralPath $log -Destination (Join-Path $OutputDir 'simulation.log') -Force
}
if ($vivadoExit -ne 0) { throw "Vivado failed. Check $OutputDir/simulation.log" }
Write-Output "SUCCESS: XSim completed in $OutputDir/simulation.log"
