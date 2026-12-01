param(
    [string]$Image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [ValidateSet('O2','O3')] [string]$Optimization = 'O2',
    [string]$ProjectRoot = (Join-Path $PSScriptRoot '../..'),
    [ValidateRange(0,576)] [int]$VwwBlocks = 0,
    [ValidateSet('None','Grouped','Profile')] [string]$VwwPhaseMode = 'None',
    [ValidateRange(0,576)] [int]$VwwWeightReuse = 0,
    [ValidateRange(1,4)] [int]$VwwActivePixels = 4,
    [switch]$VwwCfu,
    [switch]$VwwPackedInt8,
    [switch]$VwwHybrid
)

$ErrorActionPreference = 'Stop'
$project = (Resolve-Path -LiteralPath $ProjectRoot).Path
$experiment = $PSScriptRoot
$benchArgs = @()
$simArgs = @()
$summaryArgs = @(9)
$resultPrefix = "gemm-k4-$Optimization"
if ($VwwHybrid) {
    if ($VwwBlocks -eq 0 -or $VwwPackedInt8 -or $VwwCfu -or $VwwActivePixels -ne 4 -or
            ($VwwWeightReuse -ne 0 -and $VwwWeightReuse -ne $VwwBlocks) -or $VwwPhaseMode -eq 'Grouped') {
        throw 'El ensayo híbrido VWW usa cuatro píxeles, un llenado de pesos, acumulados INT32 y perfil por fases.'
    }
    $VwwWeightReuse = $VwwBlocks
    $VwwPhaseMode = 'Profile'
}
if ($VwwBlocks -eq 0 -and ($VwwPhaseMode -ne 'None' -or $VwwWeightReuse -gt 0)) {
    throw 'Los modos de fases y residencia requieren una corrida VWW.'
}
if ($VwwWeightReuse -eq 0 -and $VwwActivePixels -ne 4) {
    throw 'ActivePixels requiere el banco de residencia de pesos.'
}
if ($VwwWeightReuse -gt 0 -and $VwwPhaseMode -ne 'None' -and -not $VwwHybrid) {
    throw 'El barrido de residencia mide las ventanas externas sin marcas de fase.'
}
if ($VwwCfu -and $VwwBlocks -eq 0) { throw 'VwwCfu requires a VWW run.' }
if ($VwwPackedInt8 -and $VwwBlocks -eq 0) { throw 'VwwPackedInt8 requiere una corrida VWW.' }
if ($VwwBlocks -gt 0) {
    $experiment = Join-Path $project 'experiments/vww_axi'
    $benchArgs = @('vww')
    $simArgs = @('300ms')
    $summaryArgs = @($VwwBlocks, (Join-Path $experiment 'reference.json'))
    $resultPrefix = "vww-k8-b$VwwBlocks-$Optimization"
    if ($VwwPhaseMode -ne 'None') {
        $resultPrefix += '-' + $VwwPhaseMode.ToLowerInvariant()
    }
    if ($VwwPhaseMode -eq 'Profile') {
        $summaryArgs += '--require-phases'
    }
    if ($VwwWeightReuse -gt 0) {
        $benchArgs += 'resident-b'
        $summaryArgs += @('--weight-reuse', $VwwWeightReuse, '--active-pixels', $VwwActivePixels)
        $resultPrefix += "-p$VwwActivePixels-r$VwwWeightReuse"
    }
    if ($VwwPackedInt8) {
        $benchArgs += 'packed-int8'
        $summaryArgs += @('--packed-int8', '--pipelined-int8')
        $resultPrefix += '-packed-int8-pipelined'
    }
    if ($VwwCfu) {
        $benchArgs += 'cfu'
        $summaryArgs += '--require-cfu'
        $resultPrefix += '-cfu'
    }
    if ($VwwHybrid) {
        $benchArgs += 'dma'
        $summaryArgs += '--hybrid'
        $resultPrefix += '-hybrid'
        $simArgs = @('400ms')
    }
}
$vendor = Join-Path $project 'vendor'
$archive = Join-Path $vendor 'neorv32-6232d44c.tar.gz'
$rtl = Join-Path $project 'experiments/kalagi_os4x4/systolic4x4_os.sv'
foreach ($path in @($archive, $rtl, $Vivado)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Archivo requerido ausente: $path" }
}

$runId = [guid]::NewGuid().ToString('N').Substring(0, 10)
$tempParent = (Resolve-Path -LiteralPath ([System.IO.Path]::GetTempPath())).Path
$runLeaf = "xg-$runId"
$scratch = Join-Path $tempParent $runLeaf
New-Item -ItemType Directory -Path $scratch | Out-Null
$build = Join-Path $scratch 'firmware'
New-Item -ItemType Directory -Path $build | Out-Null
$log = Join-Path $scratch 'simulation.log'
$utf8 = [System.Text.UTF8Encoding]::new($false)

try {
    $dockerArgs = @(
        'run', '--rm', '--pull=never', '--network', 'none',
        '--mount', "type=bind,source=$experiment,target=/experiment,readonly",
        '--mount', "type=bind,source=$PSScriptRoot,target=/runner,readonly",
        '--mount', "type=bind,source=$vendor,target=/vendor,readonly",
        '--mount', "type=bind,source=$build,target=/out",
        '--env', "XLR8ML_DOCKER_IMAGE=$Image",
        '--env', "XLR8ML_GCC_EFFORT=-$Optimization",
        '--env', "XLR8ML_VWW_BLOCKS=$VwwBlocks",
        '--env', "XLR8ML_VWW_PHASE_MODE=$($VwwPhaseMode.ToLowerInvariant())",
        '--env', "XLR8ML_VWW_WEIGHT_REUSE=$VwwWeightReuse",
        '--env', "XLR8ML_VWW_ACTIVE_PIXELS=$VwwActivePixels",
        '--env', "XLR8ML_VWW_CFU=$([int]$VwwCfu.IsPresent)",
        '--env', "XLR8ML_VWW_PACKED_INT8=$([int]$VwwPackedInt8.IsPresent)",
        '--env', "XLR8ML_VWW_HYBRID=$([int]$VwwHybrid.IsPresent)",
        '--entrypoint', '/bin/bash',
        $Image, '-lc', 'bash /runner/build_firmware.sh'
    )
    & docker @dockerArgs
    if ($LASTEXITCODE -ne 0) { throw 'Falló la compilación del firmware.' }

    & tar.exe -xzf $archive -C $scratch
    if ($LASTEXITCODE -ne 0) { throw 'Falló la extracción de NEORV32.' }
    $core = Join-Path $scratch 'neorv32'
    Copy-Item -LiteralPath (Join-Path $build 'neorv32_imem_image.vhd') -Destination (Join-Path $core 'rtl/core')
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'xlr8ml_axi_gemm.vhd') -Destination (Join-Path $core 'sim')
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'xlr8ml_vww_requant.vhd') -Destination (Join-Path $core 'sim')
    if ($VwwCfu) {
        $cfuRtl = Join-Path $experiment 'rtl/neorv32_cpu_alu_cfu.vhd'
        Copy-Item -LiteralPath $cfuRtl -Destination (Join-Path $core 'rtl/core')
    }
    & python (Join-Path $PSScriptRoot 'prepare_testbench.py') (Join-Path $core 'sim/neorv32_tb.vhd') @benchArgs
    if ($LASTEXITCODE -ne 0) { throw 'Falló la preparación del banco de pruebas.' }

    Push-Location -LiteralPath $scratch
    try {
        & $Vivado -mode batch -nojournal -nolog -source (Join-Path $PSScriptRoot 'run_xsim.tcl') -tclargs $core $rtl @simArgs |
            Tee-Object -FilePath $log
        if ($LASTEXITCODE -ne 0) { throw 'Falló Vivado XSim.' }
    } finally {
        Pop-Location
    }
    [System.IO.File]::WriteAllText($log, [System.IO.File]::ReadAllText($log), $utf8)
    & python (Join-Path $experiment 'summarize.py') $scratch @summaryArgs
    if ($LASTEXITCODE -ne 0) { throw 'La simulación no pasó las comprobaciones de datos y ciclos.' }

    $result = Join-Path $experiment "results/$resultPrefix-$runId"
    New-Item -ItemType Directory -Path $result -Force | Out-Null
    Copy-Item -LiteralPath $log, (Join-Path $scratch 'raw.csv'), (Join-Path $scratch 'summary.csv') -Destination $result
    foreach ($name in @('main.elf', 'main.asm', 'compiler.txt')) {
        Copy-Item -LiteralPath (Join-Path $build $name) -Destination $result
    }
    $rtlSources = @($rtl, (Join-Path $PSScriptRoot 'xlr8ml_axi_gemm.vhd'), (Join-Path $PSScriptRoot 'prepare_testbench.py'))
    if ($VwwPackedInt8) { $rtlSources += (Join-Path $PSScriptRoot 'xlr8ml_vww_requant.vhd') }
    if ($VwwCfu) { $rtlSources += $cfuRtl }
    $sources = foreach ($path in $rtlSources) {
        $hash = Get-FileHash -Algorithm SHA256 -LiteralPath $path
        '{0}  {1}' -f $hash.Hash.ToLowerInvariant(), (Split-Path -Leaf $path)
    }
    [System.IO.File]::WriteAllLines((Join-Path $result 'rtl.sha256'), $sources, $utf8)
    Write-Output "Resultados en $result"
} catch {
    Write-Warning "El directorio de diagnóstico quedó en $scratch"
    throw
}

$resolvedScratch = Get-Item -LiteralPath $scratch
if ($resolvedScratch.Name -eq $runLeaf -and $resolvedScratch.Parent.FullName -eq $tempParent -and
        -not ($resolvedScratch.Attributes -band [System.IO.FileAttributes]::ReparsePoint)) {
    Remove-Item -LiteralPath $resolvedScratch.FullName -Recurse -Force
}
