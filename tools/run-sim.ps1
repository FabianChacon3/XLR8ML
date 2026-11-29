param(
    [long]$Seed = 20261127,
    [ValidateSet(64, 2048)] [int]$Length = 64,
    [switch]$HostCheck,
    [string]$Image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c'
)

$project = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
$entry = if ($HostCheck) { "exec bash /project/tools/check-host.sh $Seed" } else { "exec bash /project/tools/run-sim.sh $Seed $Length" }
$dockerArgs = @(
    'run', '--rm', '--pull=never', '--network', 'none',
    '--mount', "type=bind,source=$project,target=/project",
    '--env', "XLR8ML_DOCKER_IMAGE=$Image",
    '--entrypoint', '/bin/bash',
    $Image, '-lc', $entry
)

& docker @dockerArgs
exit $LASTEXITCODE
