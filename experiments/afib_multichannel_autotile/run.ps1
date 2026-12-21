[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('cnn1_reg', 'har_at', 'cnn4_at', 'impl_unified')][string]$Target,
    [string]$Runtime = '20ms',
    [switch]$UseZscoreCfu,
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$id = [guid]::NewGuid().ToString('N').Substring(0, 8)
$work = Join-Path ([IO.Path]::GetTempPath()) "afib-mc-$Target-$id"
New-Item -ItemType Directory -Path $work | Out-Null
$outDir = Join-Path $PSScriptRoot "results/$Target"
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$outDir = (Resolve-Path -LiteralPath $outDir).Path

$isSim = ($Target -ne 'impl_unified')
$romKib = 64
$cflags = ''
$src = ''
if ($Target -eq 'cnn1_reg' -or $Target -eq 'impl_unified') {
    $src = Join-Path $repo 'experiments/afib_real_e2e/firmware/main.c'
    $fwInc = (Join-Path $repo 'experiments/afib_real_e2e/firmware') -replace '\\', '/'
    $cflags = "-DAFIB_SCRATCHPAD=1 -DAFIB_HIGH_UTIL=1 -DAFIB_DENSE_CFU=1 -I$fwInc"
} elseif ($Target -eq 'har_at') {
    $src = Join-Path $PSScriptRoot 'firmware/har_autotile_main.c'
    $fwInc = (Join-Path $repo 'experiments/har_1d_cnn/firmware') -replace '\\', '/'
    $cflags = "-DAFIB_SCRATCHPAD=1 -I$fwInc"
} elseif ($Target -eq 'cnn4_at') {
    $src = Join-Path $PSScriptRoot 'firmware/cnn4_autotile_main.c'
    $fwInc = (Join-Path $PSScriptRoot 'firmware') -replace '\\', '/'
    $cflags = "-DAFIB_SCRATCHPAD=1 -I$fwInc"
}

$options = @("ROM_KIB=$romKib", 'AFIB_LANES=32', 'AFIB_OUT_CH=2', 'AFIB_VEC_ACCEL=2', "CFLAGS=$cflags")
& (Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1') -WorkDir $work `
    -Source $src -VitisRoot $VitisRoot -SimUart ([int]$isSim) -BuildOptions $options

$sizeExe = Join-Path $VitisRoot 'gnu/riscv/nt/riscv64-unknown-elf/bin/riscv64-unknown-elf-size.exe'
& $sizeExe (Join-Path $work 'firmware/main.elf') | Tee-Object -FilePath (Join-Path $outDir 'firmware-size.txt')

$rtl = Join-Path $work 'neorv32/rtl'
if ($UseZscoreCfu -or $Target -eq 'impl_unified') {
    Copy-Item -LiteralPath (Join-Path $repo 'experiments/afib_zscore_opt/neorv32_cpu_alu_cfu_zscore.vhd') `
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
$mode = if ($isSim) { 'sim' } else { 'impl' }
$repMs = [int]($Runtime -replace 'ms$', '') - 1
Push-Location -LiteralPath $work
try {
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'build.tcl') `
        -tclargs $mode $Runtime $repMs
    $rc = $LASTEXITCODE
} finally { Pop-Location }

$logName = if ($isSim) { 'simulation.log' } else { 'implementation.log' }
if (Test-Path $log) { Copy-Item -LiteralPath $log -Destination (Join-Path $outDir $logName) -Force }
Get-ChildItem -LiteralPath $work -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Extension -in '.rpt', '.txt' } |
    Copy-Item -Destination $outDir -Force
if ($rc -ne 0) { throw "Vivado failed ($rc). Check $outDir/$logName" }
Write-Output "SUCCESS: $Target -> $outDir"
