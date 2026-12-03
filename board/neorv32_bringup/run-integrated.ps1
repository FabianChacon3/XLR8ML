[CmdletBinding()]
param(
    [ValidateSet('Vww','Echo','Gemm','Conv','Afib')] [string]$Firmware = 'Vww',
    [ValidateSet('O2','O3')] [string]$Optimization = 'O3',
    [ValidateRange(1,576)] [int]$Blocks = 16,
    [ValidateSet('Auto','Dsp')] [string]$Mapping = 'Dsp',
    [switch]$Simulate,
    [switch]$PackedInt8,
    [string]$OriginalProject,
    [string]$ProjectRoot,
    [ValidateSet(8,16,32)] [int]$AfibLanes = 16,
    [ValidateSet(1,2)] [int]$AfibOutCh = 2,
    [ValidateSet(0,1)] [int]$AfibPipeDsp = 0,
    [switch]$AfibVecAccel,
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$Image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c'
)
$ErrorActionPreference = 'Stop'
if (-not $ProjectRoot) { $ProjectRoot = Join-Path $PSScriptRoot '../..' }
$project = (Resolve-Path -LiteralPath $ProjectRoot).Path
$coreSource = 'vendored'
if ($PSBoundParameters.ContainsKey('OriginalProject')) {
    $original = (Resolve-Path -LiteralPath $OriginalProject).Path
    $legacy = Join-Path $original 'rtl/system_integration/neorv32_vivado_ip_work/packaged_ip'
    $coreSource = (Resolve-Path -LiteralPath $legacy).Path
}
$mode = $Firmware.ToLowerInvariant()
$accelerator = if ($mode -eq 'conv') { 'conv' } elseif ($mode -eq 'afib') { 'conv1d' } else { 'gemm' }
$depth = if ($mode -eq 'gemm') { 4 } else { 8 }
$packed = if ($PackedInt8 -or $mode -in @('conv','afib')) { 'true' } else { 'false' }
if ($PackedInt8 -and $mode -eq 'gemm') { throw '-PackedInt8 requires the K=8 VWW, Echo, Conv or Afib build.' }
if ($Simulate -and $mode -eq 'conv') { throw 'Use conv_dataflows/run-axi.ps1 for the full Conv XSim validation.' }
$simUart = if ($Simulate) { 1 } else { 0 }
$afibVecInt = if ($AfibVecAccel) { 1 } else { 0 }
$afibVecBool = if ($AfibVecAccel) { 'true' } else { 'false' }
$runtime = '0'
if ($Simulate) {
    if ($mode -eq 'vww') {
        $runtime = '{0}ms' -f (2 + [Math]::Ceiling(0.9 * $Blocks))
    } elseif ($mode -eq 'afib') {
        if ($AfibVecAccel) {
            $runtime = '42ms'
        } elseif ($AfibOutCh -eq 1) {
            $runtime = '78ms'
        } else {
            $runtime = '62ms'
        }
    } elseif ($mode -eq 'echo') {
        $runtime = '8ms'
    } else {
        $runtime = '2ms'
    }
}
$scratch = Join-Path ([IO.Path]::GetTempPath()) ("xlr8ml-board-" + [guid]::NewGuid().ToString('N').Substring(0,10))
$firmwareOut = Join-Path $scratch 'firmware'
New-Item -ItemType Directory -Path $firmwareOut | Out-Null
$inputs = @(Get-Item -LiteralPath (Join-Path $project 'vendor/neorv32-6232d44c.tar.gz'))
if ($coreSource -ne 'vendored') {
    $inputs += Get-ChildItem -LiteralPath (Join-Path $coreSource 'src/neorv32') -File -Filter '*.vhd'
}
$inputs += Get-ChildItem -LiteralPath $PSScriptRoot -File | Where-Object { $_.Extension -in '.ps1','.tcl','.sh','.vhd','.xdc','.py','.sv' }
$inputs += Get-Item -LiteralPath (Join-Path $project 'experiments/kalagi_os4x4/systolic4x4_os.sv'), (Join-Path $project 'experiments/axi_gemm/xlr8ml_vww_requant.vhd'), (Join-Path $project 'experiments/conv_dataflows/conv_dataflow_tile.sv'), (Join-Path $project 'experiments/afib_1d/conv1d_sliding_tile.sv')
$inputs | Get-FileHash | ForEach-Object { '{0}  {1}' -f $_.Hash.ToLowerInvariant(), $_.Path.Replace($scratch + '\','') } |
    Set-Content -Encoding ASCII -LiteralPath (Join-Path $scratch 'inputs.sha256')

$dockerArgs = @(
    'run', '--rm', '--pull=never', '--network', 'none',
    '--mount', "type=bind,source=$project,target=/project,readonly",
    '--mount', "type=bind,source=$PSScriptRoot,target=/board,readonly",
    '--mount', "type=bind,source=$firmwareOut,target=/out",
    '--entrypoint', '/bin/bash',
    $Image, '-lc', 'exec bash "$@"', 'board', '/board/build-board-firmware.sh', $mode, $Optimization, "$Blocks", $Image, "$simUart", "$([int]($packed -eq 'true'))", "$AfibLanes", "$AfibOutCh", "$afibVecInt"
)
Write-Output "Build directory $scratch"
& docker @dockerArgs
if ($LASTEXITCODE -ne 0) { throw "Docker firmware build failed in $scratch." }
$imem = Join-Path $firmwareOut 'neorv32_imem_image.vhd'
Get-FileHash -LiteralPath $imem |
    ForEach-Object { '{0}  neorv32_imem_image.vhd' -f $_.Hash.ToLowerInvariant() } |
    Set-Content -Encoding ASCII -LiteralPath (Join-Path $firmwareOut 'image.sha256')

Push-Location -LiteralPath $scratch
try {
    & $Vivado -mode batch -nojournal -log vivado-integration.log -source (Join-Path $PSScriptRoot 'build-integrated.tcl') -tclargs $PSScriptRoot $project $coreSource $depth $runtime $Mapping.ToLowerInvariant() $mode $packed $imem $accelerator $AfibLanes $AfibOutCh $AfibPipeDsp $afibVecBool
    if ($LASTEXITCODE -ne 0) { throw "Vivado integration build failed in $scratch." }
    if ($Simulate) {
        $validation = @($mode, (Join-Path $scratch 'vivado-integration.log'), (Join-Path $project 'experiments/vww_axi/reference.json'), $Blocks)
        if ($PackedInt8) { $validation += '--packed-int8' }
        & python (Join-Path $PSScriptRoot 'validate-board.py') @validation
        if ($LASTEXITCODE -ne 0) { throw "XSim validation failed in $scratch." }
    }
} finally {
    Pop-Location
}
Write-Output "Results in $scratch"

