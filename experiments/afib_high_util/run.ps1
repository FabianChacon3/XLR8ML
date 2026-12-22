[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('high_util', 'high_util_cfu')][string]$Variant,
    [switch]$Simulate,
    [switch]$Lint,
    [string]$OutputDir,
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$id = [guid]::NewGuid().ToString('N').Substring(0, 10)
$work = Join-Path ([IO.Path]::GetTempPath()) "afib-high-util-$Variant-$id"
New-Item -ItemType Directory -Path $work | Out-Null
if (-not $OutputDir) {
    $OutputDir = Join-Path $PSScriptRoot "results/$Variant-$id"
}
New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null
$OutputDir = (Resolve-Path -LiteralPath $OutputDir).Path
Write-Output "Work in $work"
Write-Output "Results in $OutputDir"

$cfuEn = if ($Variant -eq 'high_util_cfu') { 'true' } else { 'false' }
$cflags = '-DAFIB_SCRATCHPAD=1 -DAFIB_MINIMAL_BENCH=1 -DAFIB_AUTOTILE=1 -DAFIB_HIGH_UTIL=1'
if ($Variant -eq 'high_util_cfu') {
    $cflags += ' -DAFIB_DENSE_CFU=1'
}
$options = @('ROM_KIB=64', 'AFIB_LANES=32', 'AFIB_OUT_CH=2', 'AFIB_VEC_ACCEL=2', "CFLAGS=$cflags")
& (Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1') -WorkDir $work `
    -Source (Join-Path $PSScriptRoot 'firmware/main.c') -VitisRoot $VitisRoot `
    -SimUart ([int]$Simulate.IsPresent) -BuildOptions $options

$objdump = Join-Path $VitisRoot 'gnu/riscv/nt/riscv64-unknown-elf/bin/riscv64-unknown-elf-objdump.exe'
& $objdump -d -S (Join-Path $work 'firmware/main.elf') |
    Set-Content -LiteralPath (Join-Path $OutputDir 'main.asm') -Encoding ascii
Copy-Item -LiteralPath (Join-Path $work 'firmware/main.elf') -Destination $OutputDir
Copy-Item -LiteralPath (Join-Path $work 'firmware/compiler.txt') -Destination $OutputDir

$rtl = Join-Path $work 'neorv32/rtl'
if ($Variant -eq 'high_util_cfu') {
    $cfuRtl = Join-Path $repo 'experiments/vww_axi/rtl/neorv32_cpu_alu_cfu.vhd'
    Copy-Item -LiteralPath $cfuRtl -Destination (Join-Path $rtl 'core/neorv32_cpu_alu_cfu.vhd') -Force
}

$top = Join-Path $work 'xlr8ml_nexys_top.vhd'
& python -E -B (Join-Path $repo 'experiments/afib_vec_transport/prepare-scratchpad.py') `
    $rtl (Join-Path $PSScriptRoot 'xlr8ml_nexys_top.vhd') $top
if ($LASTEXITCODE -ne 0) { throw 'Could not stage the scratchpad SoC.' }

$log = Join-Path $work 'vivado.log'
$mode = if ($Lint) { 'lint' } elseif ($Simulate) { 'sim' } else { 'implement' }
$runtime = '8ms'
$reportMs = 7
Push-Location -LiteralPath $work
try {
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'build.tcl') `
        -tclargs $mode $runtime $reportMs $cfuEn
    $vivadoExit = $LASTEXITCODE
} finally {
    Pop-Location
}
$logName = if ($Lint) { 'lint.log' } elseif ($Simulate) { 'simulation.log' } else { 'implementation.log' }
if (Test-Path -LiteralPath $log) {
    Copy-Item -LiteralPath $log -Destination (Join-Path $OutputDir $logName) -Force
}
Get-ChildItem -LiteralPath $work -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Extension -in '.rpt', '.bit', '.txt', '.json' } |
    Copy-Item -Destination $OutputDir -Force
if ($vivadoExit -ne 0) { throw "Vivado failed. Check $OutputDir/$logName" }
if ($Simulate) {
    & python -B (Join-Path $PSScriptRoot 'validate.py') (Join-Path $OutputDir $logName) --variant $Variant
    if ($LASTEXITCODE -ne 0) { throw "Validation failed. Check $OutputDir/$logName" }
}
if ($Lint) {
    $lintParser = if ($env:XLR8ML_LINT_PARSER) { $env:XLR8ML_LINT_PARSER } else { Join-Path $HOME '.claude\skills\vivado-rtl-lint\parse_lint_report.py' }
    $lintRpt = Join-Path $OutputDir 'lint.rpt'
    if ((Test-Path -LiteralPath $lintParser) -and (Test-Path -LiteralPath $lintRpt)) {
        & python -B $lintParser $lintRpt | Set-Content -LiteralPath (Join-Path $OutputDir 'lint-summary.txt') -Encoding utf8
    }
}

$commit = & git -C $repo rev-parse HEAD
$status = (& git -C $repo status --porcelain) -join "`n"
@(
    "commit=$commit"
    "variant=$Variant"
    "autotile=true"
    "high_util=true"
    "cfu_en=$cfuEn"
    "mode=$mode"
    "runtime=$runtime"
    "report_ms=$reportMs"
    "clock_hz=100000000"
    "seed=0x20261201"
    "vivado=$Vivado"
    "vitis_root=$VitisRoot"
    "work=$work"
    "cflags=-O3 $cflags"
    "git_status=$status"
) | Set-Content -LiteralPath (Join-Path $OutputDir 'manifest.txt') -Encoding ascii
