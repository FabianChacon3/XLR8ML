param(
    [string]$ProjectRoot = (Join-Path $PSScriptRoot '../..'),
    [string]$Image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$PulpVariant
)

$ErrorActionPreference = 'Stop'
$project = (Resolve-Path -LiteralPath $ProjectRoot).Path
$archive = Join-Path $project 'vendor/neorv32-6232d44c.tar.gz'
$neoTcl = Join-Path $project 'experiments/axi_dma_probe/run_xsim.tcl'
$stage = Join-Path ([System.IO.Path]::GetTempPath()) ('xce-' + [guid]::NewGuid().ToString('N').Substring(0,8))
$build = Join-Path $stage 'firmware_out'
$neoRun = Join-Path $stage 'neorv_run'
New-Item -ItemType Directory -Path $build,$neoRun | Out-Null
Write-Output "Run directory $stage"

$dockerArgs = @(
    'run', '--rm', '--pull=never', '--network', 'none',
    '--mount', "type=bind,source=$PSScriptRoot,target=/work,readonly",
    '--mount', "type=bind,source=$build,target=/out",
    '--entrypoint', '/bin/bash', $Image, '-lc', 'bash /work/firmware/build.sh'
)
& docker @dockerArgs
if ($LASTEXITCODE -ne 0) { throw 'Firmware build failed.' }

& tar.exe -xzf $archive -C $stage
if ($LASTEXITCODE -ne 0) { throw 'NEORV32 extraction failed.' }

$core = Join-Path $stage 'neorv32'
$prepareArgs = @((Join-Path $PSScriptRoot 'prepare.py'), $project, $stage, $core)
if ($PulpVariant) {
    $PulpVariant = (Resolve-Path -LiteralPath $PulpVariant).Path
    $prepareArgs += @('--pulp-variant', $PulpVariant)
}
& python @prepareArgs
if ($LASTEXITCODE -ne 0) { throw 'Simulation source preparation failed.' }

Push-Location -LiteralPath $neoRun
try {
    & $Vivado -mode batch -nojournal -log simulation.log -source $neoTcl -tclargs $core
    if ($LASTEXITCODE -ne 0) { throw 'NEORV32 XSim failed.' }
} finally {
    Pop-Location
}
& python (Join-Path $PSScriptRoot 'summarize.py') $stage
if ($LASTEXITCODE -ne 0) { throw 'NEORV32 echo validation failed.' }

if ($PulpVariant) {
    Push-Location -LiteralPath $stage
    try {
        & $Vivado -mode batch -nojournal -log pulp-project.log -source (Join-Path $PSScriptRoot 'run_pulp.tcl') -tclargs $stage $PulpVariant $PSScriptRoot
        if ($LASTEXITCODE -ne 0) { throw 'PULPissimo XSim script generation failed.' }
    } finally {
        Pop-Location
    }
    Write-Output "PULPissimo XSim scripts in $stage/project/pulp_common.sim/sim_1/behav/xsim"
}
Write-Output "Results in $stage"
