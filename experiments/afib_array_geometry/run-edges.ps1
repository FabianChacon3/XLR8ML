
[CmdletBinding()]
param([ValidateSet('B','C')][string]$Variant='B',
      [string]$Vivado='C:/Xilinx/Vivado/2024.2/bin/vivado.bat')
$ErrorActionPreference='Stop'
$id=[guid]::NewGuid().ToString('N').Substring(0,8)
$work=Join-Path ([IO.Path]::GetTempPath()) "geometry-edges-$id"
$output=Join-Path $PSScriptRoot "results/edges/$Variant/$id"
New-Item -ItemType Directory -Path $work,$output | Out-Null
$lanes=if ($Variant -eq 'C') {16} else {32}
$channels=if ($Variant -eq 'C') {4} else {2}
& $Vivado -mode batch -nojournal -log (Join-Path $output 'simulation.log') -source (Join-Path $PSScriptRoot 'edges.tcl') -tclargs $work $lanes $channels
if ($LASTEXITCODE -ne 0) {throw 'Edges simulation failed.'}
$log=Get-Content (Join-Path $output 'simulation.log') -Raw
if ($log -notmatch 'CONV_DMEM_EDGES_PASS,56' -or $log -notmatch 'VEC_DMEM_EDGES_PASS,83,1024' -or $log -match 'Failure:|Fatal:') {
    throw 'Edges assertions failed.'
}
Write-Output "VALIDATED: $output"
