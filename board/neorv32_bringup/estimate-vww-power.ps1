[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string]$BuildDir,
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat'
)
$ErrorActionPreference = 'Stop'
$build = (Resolve-Path -LiteralPath $BuildDir).Path
$checkpoint = Join-Path $build 'xlr8ml-integrated-routed.dcp'
$compiler = Get-Content -LiteralPath (Join-Path $build 'firmware/compiler.txt')
if ($compiler -notcontains 'firmware=vww' -or $compiler -notcontains 'sim_uart=0') {
    throw 'Use the routed VWW design with the physical UART firmware.'
}
if (-not (Test-Path -LiteralPath $checkpoint -PathType Leaf)) {
    throw "Missing routed checkpoint in $build."
}
$bin = Split-Path -Parent (Resolve-Path -LiteralPath $Vivado).Path
$glbl = Join-Path $bin '../data/verilog/src/glbl.v'
$scratch = Join-Path ([IO.Path]::GetTempPath()) ("xlr8ml-power-" + [guid]::NewGuid().ToString('N').Substring(0,10))
New-Item -ItemType Directory -Path $scratch | Out-Null
Write-Output "Power build directory $scratch"
Push-Location -LiteralPath $scratch
try {
    & $Vivado -mode batch -nojournal -log netlist.log -source (Join-Path $PSScriptRoot 'export-power-netlist.tcl') -tclargs $checkpoint
    if ($LASTEXITCODE -ne 0) { throw 'Failed to export the routed functional model.' }
    & (Join-Path $bin 'xvlog.bat') -sv xlr8ml-routed-sim.v (Join-Path $PSScriptRoot 'xlr8ml_power_tb.sv') $glbl
    if ($LASTEXITCODE -ne 0) { throw 'The routed simulation did not compile.' }
    & (Join-Path $bin 'xelab.bat') -debug typical -L unisims_ver -L unimacro_ver -L secureip xlr8ml_power_tb glbl -s vww_power
    if ($LASTEXITCODE -ne 0) { throw 'The routed simulation did not elaborate.' }
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'capture-vww-saif.tcl') -Destination 'capture-vww-saif.tcl'
    & (Join-Path $bin 'xsim.bat') vww_power -tclbatch capture-vww-saif.tcl -log xsim-window.log
    if ($LASTEXITCODE -ne 0 -or -not (Select-String -Quiet -LiteralPath 'xsim-window.log' -Pattern '^XLR8ML_SAIF_READS=68$')) {
        throw 'The SAIF window did not finish with the expected MMIO traffic.'
    }
    & $Vivado -mode batch -nojournal -log annotation.log -source (Join-Path $PSScriptRoot 'report-vww-power.tcl') -tclargs $checkpoint (Join-Path $scratch 'vww-first-block.saif')
    if ($LASTEXITCODE -ne 0) { throw 'Vivado could not annotate or report power from the activity.' }
    Get-FileHash -LiteralPath $checkpoint, (Join-Path $scratch 'vww-first-block.saif') |
        ForEach-Object { '{0}  {1}' -f $_.Hash.ToLowerInvariant(), (Split-Path -Leaf $_.Path) } |
        Set-Content -Encoding ASCII -LiteralPath 'power-inputs.sha256'
} finally {
    Pop-Location
}
Write-Output "Power reports in $scratch"

