[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('impl', 'sim')][string]$Mode,
    [string]$Runtime = '25ms',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$id = [guid]::NewGuid().ToString('N').Substring(0, 8)
$work = Join-Path ([IO.Path]::GetTempPath()) "ddr2-int-$Mode-$id"
New-Item -ItemType Directory -Path $work | Out-Null
$outDir = Join-Path $PSScriptRoot "results/$Mode"
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$outDir = (Resolve-Path -LiteralPath $outDir).Path

# Prepare MIG preset XML with No Buffer for sys_clk & clk_ref (driven by MMCME2_BASE)
$preset = Join-Path $work 'ddr2-mig.prj'
$boardRevision = 'd8d43ed9f3f7e367ee3de82782ed601d88305677'
$presetSha = 'B3BD26E09A9DFCB47DE33FE70343C42B5EF7600849AC759C41CA3C1578707770'
$original = Join-Path $work 'digilent-mig.prj'
$cached = Join-Path ([IO.Path]::GetTempPath()) 'mig_check.prj'
if ((Test-Path $cached) -and ((Get-FileHash -LiteralPath $cached -Algorithm SHA256).Hash -eq $presetSha)) {
    Copy-Item -LiteralPath $cached -Destination $original
} else {
    $path = 'new/board_files/nexys-a7-100t/D.0/1.3/mig.prj'
    Invoke-WebRequest -UseBasicParsing -Uri "https://raw.githubusercontent.com/Digilent/vivado-boards/$boardRevision/$path" -OutFile $original
}
if ((Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash -ne $presetSha) {
    throw 'MIG preset SHA-256 mismatch!'
}
$xml = [xml](Get-Content -LiteralPath $original -Raw)
$xml.Project.ModuleName = 'ddr2_mig'
$xml.Project.SystemClock = 'No Buffer'
$xml.Project.ReferenceClock = 'No Buffer'
$xml.Project.Controller.AXIParameters.C0_S_AXI_DATA_WIDTH = '32'
$xml.Save($preset)

# Build firmware
$fwSrc = if ($Mode -eq 'sim') { Join-Path $PSScriptRoot 'firmware/ddr2_doublebuf_main.c' } else { Join-Path $repo 'experiments/afib_real_e2e/firmware/main.c' }
$fwInc = (Join-Path $repo 'experiments/afib_real_e2e/firmware') -replace '\\', '/'
$cflags = if ($Mode -eq 'sim') { '-DAFIB_SCRATCHPAD=1' } else { "-DAFIB_SCRATCHPAD=1 -DAFIB_HIGH_UTIL=1 -DAFIB_DENSE_CFU=1 -I$fwInc" }
$isSim = ($Mode -eq 'sim')
$options = @('ROM_KIB=64', 'AFIB_LANES=32', 'AFIB_OUT_CH=2', 'AFIB_VEC_ACCEL=2', "CFLAGS=$cflags")
& (Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1') -WorkDir $work `
    -Source $fwSrc -VitisRoot $VitisRoot -SimUart ([int]$isSim) -BuildOptions $options

$rtl = Join-Path $work 'neorv32/rtl'
Copy-Item -LiteralPath (Join-Path $repo 'experiments/vww_axi/rtl/neorv32_cpu_alu_cfu.vhd') `
    -Destination (Join-Path $rtl 'core/neorv32_cpu_alu_cfu.vhd') -Force

$top = Join-Path $work 'xlr8ml_nexys_top.vhd'
& python -E -B (Join-Path $repo 'experiments/afib_vec_transport/prepare-scratchpad.py') `
    $rtl (Join-Path $repo 'experiments/afib_timing_closure/xlr8ml_nexys_top.vhd') $top
if ($LASTEXITCODE -ne 0) { throw 'Could not stage scratchpad SoC.' }
& python -E -B (Join-Path $PSScriptRoot 'prepare_ddr2_soc.py') $top
if ($LASTEXITCODE -ne 0) { throw 'Could not attach DDR2 CDC interface.' }

$log = Join-Path $work 'vivado.log'
Push-Location -LiteralPath $work
try {
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'build.tcl') `
        -tclargs $Mode $preset $Runtime
    $rc = $LASTEXITCODE
} finally { Pop-Location }

$logName = if ($isSim) { 'simulation.log' } else { 'implementation.log' }
if (Test-Path $log) { Copy-Item -LiteralPath $log -Destination (Join-Path $outDir $logName) -Force }
Get-ChildItem -LiteralPath $work -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Extension -in '.rpt', '.txt' } |
    Copy-Item -Destination $outDir -Force
if ($rc -ne 0) { throw "Vivado failed ($rc). Check $outDir/$logName" }
Write-Output "SUCCESS: DDR2 Integrated $Mode -> $outDir"
