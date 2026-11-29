param(
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat'
)

$ErrorActionPreference = 'Stop'
$leaf = 'tile-sweep-' + [guid]::NewGuid().ToString('N').Substring(0, 8)
$outputDir = Join-Path ([IO.Path]::GetTempPath()) $leaf
New-Item -ItemType Directory -Path $outputDir | Out-Null
Write-Output "Evidence directory $outputDir"
Push-Location -LiteralPath $outputDir
try {
    & $Vivado -mode batch -nojournal -log xsim.log -source (Join-Path $PSScriptRoot 'simulate-sizes.tcl') -tclargs $outputDir
    if ($LASTEXITCODE -ne 0) { throw 'Vivado XSim failed.' }
    & $Vivado -mode batch -nojournal -log synthesis.log -source (Join-Path $PSScriptRoot 'synthesize-sizes.tcl') -tclargs $outputDir
    if ($LASTEXITCODE -ne 0) { throw 'Vivado synthesis failed.' }
    & python (Join-Path $PSScriptRoot 'summarize-sizes.py') $outputDir
    if ($LASTEXITCODE -ne 0) { throw 'Tile size sweep validation failed.' }
} finally {
    Pop-Location
}
