[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('cnn1_reg', 'har_at', 'cnn4_at', 'impl_unified')][string]$Target,
    [ValidatePattern('^[0-9]+ms$')][string]$Runtime = '20ms',
    [ValidateSet('A','B','C','D')][string]$Variant = 'A',
    [switch]$UseZscoreCfu,
    [switch]$Profile,
    [switch]$FirmwareProfile,
    [switch]$NoGroupWrites,
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$id = [guid]::NewGuid().ToString('N').Substring(0, 8)
$work = Join-Path $PSScriptRoot "w/$id"
New-Item -ItemType Directory -Force -Path $work | Out-Null
$work = (Resolve-Path -LiteralPath $work).Path
$outDir = Join-Path $PSScriptRoot "results/$Variant/$Target/$id"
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
    $src = Join-Path (Join-Path $repo 'experiments/afib_multichannel_autotile') 'firmware/har_autotile_main.c'
    $fwInc = (Join-Path $repo 'experiments/har_1d_cnn/firmware') -replace '\\', '/'
    $cflags = "-DAFIB_SCRATCHPAD=1 -I$fwInc"
} elseif ($Target -eq 'cnn4_at') {
    $src = Join-Path (Join-Path $repo 'experiments/afib_multichannel_autotile') 'firmware/cnn4_autotile_main.c'
    $fwInc = (Join-Path (Join-Path $repo 'experiments/afib_multichannel_autotile') 'firmware') -replace '\\', '/'
    $cflags = "-DAFIB_SCRATCHPAD=1 -I$fwInc"
}

if ($FirmwareProfile) {
    $profileSource = Join-Path $work 'profile_main.c'
    & python -E -B (Join-Path $PSScriptRoot 'profile_firmware.py') $src $profileSource
    if ($LASTEXITCODE -ne 0) { throw 'Firmware profiling failed.' }
    $src=$profileSource
}
$lanes = if ($Variant -eq 'C') { 16 } else { 32 }
$outChannels = if ($Variant -eq 'C') { 4 } else { 2 }
$options = @("ROM_KIB=$romKib", "AFIB_LANES=$lanes", "AFIB_OUT_CH=$outChannels", 'AFIB_VEC_ACCEL=2', "CFLAGS=$cflags")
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

$buildText = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'build.tcl') -Raw
$buildText = $buildText.Replace('set root [file normalize [file join $here ../..]]', ('set root {' + ($repo -replace '\\', '/') + '}'))
$buildScript = Join-Path $work 'build.tcl'
[IO.File]::WriteAllText($buildScript, $buildText, (New-Object System.Text.UTF8Encoding($false)))
& python -E -B (Join-Path $PSScriptRoot 'prepare.py') $work $Variant $outDir ([int][bool]$Profile) ([int][bool]$NoGroupWrites)
if ($LASTEXITCODE -ne 0) { throw 'Geometry staging failed.' }
$launchInfo = @{
    target=$Target; variant=$Variant; profile=[bool]$Profile; runtime=$Runtime
    firmware_profile=[bool]$FirmwareProfile
    no_group_writes=[bool]$NoGroupWrites
    lanes=$lanes; channels=$outChannels; use_zscore_cfu=([bool]$UseZscoreCfu -or $Target -eq 'impl_unified')
    vivado=$Vivado; vitis_root=$VitisRoot; options=$options
    invocation=$MyInvocation.Line
}
$launchInfo | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $outDir 'launch.json') -Encoding UTF8
$log = Join-Path $work 'vivado.log'
$mode = if ($isSim) { 'sim' } else { 'impl' }
$repMs = [int]($Runtime -replace 'ms$', '') - 1
Push-Location -LiteralPath $work
$simulationMutex = $null
try {
    if ($isSim) {
        $simulationMutex = New-Object System.Threading.Mutex($false, 'Local\XLR8ML_Geometry_XSim')
        try { [void]$simulationMutex.WaitOne() } catch [System.Threading.AbandonedMutexException] {}
    }
    & python -E -B (Join-Path $PSScriptRoot 'invoke_vivado.py') $Vivado -mode batch -nojournal -log ($log -replace '\\', '/') -source ($buildScript -replace '\\', '/') `
        -tclargs $mode $Runtime $repMs $lanes $outChannels
    $rc = $LASTEXITCODE
} finally {
    if ($null -ne $simulationMutex) { $simulationMutex.ReleaseMutex(); $simulationMutex.Dispose() }
    Pop-Location
}

$logName = if ($isSim) { 'simulation.log' } else { 'implementation.log' }
if (Test-Path $log) { Copy-Item -LiteralPath $log -Destination (Join-Path $outDir $logName) -Force }
Get-ChildItem -LiteralPath $work -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Extension -in '.rpt', '.txt', '.dcp' } |
    Copy-Item -Destination $outDir -Force
if ($rc -ne 0) { throw "Vivado failed ($rc). Check $outDir/$logName" }
$objcopy = Join-Path $VitisRoot 'gnu/riscv/nt/riscv64-unknown-elf/bin/riscv64-unknown-elf-objcopy.exe'
& $objcopy -O binary --remove-section=.note.gnu.build-id (Join-Path $work 'firmware/main.elf') (Join-Path $outDir 'firmware-comparison.bin')
if ($LASTEXITCODE -ne 0) { throw 'Executable comparison image failed.' }

& python -E -B (Join-Path $PSScriptRoot 'analyze.py') $outDir
if ($LASTEXITCODE -ne 0) { throw 'Result validation failed.' }
Write-Output "VALIDATED: $Variant/$Target -> $outDir"

