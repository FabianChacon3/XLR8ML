[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('sim', 'impl_power')][string]$Stage,
    [string]$OutputDir,
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$id = [guid]::NewGuid().ToString('N').Substring(0, 10)
$work = Join-Path ([IO.Path]::GetTempPath()) "afib-real-e2e-$Stage-$id"
New-Item -ItemType Directory -Path $work | Out-Null
if (-not $OutputDir) {
    $OutputDir = Join-Path $PSScriptRoot "results/$Stage"
}
New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null
$OutputDir = (Resolve-Path -LiteralPath $OutputDir).Path
Write-Output "Work in $work"
Write-Output "Results in $OutputDir"

$isSim = ($Stage -eq 'sim')
$fwInc = (Join-Path $PSScriptRoot 'firmware') -replace '\\', '/'
$cflags = "-DAFIB_SCRATCHPAD=1 -DAFIB_HIGH_UTIL=1 -DAFIB_DENSE_CFU=1 -I$fwInc"
$options = @('ROM_KIB=64', 'AFIB_LANES=32', 'AFIB_OUT_CH=2', 'AFIB_VEC_ACCEL=2', "CFLAGS=$cflags")
& (Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1') -WorkDir $work `
    -Source (Join-Path $PSScriptRoot 'firmware/main.c') -VitisRoot $VitisRoot `
    -SimUart ([int]$isSim) -BuildOptions $options

# Verificar tamano de seccion IMEM/DMEM
$sizeExe = Join-Path $VitisRoot 'gnu/riscv/nt/riscv64-unknown-elf/bin/riscv64-unknown-elf-size.exe'
$elf = Join-Path $work 'firmware/main.elf'
& $sizeExe $elf | Tee-Object -FilePath (Join-Path $OutputDir 'firmware-size.txt')

Copy-Item -LiteralPath $elf -Destination $OutputDir -Force
Copy-Item -LiteralPath (Join-Path $work 'firmware/compiler.txt') -Destination $OutputDir -Force

$rtl = Join-Path $work 'neorv32/rtl'
$cfuRtl = Join-Path $repo 'experiments/vww_axi/rtl/neorv32_cpu_alu_cfu.vhd'
Copy-Item -LiteralPath $cfuRtl -Destination (Join-Path $rtl 'core/neorv32_cpu_alu_cfu.vhd') -Force

$top = Join-Path $work 'xlr8ml_nexys_top.vhd'
& python -E -B (Join-Path $repo 'experiments/afib_vec_transport/prepare-scratchpad.py') `
    $rtl (Join-Path $repo 'experiments/afib_timing_closure/xlr8ml_nexys_top.vhd') $top
if ($LASTEXITCODE -ne 0) { throw 'Could not stage the scratchpad SoC.' }

$log = Join-Path $work 'vivado.log'
Push-Location -LiteralPath $work
try {
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'build.tcl') `
        -tclargs $Stage 18ms 17
    $vivadoExit = $LASTEXITCODE
} finally {
    Pop-Location
}

$logName = if ($isSim) { 'simulation.log' } else { 'implementation-power.log' }
if (Test-Path -LiteralPath $log) {
    Copy-Item -LiteralPath $log -Destination (Join-Path $OutputDir $logName) -Force
}
# Copiar reportes y bitstream (NO copiar .saif grande al repo)
Get-ChildItem -LiteralPath $work -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Extension -in '.csv', '.rpt', '.bit', '.txt', '.json' -or $_.Name -eq 'xsim-window.log' } |
    Copy-Item -Destination $OutputDir -Force
if ($vivadoExit -ne 0) { throw "Vivado failed. Check $OutputDir/$logName" }
Write-Output "SUCCESS: $Stage completed in $OutputDir"
