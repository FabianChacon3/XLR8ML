[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('sim', 'impl')][string]$Stage,
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$id = [guid]::NewGuid().ToString('N').Substring(0, 8)
$work = Join-Path ([IO.Path]::GetTempPath()) "afib-rvc-$Stage-$id"
New-Item -ItemType Directory -Path $work | Out-Null
$outDir = Join-Path $PSScriptRoot "results/$Stage"
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$outDir = (Resolve-Path -LiteralPath $outDir).Path

$isSim = ($Stage -eq 'sim')
$fwInc = (Join-Path $repo 'experiments/afib_real_e2e/firmware') -replace '\\', '/'
$cflags = "-DAFIB_SCRATCHPAD=1 -DAFIB_HIGH_UTIL=1 -DAFIB_DENSE_CFU=1 -I$fwInc"
$options = @('ROM_KIB=32', 'MARCH=rv32imc_zicsr_zifencei', 'AFIB_LANES=32', 'AFIB_OUT_CH=2', 'AFIB_VEC_ACCEL=2', "CFLAGS=$cflags")
& (Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1') -WorkDir $work `
    -Source (Join-Path $repo 'experiments/afib_real_e2e/firmware/main.c') -VitisRoot $VitisRoot `
    -SimUart ([int]$isSim) -BuildOptions $options

$sizeExe = Join-Path $VitisRoot 'gnu/riscv/nt/riscv64-unknown-elf/bin/riscv64-unknown-elf-size.exe'
& $sizeExe (Join-Path $work 'firmware/main.elf') | Tee-Object -FilePath (Join-Path $outDir 'firmware-size.txt')

$rtl = Join-Path $work 'neorv32/rtl'
Copy-Item -LiteralPath (Join-Path $repo 'experiments/vww_axi/rtl/neorv32_cpu_alu_cfu.vhd') `
    -Destination (Join-Path $rtl 'core/neorv32_cpu_alu_cfu.vhd') -Force

$top = Join-Path $work 'xlr8ml_nexys_top.vhd'
& python -E -B (Join-Path $repo 'experiments/afib_vec_transport/prepare-scratchpad.py') `
    $rtl (Join-Path $repo 'experiments/afib_timing_closure/xlr8ml_nexys_top.vhd') $top
if ($LASTEXITCODE -ne 0) { throw 'Could not stage scratchpad SoC.' }

# Patch IMEM_SIZE -> 32768 and enable RISCV_ISA_C => true
$topTxt = Get-Content -LiteralPath $top -Raw
$topTxt = $topTxt -replace 'IMEM_SIZE => select_natural\(AFIB_1D, 65536, 16384\),', 'IMEM_SIZE => select_natural(AFIB_1D, 32768, 16384),'
$topTxt = $topTxt -replace 'RISCV_ISA_M => true, RISCV_ISA_Zicntr => true,', 'RISCV_ISA_C => true, RISCV_ISA_M => true, RISCV_ISA_Zicntr => true,'
Set-Content -LiteralPath $top -Value $topTxt -Encoding ascii

$log = Join-Path $work 'vivado.log'
Push-Location -LiteralPath $work
try {
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'build.tcl') `
        -tclargs $Stage 18ms 17
    $rc = $LASTEXITCODE
} finally { Pop-Location }

$logName = if ($isSim) { 'simulation.log' } else { 'implementation.log' }
if (Test-Path $log) { Copy-Item -LiteralPath $log -Destination (Join-Path $outDir $logName) -Force }
Get-ChildItem -LiteralPath $work -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Extension -in '.rpt', '.txt' } |
    Copy-Item -Destination $outDir -Force
if ($rc -ne 0) { throw "Vivado failed ($rc). Check $outDir/$logName" }
Write-Output "SUCCESS: RVC $Stage -> $outDir"
