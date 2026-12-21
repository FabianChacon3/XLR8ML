[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
New-Item -ItemType Directory -Force -Path (Join-Path $PSScriptRoot 'results') | Out-Null

# Normalize LF line endings on run_in_docker.sh before mounting
$sh = Join-Path $PSScriptRoot 'run_in_docker.sh'
$txt = (Get-Content -LiteralPath $sh -Raw) -replace "`r`n", "`n"
[IO.File]::WriteAllText($sh, $txt, [Text.UTF8Encoding]::new($false))

docker run --rm -v "${repo}:/repo" xlr8ml-riscof:local bash /repo/experiments/riscof_compliance/run_in_docker.sh
if ($LASTEXITCODE -ne 0) { throw "RISCOF container exited with $LASTEXITCODE" }
Write-Output "SUCCESS: RISCOF compliance results in experiments/riscof_compliance/results/"
