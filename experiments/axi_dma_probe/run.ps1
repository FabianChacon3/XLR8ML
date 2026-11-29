param(
    [string]$ProjectRoot = (Join-Path $PSScriptRoot '../..'),
    [string]$Image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat'
)

$ErrorActionPreference = 'Stop'
$project = (Resolve-Path -LiteralPath $ProjectRoot).Path
$vendor = Join-Path $project 'vendor'
$archive = Join-Path $vendor 'neorv32-6232d44c.tar.gz'
$echo = Join-Path $project 'experiments/axi_echo'
$runner = Join-Path $project 'experiments/axi_gemm'
$echoRtl = Join-Path $echo 'xlr8ml_axi_echo.vhd'

foreach ($path in @($archive, $echoRtl, $Vivado, (Join-Path $runner 'build_firmware.sh'))) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing file: $path" }
}

$runId = [guid]::NewGuid().ToString('N').Substring(0, 10)
$tempRoot = (Resolve-Path -LiteralPath ([System.IO.Path]::GetTempPath())).Path
$runLeaf = "xd-$runId"
$scratch = Join-Path $tempRoot $runLeaf
$build = Join-Path $scratch 'firmware'
New-Item -ItemType Directory -Path $build -Force | Out-Null
$log = Join-Path $scratch 'simulation.log'
$utf8 = [System.Text.UTF8Encoding]::new($false)

try {
    $dockerArgs = @(
        'run', '--rm', '--pull=never', '--network', 'none',
        '--mount', "type=bind,source=$PSScriptRoot,target=/experiment,readonly",
        '--mount', "type=bind,source=$runner,target=/runner,readonly",
        '--mount', "type=bind,source=$vendor,target=/vendor,readonly",
        '--mount', "type=bind,source=$build,target=/out",
        '--env', "XLR8ML_DOCKER_IMAGE=$Image",
        '--env', 'XLR8ML_GCC_EFFORT=-O3',
        '--entrypoint', '/bin/bash', $Image, '-lc', 'bash /runner/build_firmware.sh'
    )
    & docker @dockerArgs
    if ($LASTEXITCODE -ne 0) { throw 'Firmware build failed.' }

    & tar.exe -xzf $archive -C $scratch
    if ($LASTEXITCODE -ne 0) { throw 'NEORV32 extraction failed.' }
    $core = Join-Path $scratch 'neorv32'
    $bench = Join-Path $core 'sim/neorv32_tb.vhd'
    Copy-Item -LiteralPath (Join-Path $build 'neorv32_imem_image.vhd') -Destination (Join-Path $core 'rtl/core')
    Copy-Item -LiteralPath $echoRtl -Destination (Join-Path $core 'sim')
    & python (Join-Path $echo 'prepare_testbench.py') $bench
    if ($LASTEXITCODE -ne 0) { throw 'Echo testbench setup failed.' }
    & python (Join-Path $PSScriptRoot 'prepare_testbench.py') $bench
    if ($LASTEXITCODE -ne 0) { throw 'DMA testbench setup failed.' }

    Push-Location -LiteralPath $scratch
    try {
        & $Vivado -mode batch -nojournal -nolog -source (Join-Path $PSScriptRoot 'run_xsim.tcl') -tclargs $core |
            Tee-Object -FilePath $log
        if ($LASTEXITCODE -ne 0) { throw 'Vivado XSim failed.' }
    } finally {
        Pop-Location
    }
    [System.IO.File]::WriteAllText($log, [System.IO.File]::ReadAllText($log), $utf8)
    & python (Join-Path $PSScriptRoot 'summarize.py') $scratch
    if ($LASTEXITCODE -ne 0) { throw 'DMA echo validation failed.' }

    $result = Join-Path $PSScriptRoot "results/dma-echo-O3-$runId"
    New-Item -ItemType Directory -Path $result -Force | Out-Null
    Copy-Item -LiteralPath $log, (Join-Path $scratch 'summary.csv'), (Join-Path $build 'compiler.txt') -Destination $result
    $hashes = foreach ($path in @($echoRtl, $bench, (Join-Path $PSScriptRoot 'run_xsim.tcl'))) {
        $hash = Get-FileHash -Algorithm SHA256 -LiteralPath $path
        '{0}  {1}' -f $hash.Hash.ToLowerInvariant(), (Split-Path -Leaf $path)
    }
    [System.IO.File]::WriteAllLines((Join-Path $result 'rtl.sha256'), $hashes, $utf8)
    Write-Output "Results in $result"
} catch {
    Write-Warning "Diagnostics in $scratch"
    throw
}

$resolvedScratch = Get-Item -LiteralPath $scratch
if ($resolvedScratch.Name -eq $runLeaf -and $resolvedScratch.Parent.FullName -eq $tempRoot -and
        -not ($resolvedScratch.Attributes -band [System.IO.FileAttributes]::ReparsePoint)) {
    Remove-Item -LiteralPath $resolvedScratch.FullName -Recurse -Force
}
