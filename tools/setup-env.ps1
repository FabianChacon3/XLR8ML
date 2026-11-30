param(
    [ValidateSet('Docker', 'XSim')] [string]$Check = 'Docker',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$ProjectRoot = (Join-Path $PSScriptRoot '..')
)

$ErrorActionPreference = 'Stop'
$image = 'hpretl/iic-osic-tools@sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c'
$platform = 'linux/amd64'
$project = (Resolve-Path -LiteralPath $ProjectRoot).Path
if (-not (Test-Path -LiteralPath (Join-Path $project 'tools/check-host.sh') -PathType Leaf)) {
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

# Missing images are expected on a new workstation.
$previousPreference = $ErrorActionPreference
try {
    $ErrorActionPreference = 'Continue'
    $architecture = & docker image inspect --format '{{.Os}}/{{.Architecture}}' $image 2>$null
    $available = ($LASTEXITCODE -eq 0) -and ($architecture -contains $platform)
} finally {
    $ErrorActionPreference = $previousPreference
}
if (-not $available) {
    & docker pull --platform $platform $image
    if ($LASTEXITCODE -ne 0) { throw 'Could not fetch the pinned IIC-OSIC-TOOLS image.' }
}

$smokeArgs = @(
    'run', '--rm', '--pull=never', '--network', 'none', '--platform', $platform,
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
