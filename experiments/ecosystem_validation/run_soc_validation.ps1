[CmdletBinding()]
param(
    [string]$OutputDir,
    [string]$Runtime = '3ms',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$id = [guid]::NewGuid().ToString('N').Substring(0, 10)
$work = Join-Path ([IO.Path]::GetTempPath()) "xlr8ml-soc-val-$id"
New-Item -ItemType Directory -Path $work | Out-Null
if (-not $OutputDir) {
    $OutputDir = Join-Path $PSScriptRoot "results/soc-validation"
}
New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null
$OutputDir = (Resolve-Path -LiteralPath $OutputDir).Path
Write-Output "Work in $work"
Write-Output "Results in $OutputDir"

# 1. Regenerate external Python golden oracle before building firmware
& python -B (Join-Path $PSScriptRoot 'generate_oracle.py')
if ($LASTEXITCODE -ne 0) { throw 'Oracle generation failed.' }

$fwInc = (Join-Path $PSScriptRoot 'firmware') -replace '\\', '/'
$options = @('ROM_KIB=64', 'RAM_KIB=64', 'EFFORT=-O3', "CFLAGS=-I$fwInc")
& (Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1') -WorkDir $work `
    -Source (Join-Path $PSScriptRoot 'firmware/soc_val_main.c') -VitisRoot $VitisRoot `
    -SimUart 1 -BuildOptions $options

Copy-Item -LiteralPath (Join-Path $work 'firmware/main.elf') -Destination $OutputDir -Force
Copy-Item -LiteralPath (Join-Path $work 'firmware/compiler.txt') -Destination $OutputDir -Force

$rtl = Join-Path $work 'neorv32/rtl'
Copy-Item -LiteralPath (Join-Path $repo 'experiments/vww_axi/rtl/neorv32_cpu_alu_cfu.vhd') `
    -Destination (Join-Path $rtl 'core/neorv32_cpu_alu_cfu.vhd') -Force

$top = Join-Path $work 'xlr8ml_nexys_top.vhd'
& python -E -B (Join-Path $repo 'experiments/afib_vec_transport/prepare-scratchpad.py') `
    $rtl (Join-Path $repo 'experiments/afib_timing_closure/xlr8ml_nexys_top.vhd') $top
if ($LASTEXITCODE -ne 0) { throw 'Could not stage scratchpad SoC.' }

$log = Join-Path $work 'vivado.log'
Push-Location -LiteralPath $work
try {
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'build_soc_val.tcl') -tclargs $Runtime
    $vivadoExit = $LASTEXITCODE
} finally {
    Pop-Location
}
if (Test-Path -LiteralPath $log) {
    Copy-Item -LiteralPath $log -Destination (Join-Path $OutputDir 'simulation.log') -Force
}
if ($vivadoExit -ne 0) { throw "Vivado failed. Check $OutputDir/simulation.log" }

$oracleJson = Join-Path $PSScriptRoot 'results/soc-validation/oracle_expected.json'
& python -B (Join-Path $PSScriptRoot 'validate_soc.py') (Join-Path $OutputDir 'simulation.log') $oracleJson
if ($LASTEXITCODE -ne 0) { throw "Validation failed. Check $OutputDir/simulation.log" }

$commit = & git -C $repo rev-parse HEAD
@(
    "commit=$commit"
    "runtime=$Runtime"
    "clock_hz=100000000"
    "march=rv32im_zicsr_zifencei"
    "mabi=ilp32"
    "effort=-O3"
    "soc_rtl=experiments/afib_real_e2e/xlr8ml_axi_conv1d_target.vhd"
    "top_rtl=experiments/afib_timing_closure/xlr8ml_nexys_top.vhd"
    "cfu_en=true"
    "oracle=generate_oracle.py"
) | Set-Content -LiteralPath (Join-Path $OutputDir 'manifest.txt') -Encoding ascii
