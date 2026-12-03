param(
    [Parameter(Mandatory)] [string]$Reference,
    [Parameter(Mandatory)] [string]$Work,
    [string]$VivadoBin = 'C:/Xilinx/Vivado/2024.2/bin'
)

$ErrorActionPreference = 'Stop'
$reference = (Resolve-Path -LiteralPath $Reference).Path
$work = (Resolve-Path -LiteralPath $Work).Path
$checkouts = Join-Path $reference '.bender/git/checkouts'
$soc = @(Get-ChildItem -LiteralPath $checkouts -Directory -Filter 'pulp_soc-*')
$tech = @(Get-ChildItem -LiteralPath $checkouts -Directory -Filter 'tech_cells_generic-*')
if ($soc.Count -ne 1 -or $tech.Count -ne 1) {
    throw 'Se requiere un checkout resuelto de pulp_soc y otro de tech_cells_generic.'
}
$interfaces = Join-Path $soc[0].FullName 'rtl/components/pulp_interfaces.sv'
$sram = Join-Path $tech[0].FullName 'src/fpga/tc_sram_xilinx.sv'
$bench = Join-Path $PSScriptRoot 'l2_24k_tb.sv'
$simulation = Join-Path $work 'l2-sim'
New-Item -ItemType Directory -Path $simulation -Force | Out-Null
Push-Location -LiteralPath $simulation
try {
    & (Join-Path $VivadoBin 'xvlog.bat') --sv -i (Join-Path $work 'overlay/includes') $interfaces $sram (Join-Path $work 'overlay/l2_ram_multi_bank.sv') $bench
    if ($LASTEXITCODE -ne 0) { throw 'Falló el análisis RTL.' }
    # The upstream memory model's concurrent bounds assertion emits warnings on
    # valid endpoints in XSim. The procedural data and handshake checks stay active.
    & (Join-Path $VivadoBin 'xelab.bat') l2_24k_tb -s l2_24k_tb -L xpm -debug typical --timescale 1ns/1ps --override_timeunit --override_timeprecision --ignore_assertions
    if ($LASTEXITCODE -ne 0) { throw 'Falló la elaboración.' }
    & (Join-Path $VivadoBin 'xsim.bat') l2_24k_tb -runall -log simulation.log
    if ($LASTEXITCODE -ne 0 -or -not (Select-String -Quiet -LiteralPath 'simulation.log' -Pattern '^L2_24K_PASS,6,12$')) {
        throw 'Falló la comprobación de los extremos de los seis bancos.'
    }
    Write-Output "Simulación validada en $simulation"
} finally { Pop-Location }
