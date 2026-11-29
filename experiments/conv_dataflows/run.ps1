param(
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat'
)

$ErrorActionPreference = 'Stop'
$leaf = 'conv-dataflows-' + [guid]::NewGuid().ToString('N').Substring(0, 8)
$out = Join-Path ([IO.Path]::GetTempPath()) $leaf
New-Item -ItemType Directory -Path $out | Out-Null
Write-Output "Evidence directory $out"
Push-Location -LiteralPath $out
try {
    & $Vivado -mode batch -nojournal -log xsim.log -source (Join-Path $PSScriptRoot 'simulate.tcl') -tclargs $out
    if ($LASTEXITCODE -ne 0) { throw 'Vivado XSim failed.' }
    & $Vivado -mode batch -nojournal -log synthesis.log -source (Join-Path $PSScriptRoot 'synthesize.tcl') -tclargs $out
    if ($LASTEXITCODE -ne 0) { throw 'Vivado synthesis failed.' }
    & python (Join-Path $PSScriptRoot 'summarize.py') $out
    if ($LASTEXITCODE -ne 0) { throw 'Dataflow validation failed.' }
} finally {
    Pop-Location
}
