[CmdletBinding()]
param(
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2',
    [string]$ResumeWork,
    [ValidateSet('all', 'implementation', 'power')][string]$Stage = 'all'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$out = Join-Path $PSScriptRoot 'results'
New-Item -ItemType Directory -Force -Path $out | Out-Null
$work = if ($ResumeWork) { (Resolve-Path -LiteralPath $ResumeWork).Path } else {
    Join-Path $env:TEMP ('afib-unified-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
}
$tempRoot = [IO.Path]::GetFullPath($env:TEMP).TrimEnd('\') + '\'
if (-not $work.StartsWith($tempRoot, [StringComparison]::OrdinalIgnoreCase)) { throw 'Work directory must be under TEMP.' }
if (-not $ResumeWork) { New-Item -ItemType Directory -Path $work | Out-Null }
Write-Output "WORK_DIR=$work"

function Run-Vivado([string]$script, [string]$log, [string[]]$reports) {
    Push-Location -LiteralPath $work
    try {
        & $Vivado -mode batch -nojournal -log (Join-Path $work $log) -source (Join-Path $PSScriptRoot $script) -tclargs $Stage
        $rc = $LASTEXITCODE
    } finally {
        Pop-Location
        foreach ($name in @($log) + $reports) {
            $path = Join-Path $work $name
            if (Test-Path -LiteralPath $path) { Copy-Item -LiteralPath $path -Destination $out -Force }
        }
    }
    if ($rc -ne 0) {
        if ($script -eq 'build.tcl' -and (Test-Path (Join-Path $work 'xlr8ml-unified-a-nexys.bit'))) {
            Write-Warning "Vivado ended with $rc after exporting the bitstream. Checking available evidence."
        } else { throw "Vivado $script failed ($rc). Work directory: $work" }
    }
}

if ($Stage -ne 'power') {
    if (-not $ResumeWork) {
        & python -E -B (Join-Path $PSScriptRoot 'prepare.py') $work
        if ($LASTEXITCODE -ne 0) { throw 'Firmware preparation failed.' }
        $inc = (Join-Path $repo 'experiments/afib_real_e2e/firmware') -replace '\\','/'
        $flags = "-DAFIB_SCRATCHPAD=1 -DAFIB_HIGH_UTIL=1 -DAFIB_DENSE_CFU=1 -DZSCORE_MODE_XCFU=1 -I$inc"
        $options = @('ROM_KIB=64','AFIB_LANES=32','AFIB_OUT_CH=2','AFIB_VEC_ACCEL=2',"CFLAGS=$flags")
        & (Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1') -WorkDir $work `
            -Source (Join-Path $work 'main.c') -VitisRoot $VitisRoot -SimUart 0 -BuildOptions $options
        $rtl = Join-Path $work 'neorv32/rtl'
        Copy-Item -LiteralPath (Join-Path $repo 'experiments/afib_zscore_opt/neorv32_cpu_alu_cfu_zscore.vhd') `
            -Destination (Join-Path $rtl 'core/neorv32_cpu_alu_cfu.vhd') -Force
        $top = Join-Path $work 'xlr8ml_nexys_top.vhd'
        & python -E -B (Join-Path $repo 'experiments/afib_vec_transport/prepare-scratchpad.py') `
            $rtl (Join-Path $repo 'experiments/sdf_timing_sim/xlr8ml_nexys_top_rstsync.vhd') $top
        if ($LASTEXITCODE -ne 0) { throw 'Scratchpad staging failed.' }
        & python -E -B (Join-Path $PSScriptRoot 'observe.py') $top
        if ($LASTEXITCODE -ne 0) { throw 'Observation net staging failed.' }
    }
    $size = Join-Path $VitisRoot 'gnu/riscv/nt/riscv64-unknown-elf/bin/riscv64-unknown-elf-size.exe'
    & $size (Join-Path $work 'firmware/main.elf') | Set-Content -LiteralPath (Join-Path $out 'firmware-size.txt') -Encoding ascii
    if ($LASTEXITCODE -ne 0) { throw 'Firmware size failed.' }
    Run-Vivado 'build.tcl' 'implementation.log' @('utilization-routed.rpt','utilization-hierarchical.rpt',
        'timing-routed.rpt','drc-routed.rpt','cdc-routed.rpt','methodology-routed.rpt','route-status.rpt',
        'power-unified-cnn1.rpt','xsim-window.log')
    $bitName = 'xlr8ml-unified-a-nexys.bit'
    Copy-Item -LiteralPath (Join-Path $work $bitName) -Destination $out -Force
    $bitHash = (Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $out $bitName)).Hash.ToLowerInvariant()
    $elfHash = (Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $work 'firmware/main.elf')).Hash.ToLowerInvariant()
    @("$bitHash  $bitName", "$elfHash  main.elf") | Set-Content -LiteralPath (Join-Path $out 'xlr8ml-unified-a-nexys.sha256') -Encoding ascii
}
if ($Stage -ne 'implementation') {
    $bitName = 'xlr8ml-unified-a-nexys.bit'
    $workBit = (Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $work $bitName)).Hash
    $resultBit = (Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $out $bitName)).Hash
    $manifest = Get-Content -LiteralPath (Join-Path $out 'xlr8ml-unified-a-nexys.sha256')
    $workElf = (Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $work 'firmware/main.elf')).Hash
    if ($workBit -ne $resultBit -or $manifest[0].Split(' ')[0] -ne $workBit -or $manifest[1].Split(' ')[0] -ne $workElf) {
        throw 'The selected routed work directory does not match the published bitstream and firmware.'
    }
    if ($Stage -eq 'power') {
        Run-Vivado 'power.tcl' 'power.log' @('power-unified-cnn1.rpt','xsim-window.log')
    }
    & python -E -B (Join-Path $PSScriptRoot 'summarize.py') $out
    if ($LASTEXITCODE -ne 0) { throw 'Signoff summary validation failed.' }
}
if (-not (Test-Path -LiteralPath (Join-Path $work 'unified-routed.dcp'))) { throw 'Routed checkpoint was not produced.' }
Write-Output "Completed $Stage. Temporary work: $work"
