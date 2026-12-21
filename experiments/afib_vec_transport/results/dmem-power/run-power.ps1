$ErrorActionPreference = 'Stop'
$repo = 'C:\Users\Fabia\Desktop\XLR8ML_Impl'
$expDir = Join-Path $repo 'experiments\afib_vec_transport'
$outDir = Join-Path $expDir 'results\dmem-power'
$vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat'
$vitisRoot = 'C:/Xilinx/Vitis/2024.2'

$id = [guid]::NewGuid().ToString('N').Substring(0, 10)
$work = Join-Path ([IO.Path]::GetTempPath()) "afib-vec-dmem-power-$id"
New-Item -ItemType Directory -Path $work | Out-Null
Write-Output "Work in $work"
Write-Output "Output in $outDir"

$cflags = '-DAFIB_SCRATCHPAD=1 -DAFIB_VERIFY_ALT=1'
$options = @('ROM_KIB=64', 'AFIB_LANES=32', 'AFIB_OUT_CH=2', 'AFIB_VEC_ACCEL=2', "CFLAGS=$cflags")
& (Join-Path $repo 'experiments\axi_gemm\firmware\build-vitis.ps1') -WorkDir $work `
    -Source (Join-Path $expDir 'firmware\main.c') -VitisRoot $vitisRoot `
    -SimUart 0 -BuildOptions $options

$top = Join-Path $work 'xlr8ml_nexys_top.vhd'
$rtl = Join-Path $work 'neorv32\rtl'
& python -E -B (Join-Path $expDir 'prepare-scratchpad.py') $rtl (Join-Path $expDir 'xlr8ml_nexys_top.vhd') $top
if ($LASTEXITCODE -ne 0) { throw 'Could not stage the scratchpad SoC.' }

$log = Join-Path $work 'vivado-power.log'
Push-Location -LiteralPath $work
try {
    & $vivado -mode batch -nojournal -log $log -source (Join-Path $outDir 'build-power.tcl') -tclargs $expDir
    $vivadoExit = $LASTEXITCODE
} finally {
    Pop-Location
}

if (Test-Path -LiteralPath $log) {
    Copy-Item -LiteralPath $log -Destination (Join-Path $outDir 'vivado-power.log') -Force
}
foreach ($f in @('power-dmem.rpt', 'xsim-window.log', 'saif-unmatched.rpt', 'dmem-first-tiles.saif', 'utilization-routed.rpt', 'timing-routed.rpt')) {
    $src = Join-Path $work $f
    if (Test-Path -LiteralPath $src) {
        Copy-Item -LiteralPath $src -Destination (Join-Path $outDir $f) -Force
    }
}
if ($vivadoExit -ne 0) { throw "Vivado power flow failed with exit code $vivadoExit. Check $outDir\vivado-power.log" }
Write-Output "SUCCESS: power-dmem.rpt generated in $outDir"
