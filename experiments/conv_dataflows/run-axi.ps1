param(
    [string]$ProjectRoot = (Join-Path $PSScriptRoot '../..'),
    [string]$Image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [switch]$Transport,
    [switch]$Grouped,
    [switch]$Sweep,
    [switch]$Hybrid,
    [switch]$WindowFeeder,
    [switch]$VwwConv3x3,
    [switch]$PackedInt8,
    [ValidateRange(-1,1)] [int]$VwwFullGroup = -1
)

$ErrorActionPreference = 'Stop'
if ($Hybrid) {
    $Transport = $true
    $Grouped = $true
}
if (($Grouped -or $Sweep) -and -not $Transport) { throw '-Grouped and -Sweep require -Transport.' }
if ($Grouped -and $Sweep) { throw 'Run -Grouped and -Sweep separately.' }
if ($VwwFullGroup -ge 0) { $VwwConv3x3 = $true }
if ($VwwConv3x3) { $WindowFeeder = $true }
if ($PackedInt8 -and $VwwFullGroup -lt 0) { throw '-PackedInt8 requires -VwwFullGroup 0 or 1.' }
if ($WindowFeeder -and $Transport) { throw '-WindowFeeder uses CPU copies in both routes.' }
$project = (Resolve-Path -LiteralPath $ProjectRoot).Path
$vendor = Join-Path $project 'vendor'
$runner = Join-Path $project 'experiments/axi_gemm'
$leaf = 'conv-dataflows-axi-' + [guid]::NewGuid().ToString('N').Substring(0, 8)
$stage = Join-Path ([IO.Path]::GetTempPath()) $leaf
$firmware = Join-Path $stage 'firmware'
New-Item -ItemType Directory -Path $firmware | Out-Null
Write-Output "AXI evidence directory $stage"

$dockerArgs = @(
    'run', '--rm', '--pull=never', '--network', 'none',
    '--mount', "type=bind,source=$PSScriptRoot,target=/experiment,readonly",
    '--mount', "type=bind,source=$runner,target=/runner,readonly",
    '--mount', "type=bind,source=$vendor,target=/vendor,readonly",
    '--mount', "type=bind,source=$firmware,target=/out",
    '--env', "XLR8ML_DOCKER_IMAGE=$Image",
    '--env', 'XLR8ML_GCC_EFFORT=-O3'
)
if ($Transport) { $dockerArgs += @('--env', 'XLR8ML_DF_TRANSPORT=1') }
if ($Grouped) { $dockerArgs += @('--env', 'XLR8ML_DF_GROUPED=1') }
if ($Sweep) { $dockerArgs += @('--env', 'XLR8ML_DF_SWEEP=1') }
if ($Hybrid) { $dockerArgs += @('--env', 'XLR8ML_DF_HYBRID=1') }
if ($WindowFeeder) { $dockerArgs += @('--env', 'DF_WINDOWS=1') }
if ($VwwConv3x3) { $dockerArgs += @('--env', 'DF_VWW_WINDOWS=1') }
if ($VwwFullGroup -ge 0) { $dockerArgs += @('--env', "DF_VWW_FULL_GROUP=$VwwFullGroup") }
if ($PackedInt8) { $dockerArgs += @('--env', 'DF_PACKED_INT8=1') }
$dockerArgs += @('--entrypoint', '/bin/bash', $Image, '-lc', 'bash /runner/build_firmware.sh')
& docker @dockerArgs
if ($LASTEXITCODE -ne 0) { throw 'Firmware compilation failed.' }

$names = @('os', 'ws', 'rs')
if ($Transport -or $WindowFeeder) { $names = @('os') }
$runtime = if ($VwwFullGroup -ge 0) { '250ms' } elseif ($Sweep -or $Hybrid) { '15ms' } else { '10ms' }
for ($flow = 0; $flow -lt $names.Count; $flow++) {
    $work = Join-Path $stage $names[$flow]
    New-Item -ItemType Directory -Path $work | Out-Null
    & tar.exe -xzf (Join-Path $vendor 'neorv32-6232d44c.tar.gz') -C $work
    if ($LASTEXITCODE -ne 0) { throw 'NEORV32 extraction failed.' }
    $neo = Join-Path $work 'neorv32'
    $prepareArgs = @($project, $stage, $neo, $flow)
    if ($Transport) { $prepareArgs += '--transport' }
    if ($WindowFeeder) { $prepareArgs += '--window-feeder' }
    if ($VwwConv3x3) { $prepareArgs += '--vww' }
    if ($PackedInt8) { $prepareArgs += '--packed-int8' }
    & python (Join-Path $PSScriptRoot 'prepare_axi.py') @prepareArgs
    if ($LASTEXITCODE -ne 0) { throw 'AXI setup failed.' }

    Push-Location -LiteralPath $work
    try {
        $rtl = Join-Path $PSScriptRoot 'conv_dataflow_tile.sv'
        & $Vivado -mode batch -nojournal -log simulation.log -source (Join-Path $runner 'run_xsim.tcl') -tclargs $neo $rtl $runtime
        if ($LASTEXITCODE -ne 0) { throw "XSim failed for $($names[$flow])." }
    } finally {
        Pop-Location
    }
}

if ($VwwFullGroup -ge 0) {
    & python (Join-Path $PSScriptRoot 'summarize_vww_full.py') $stage
} elseif ($WindowFeeder) {
    $summaryArgs = @($stage)
    if ($VwwConv3x3) { $summaryArgs += @('--vww-reference', (Join-Path $PSScriptRoot 'vww-conv3x3-reference.json')) }
    & python (Join-Path $PSScriptRoot 'summarize_windows.py') @summaryArgs
} elseif ($Transport) {
    $summaryArgs = @($stage)
    if ($Grouped) { $summaryArgs += '--grouped' }
    if ($Sweep) { $summaryArgs += '--sweep' }
    if ($Hybrid) { $summaryArgs += '--hybrid' }
    & python (Join-Path $PSScriptRoot 'summarize_transport.py') @summaryArgs
} else {
    & python (Join-Path $PSScriptRoot 'summarize.py') $stage --axi
}
if ($LASTEXITCODE -ne 0) { throw 'AXI comparison validation failed.' }
if ($Transport -or $WindowFeeder) {
    $inputs = @{
        'conv_dataflow_tile.sv' = (Join-Path $PSScriptRoot 'conv_dataflow_tile.sv')
        'xlr8ml_axi_gemm.vhd (generated)' = (Join-Path $neo 'sim/xlr8ml_axi_gemm.vhd')
        'xlr8ml_vww_requant.vhd' = (Join-Path $neo 'sim/xlr8ml_vww_requant.vhd')
        'neorv32_tb.vhd (generated)' = (Join-Path $neo 'sim/neorv32_tb.vhd')
        'run_xsim.tcl' = (Join-Path $runner 'run_xsim.tcl')
    }
    if ($PackedInt8) {
        $inputs['xlr8ml_axi_conv_target.vhd (generated)'] = (Join-Path $neo 'sim/xlr8ml_axi_conv_target.vhd')
    }
    $hashes = foreach ($name in ($inputs.Keys | Sort-Object)) {
        $hash = Get-FileHash -Algorithm SHA256 -LiteralPath $inputs[$name]
        '{0}  {1}' -f $hash.Hash.ToLowerInvariant(), $name
    }
    $hashes | Set-Content -Encoding ascii -LiteralPath (Join-Path $stage 'rtl.sha256')
}
Write-Output "AXI results in $stage"
