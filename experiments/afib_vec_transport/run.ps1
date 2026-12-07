[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('cpu', 'mmio', 'dmem')][string]$Variant,
    [ValidateSet('CNN1', 'CNN4')][string]$Workload = 'CNN1',
    [switch]$Simulate,
    [switch]$Lint,
    [string]$OutputDir,
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$id = [guid]::NewGuid().ToString('N').Substring(0, 10)
$work = Join-Path ([IO.Path]::GetTempPath()) "afib-vec-$Variant-$id"
New-Item -ItemType Directory -Path $work | Out-Null
if (-not $OutputDir) {
    $OutputDir = Join-Path $PSScriptRoot "results/$Variant-$Workload-$id"
}
New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null
$OutputDir = (Resolve-Path -LiteralPath $OutputDir).Path
Write-Output "Work in $work"
Write-Output "Results in $OutputDir"

$vecAccel = switch ($Variant) { 'dmem' { 2 } 'mmio' { 1 } default { 0 } }
$cflags = '-DAFIB_SCRATCHPAD=1 -DAFIB_VERIFY_ALT=1'
if ($Workload -eq 'CNN4') { $cflags += ' -DAFIB_CNN4_ONLY=1' }
$options = @('ROM_KIB=64', 'AFIB_LANES=32', 'AFIB_OUT_CH=2',
    "AFIB_VEC_ACCEL=$vecAccel", "CFLAGS=$cflags")
& (Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1') -WorkDir $work `
    -Source (Join-Path $PSScriptRoot 'firmware/main.c') -VitisRoot $VitisRoot `
    -SimUart ([int]$Simulate.IsPresent) -BuildOptions $options

$objdump = Join-Path $VitisRoot 'gnu/riscv/nt/riscv64-unknown-elf/bin/riscv64-unknown-elf-objdump.exe'
& $objdump -d -S (Join-Path $work 'firmware/main.elf') |
    Set-Content -LiteralPath (Join-Path $OutputDir 'main.asm') -Encoding ascii
Copy-Item -LiteralPath (Join-Path $work 'firmware/main.elf') -Destination $OutputDir
Copy-Item -LiteralPath (Join-Path $work 'firmware/compiler.txt') -Destination $OutputDir

$top = Join-Path $work 'xlr8ml_nexys_top.vhd'
$rtl = Join-Path $work 'neorv32/rtl'
& python -E -B (Join-Path $PSScriptRoot 'prepare-scratchpad.py') $rtl (Join-Path $PSScriptRoot 'xlr8ml_nexys_top.vhd') $top
if ($LASTEXITCODE -ne 0) { throw 'Could not stage the scratchpad SoC.' }

$log = Join-Path $work 'vivado.log'
$mode = if ($Lint) { 'lint' } elseif ($Simulate) { 'sim' } else { 'implement' }
$runtime = if ($Workload -eq 'CNN4') { '10ms' } else { '115ms' }
Push-Location -LiteralPath $work
try {
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'build.tcl') -tclargs $mode $runtime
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
    & python -B (Join-Path $PSScriptRoot 'validate.py') (Join-Path $OutputDir $logName) --variant $Variant --workload $Workload
    if ($LASTEXITCODE -ne 0) { throw "CNN1 validation failed. Check $OutputDir/$logName" }
}
if ($Lint) {
    $lintParser = 'C:\Users\Fabia\.claude\skills\vivado-rtl-lint\parse_lint_report.py'
    $lintRpt = Join-Path $OutputDir 'lint.rpt'
    if ((Test-Path -LiteralPath $lintParser) -and (Test-Path -LiteralPath $lintRpt)) {
        & python -B $lintParser $lintRpt | Set-Content -LiteralPath (Join-Path $OutputDir 'lint-summary.txt') -Encoding utf8
    }
}

$commit = & git -C $repo rev-parse HEAD
$status = (& git -C $repo status --porcelain) -join "`n"
$seed = if ($Workload -eq 'CNN4') { '0x73000004' } else { '0x20261201' }
@(
    "commit=$commit"
    "variant=$Variant"
    "workload=$Workload"
    "mode=$mode"
    "clock_hz=100000000"
    "seed=$seed"
    "vivado=$Vivado"
    "vitis_root=$VitisRoot"
    "work=$work"
    "cflags=-O3 $cflags"
    "git_status=$status"
) | Set-Content -LiteralPath (Join-Path $OutputDir 'manifest.txt') -Encoding ascii
