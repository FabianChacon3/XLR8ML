param(
    [ValidateSet('None', 'Docker', 'XSim')] [string]$Check = 'None',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$ProjectRoot = (Join-Path $PSScriptRoot '..')
)

$ErrorActionPreference = 'Stop'
$image = 'xlr8ml-dev:local'
$project = (Resolve-Path -LiteralPath $ProjectRoot).Path
if (-not (Test-Path -LiteralPath (Join-Path $project 'Dockerfile') -PathType Leaf)) {
    throw 'ProjectRoot must point to the root of XLR8ML.'
}

if ($Check -eq 'XSim') {
    if (-not (Get-Command python -ErrorAction SilentlyContinue)) { throw 'Python 3.10 or newer is required in PATH.' }
    & python -c 'import sys; sys.exit(sys.version_info < (3, 10))'
    if ($LASTEXITCODE -ne 0) { throw 'Python 3.10 or newer is required.' }
    if (-not (Get-Command tar.exe -ErrorAction SilentlyContinue)) { throw 'tar.exe is required in PATH.' }
    if (-not (Test-Path -LiteralPath $Vivado -PathType Leaf)) { throw 'Set -Vivado to the path to vivado.bat from Vivado 2024.2.' }
    $version = & $Vivado -version
    # Vivado's Windows launcher reports the version even when it returns 1.
    if (($version -join [Environment]::NewLine) -notmatch '\bVivado v2024\.2\b') {
        throw 'The XSim check requires Vivado 2024.2.'
    }
}

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) { throw 'Install and start Docker Desktop.' }
$engine = & docker info --format '{{.OSType}}'
if ($LASTEXITCODE -ne 0 -or $engine -ne 'linux') { throw 'Start Docker Desktop in Linux containers mode.' }

& docker build --tag $image $project
if ($LASTEXITCODE -ne 0) { throw 'Could not build the XLR8ML development image.' }
Write-Output "Image ready: $image"
if ($Check -eq 'None') { return }

$smokeArgs = @(
    'run', '--rm', '--pull=never', '--network', 'none',
    '--mount', "type=bind,source=$project,target=/project,readonly",
    '--entrypoint', '/bin/bash', $image, '-lc',
    'set -e; riscv64-unknown-elf-gcc --version; bash /project/tools/check-host.sh'
)
& docker @smokeArgs
if ($LASTEXITCODE -ne 0) { throw 'Docker functional check failed.' }

if ($Check -eq 'XSim') {
    & (Join-Path $project 'experiments/axi_gemm/run.ps1') -Image $image -Vivado $Vivado -Optimization O3
}
Write-Output "Validated: $Check"
Write-Output "Image: $image"
