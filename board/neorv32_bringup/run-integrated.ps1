[CmdletBinding()]
param(
    [ValidateSet('Vww','Echo','Gemm')] [string]$Firmware = 'Vww',
    [ValidateSet('O2','O3')] [string]$Optimization = 'O3',
    [ValidateRange(1,576)] [int]$Blocks = 16,
    [ValidateSet('Auto','Dsp')] [string]$Mapping = 'Dsp',
    [switch]$Simulate,
    [string]$OriginalProject = 'D:/TG_test',
    [string]$ProjectRoot = (Join-Path $PSScriptRoot '../..'),
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$Image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c'
)
$ErrorActionPreference = 'Stop'
$project = (Resolve-Path -LiteralPath $ProjectRoot).Path
$original = (Resolve-Path -LiteralPath $OriginalProject).Path
$workRel = 'rtl/system_integration/neorv32_vivado_ip_work'
$sourceWork = Join-Path $original $workRel
$mode = $Firmware.ToLowerInvariant()
$depth = if ($mode -eq 'gemm') { 4 } else { 8 }
$simUart = if ($Simulate) { 1 } else { 0 }
$runtime = '0'
if ($Simulate) {
    if ($mode -eq 'vww') {
        $runtime = '{0}ms' -f (2 + [Math]::Ceiling(0.9 * $Blocks))
    } elseif ($mode -eq 'echo') {
        $runtime = '8ms'
    } else {
        $runtime = '2ms'
    }
}
$scratch = Join-Path ([IO.Path]::GetTempPath()) ("xlr8ml-board-" + [guid]::NewGuid().ToString('N').Substring(0,10))
$copyWork = Join-Path (Join-Path $scratch 'TG_test') $workRel
$firmwareOut = Join-Path $scratch 'firmware'
New-Item -ItemType Directory -Path $copyWork,$firmwareOut | Out-Null
$copiedIp = Join-Path $copyWork 'packaged_ip'
Copy-Item -LiteralPath (Join-Path $sourceWork 'packaged_ip') -Destination $copiedIp -Recurse
Copy-Item -LiteralPath (Join-Path $sourceWork 'neorv32_TG') -Destination $copyWork -Recurse

$relativeImage = 'src/neorv32/neorv32_imem_image.vhd'
$inputs = @(Get-ChildItem -LiteralPath $copiedIp -File -Recurse)
$inputs += Get-ChildItem -LiteralPath $PSScriptRoot -File | Where-Object { $_.Extension -in '.ps1','.tcl','.sh','.vhd','.xdc','.py','.sv' }
$inputs += Get-Item -LiteralPath (Join-Path $project 'experiments/kalagi_os4x4/systolic4x4_os.sv')
$inputs | Get-FileHash | ForEach-Object { '{0}  {1}' -f $_.Hash.ToLowerInvariant(), $_.Path.Replace($scratch + '\','') } |
    Set-Content -Encoding ASCII -LiteralPath (Join-Path $scratch 'inputs.sha256')

$dockerArgs = @(
    'run', '--rm', '--pull=never', '--network', 'none',
    '--mount', "type=bind,source=$project,target=/project,readonly",
    '--mount', "type=bind,source=$PSScriptRoot,target=/board,readonly",
    '--mount', "type=bind,source=$firmwareOut,target=/out",
    '--entrypoint', '/bin/bash',
    $Image, '-lc', 'exec bash "$@"', 'board', '/board/build-board-firmware.sh', $mode, $Optimization, "$Blocks", $Image, "$simUart"
)
Write-Output "Build directory $scratch"
& docker @dockerArgs
if ($LASTEXITCODE -ne 0) { throw "Docker firmware build failed in $scratch." }
Copy-Item -LiteralPath (Join-Path $firmwareOut 'neorv32_imem_image.vhd') -Destination (Join-Path $copiedIp $relativeImage)
Get-FileHash -LiteralPath (Join-Path $firmwareOut 'neorv32_imem_image.vhd') |
    ForEach-Object { '{0}  neorv32_imem_image.vhd' -f $_.Hash.ToLowerInvariant() } |
    Set-Content -Encoding ASCII -LiteralPath (Join-Path $firmwareOut 'image.sha256')

Push-Location -LiteralPath $scratch
try {
    & $Vivado -mode batch -nojournal -log vivado-integration.log -source (Join-Path $PSScriptRoot 'build-integrated.tcl') -tclargs $PSScriptRoot $project $copiedIp $depth $runtime $Mapping.ToLowerInvariant() $mode
    if ($LASTEXITCODE -ne 0) { throw "Vivado integration build failed in $scratch." }
    if ($Simulate) {
        & python (Join-Path $PSScriptRoot 'validate-board.py') $mode (Join-Path $scratch 'vivado-integration.log') (Join-Path $project 'experiments/vww_axi/reference.json') $Blocks
        if ($LASTEXITCODE -ne 0) { throw "XSim validation failed in $scratch." }
    }
} finally {
    Pop-Location
}
Write-Output "Results in $scratch"

