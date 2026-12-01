param(
    [ValidateRange(1,576)] [int]$Blocks = 576,
    [ValidateSet('O2','O3')] [string]$Optimization = 'O3',
    [string]$Image,
    [string]$Vivado,
    [ValidateSet('None','Grouped','Profile')] [string]$PhaseMode = 'None',
    [ValidateRange(0,576)] [int]$WeightReuse = 0,
    [ValidateRange(1,4)] [int]$ActivePixels = 4,
    [switch]$Cfu,
    [switch]$PackedInt8,
    [switch]$Hybrid
)

$ErrorActionPreference = 'Stop'
$parameters = @{ VwwBlocks = $Blocks; Optimization = $Optimization; VwwPhaseMode = $PhaseMode
                  VwwWeightReuse = $WeightReuse; VwwActivePixels = $ActivePixels }
if ($Cfu) { $parameters.VwwCfu = $true }
if ($PackedInt8) { $parameters.VwwPackedInt8 = $true }
if ($Hybrid) { $parameters.VwwHybrid = $true }
if ($PSBoundParameters.ContainsKey('Image')) { $parameters.Image = $Image }
if ($PSBoundParameters.ContainsKey('Vivado')) { $parameters.Vivado = $Vivado }

& (Join-Path $PSScriptRoot '../axi_gemm/run.ps1') @parameters
