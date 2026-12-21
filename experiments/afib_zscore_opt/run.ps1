[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('Z1_sw_opt', 'Z2_xcfu')][string]$Variant,
    [Parameter(Mandatory)][ValidateSet('sim', 'impl')][string]$Stage,
    [string]$Runtime = '10ms',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$id = [guid]::NewGuid().ToString('N').Substring(0, 8)
$work = Join-Path ([IO.Path]::GetTempPath()) "afib-zscore-$Variant-$Stage-$id"
New-Item -ItemType Directory -Path $work | Out-Null
$outDir = Join-Path $PSScriptRoot "results/${Variant}_${Stage}"
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$outDir = (Resolve-Path -LiteralPath $outDir).Path

$isSim = ($Stage -eq 'sim')
$fwInc = (Join-Path $repo 'experiments/afib_real_e2e/firmware') -replace '\\', '/'
$modeFlag = if ($Variant -eq 'Z2_xcfu') { '-DZSCORE_MODE_XCFU=1' } else { '-DZSCORE_MODE_SW_OPT=1' }
$cflags = "$modeFlag -I$fwInc"
$options = @('ROM_KIB=64', 'AFIB_LANES=32', 'AFIB_OUT_CH=2', 'AFIB_VEC_ACCEL=2', "CFLAGS=$cflags")
& (Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1') -WorkDir $work `
    -Source (Join-Path $PSScriptRoot 'firmware/main.c') -VitisRoot $VitisRoot `
    -SimUart ([int]$isSim) -BuildOptions $options

$sizeExe = Join-Path $VitisRoot 'gnu/riscv/nt/riscv64-unknown-elf/bin/riscv64-unknown-elf-size.exe'
& $sizeExe (Join-Path $work 'firmware/main.elf') | Tee-Object -FilePath (Join-Path $outDir 'firmware-size.txt')

$rtl = Join-Path $work 'neorv32/rtl'
if ($Variant -eq 'Z2_xcfu') {
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'neorv32_cpu_alu_cfu_zscore.vhd') `
        -Destination (Join-Path $rtl 'core/neorv32_cpu_alu_cfu.vhd') -Force
} else {
    Copy-Item -LiteralPath (Join-Path $repo 'experiments/vww_axi/rtl/neorv32_cpu_alu_cfu.vhd') `
        -Destination (Join-Path $rtl 'core/neorv32_cpu_alu_cfu.vhd') -Force
}

$top = Join-Path $work 'xlr8ml_nexys_top.vhd'
& python -E -B (Join-Path $repo 'experiments/afib_vec_transport/prepare-scratchpad.py') `
    $rtl (Join-Path $repo 'experiments/afib_timing_closure/xlr8ml_nexys_top.vhd') $top
if ($LASTEXITCODE -ne 0) { throw 'Could not stage scratchpad SoC.' }

$log = Join-Path $work 'vivado.log'
$repMs = [int]($Runtime -replace 'ms$', '') - 1
Push-Location -LiteralPath $work
try {
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'build.tcl') `
        -tclargs $Stage $Runtime $repMs
    $rc = $LASTEXITCODE
} finally { Pop-Location }

$logName = if ($isSim) { 'simulation.log' } else { 'implementation.log' }
if (Test-Path $log) { Copy-Item -LiteralPath $log -Destination (Join-Path $outDir $logName) -Force }
Get-ChildItem -LiteralPath $work -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Extension -in '.rpt', '.txt' } |
    Copy-Item -Destination $outDir -Force
if ($rc -ne 0) { throw "Vivado failed ($rc). Check $outDir/$logName" }
Write-Output "SUCCESS: $Variant $Stage -> $outDir"
