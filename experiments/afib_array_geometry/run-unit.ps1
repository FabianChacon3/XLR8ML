
[CmdletBinding()]
param([string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat')
$ErrorActionPreference = 'Stop'
$id = [guid]::NewGuid().ToString('N').Substring(0,8)
$work = Join-Path ([IO.Path]::GetTempPath()) "geometry-unit-$id"
$output = Join-Path $PSScriptRoot "results/unit/$id"
New-Item -ItemType Directory -Path $work,$output | Out-Null
& $Vivado -mode batch -nojournal -log (Join-Path $output 'simulation.log') -source (Join-Path $PSScriptRoot 'unit.tcl') -tclargs $work
if ($LASTEXITCODE -ne 0) { throw 'Vivado unit simulation failed.' }
$log = Get-Content (Join-Path $output 'simulation.log') -Raw
if ($log -notmatch 'GEOMETRY_UNIT_PASS,cases=1440,accumulators=86400' -or $log -match 'Fatal:') {
    throw 'Geometry unit checks failed.'
}
Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $PSScriptRoot 'tb_geometry.sv'),(Join-Path $PSScriptRoot 'conv1d_sliding_tile_v2.sv') |
    Format-Table -AutoSize | Out-File (Join-Path $output 'sources.txt')
Write-Output "VALIDATED: $output"
