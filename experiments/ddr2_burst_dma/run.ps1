[CmdletBinding()]
param(
    [ValidateSet('sim', 'cpu', 'cnn1', 'mig-area', 'dma-area', 'link-area')][string]$Action = 'sim',
    [ValidateSet('bram', 'single', 'burst', 'direct')][string]$Cnn1Mode = 'burst',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2',
    [string]$MigPreset
)

$ErrorActionPreference = 'Stop'
$id = [guid]::NewGuid().ToString('N').Substring(0, 10)
$scratch = Join-Path ([IO.Path]::GetTempPath()) "ddr2-burst-$id"
New-Item -ItemType Directory -Path $scratch | Out-Null
Write-Output "Work and diagnostics in $scratch"

$preset = Join-Path $scratch 'ddr2-mig.prj'
if ($Action -ne 'dma-area') {
    # Same pinned preset and AXI width as the single-beat DDR2 transport.
    $boardRevision = 'd8d43ed9f3f7e367ee3de82782ed601d88305677'
    $presetSha = 'B3BD26E09A9DFCB47DE33FE70343C42B5EF7600849AC759C41CA3C1578707770'
    $original = Join-Path $scratch 'digilent-mig.prj'
    if ($MigPreset) {
        Copy-Item -LiteralPath $MigPreset -Destination $original
    } else {
        $path = 'new/board_files/nexys-a7-100t/D.0/1.3/mig.prj'
        Invoke-WebRequest -UseBasicParsing -Uri "https://raw.githubusercontent.com/Digilent/vivado-boards/$boardRevision/$path" -OutFile $original
    }
    if ((Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash -ne $presetSha) {
        throw 'The Digilent preset does not match the pinned revision and byte hash.'
    }
    $xml = [xml](Get-Content -LiteralPath $original -Raw)
    $xml.Project.ModuleName = 'ddr2_mig'
    $xml.Project.Controller.AXIParameters.C0_S_AXI_DATA_WIDTH = '32'
    $xml.Save($preset)
}

$log = Join-Path $scratch 'vivado.log'
$arguments = @($Action, $preset)
$modeNumber = @{ bram = 0; single = 1; burst = 2; direct = 3 }[$Cnn1Mode]
if ($Action -in 'cpu', 'cnn1') {
    $repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
    $archive = Join-Path $repo 'vendor/neorv32-6232d44c.tar.gz'
    $makefile = Join-Path $repo 'experiments/axi_gemm/firmware/Makefile'
    $firmwareBuilder = Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1'
    $firmware = Join-Path $scratch 'firmware'
    $main = Join-Path $PSScriptRoot 'firmware/main.c'
    $buildOptions = @('ROM_KIB=16')
    $scratchpad = Join-Path $repo 'experiments/afib_scratchpad'
    if ($Action -eq 'cnn1') {
        $main = Join-Path $scratchpad 'firmware/main.c'
        $buildOptions = @('ROM_KIB=64', 'AFIB_LANES=32', 'AFIB_OUT_CH=2',
            'AFIB_VEC_ACCEL=1', 'CFLAGS=-DAFIB_SCRATCHPAD=1 -DAFIB_DDR2_CNN1=1')
    }
    & $firmwareBuilder -WorkDir $scratch -Source $main -VitisRoot $VitisRoot -BuildOptions $buildOptions
    $imem = Join-Path $firmware 'neorv32_imem_image.vhd'
    $neo = Join-Path $scratch 'neorv32'
    $arguments += @($neo, $imem)
    if ($Action -eq 'cnn1') {
        $stagedTop = Join-Path $scratch 'xlr8ml_nexys_top.vhd'
        $boardTop = Join-Path $scratchpad 'xlr8ml_nexys_top.vhd'
        & python -E -B (Join-Path $scratchpad 'prepare-scratchpad.py') (Join-Path $neo 'rtl') $boardTop $stagedTop
        if ($LASTEXITCODE -ne 0) { throw 'Could not stage the scratchpad SoC.' }
        & python -E -B (Join-Path $PSScriptRoot 'prepare_cnn1.py') $stagedTop
        if ($LASTEXITCODE -ne 0) { throw 'Could not attach the DMA window in the CNN1 simulation.' }
        $arguments += @($modeNumber)
    }
}
$inputs = @(Get-ChildItem -LiteralPath $PSScriptRoot -File | Where-Object { $_.Extension -in '.ps1', '.tcl', '.sv', '.py' }).FullName
if ($Action -ne 'dma-area') { $inputs += @($original, $preset) }
if ($Action -in 'cpu', 'cnn1') { $inputs += @($archive, $imem, $makefile, $firmwareBuilder, $main) }
if ($Action -eq 'cpu') {
    $inputs += (Join-Path $PSScriptRoot '../ddr2_transport/ddr2_probe_soc.vhd')
}
if ($Action -eq 'cnn1') {
    $inputs += @(
        (Join-Path $scratchpad 'prepare-scratchpad.py'),
        (Join-Path $scratchpad 'xlr8ml_nexys_top.vhd'),
        (Join-Path $scratchpad 'xlr8ml_axi_conv1d_target.vhd'),
        (Join-Path $scratchpad 'xlr8ml_shared_dmem.vhd'),
        (Join-Path $repo 'experiments/afib_1d/conv1d_sliding_tile.sv'),
        (Join-Path $repo 'experiments/axi_gemm/xlr8ml_vww_requant.vhd'))
}
$hashes = Get-FileHash -LiteralPath $inputs | ForEach-Object {
    '{0}  {1}' -f $_.Hash.ToLowerInvariant(), (Split-Path -Leaf $_.Path)
}
Push-Location -LiteralPath $scratch
try {
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'run.tcl') -tclargs @arguments
    if ($LASTEXITCODE -ne 0) { throw "Vivado failed. Check $log" }
} finally {
    Pop-Location
}

$result = Join-Path $PSScriptRoot "results/$Action-$id"
if ($Action -eq 'sim') {
    $transcript = Get-Content -LiteralPath $log
    $period = @($transcript -match '^BURST_UI_PERIOD_PS,\d+$')
    $rows = @($transcript -match '^BURST_RESULT,(\d+,){6}\d+$')
    if ($period.Count -ne 1 -or $rows.Count -ne 10 -or
        -not ($transcript -contains 'DDR2_BURST_PASS') -or ($transcript -match 'Fatal:|ERROR:')) {
        throw "DDR2 burst verification failed. Check $log"
    }
    New-Item -ItemType Directory -Path $result | Out-Null
    @('single_beat,to_ddr,ddr_offset,bram_offset,bytes,transactions,ui_cycles') + ($rows -replace '^BURST_RESULT,', '') |
        Set-Content -LiteralPath (Join-Path $result 'transfers.csv') -Encoding ascii
    $period + @('DDR2_BURST_PASS') | Set-Content -LiteralPath (Join-Path $result 'status.txt') -Encoding ascii
} elseif ($Action -eq 'cnn1') {
    $transcript = Get-Content -LiteralPath $log
    if (-not ($transcript -contains "CNN1_DDR_PASS,$modeNumber") -or ($transcript -match 'Fatal:|ERROR:')) {
        throw "CNN1 DDR2 simulation failed. Check $log"
    }
    & python -B (Join-Path $PSScriptRoot 'validate_cnn1.py') $log
    if ($LASTEXITCODE -ne 0) { throw "CNN1 oracle validation failed. Check $log" }
    New-Item -ItemType Directory -Path $result | Out-Null
    $transcript -match '^(AFIB_E2E_RESULT|CNN1_DDR_INPUT|CNN1_DDR_FETCHED|CNN1_DDR_DIRECT_WRITES|CNN1_DDR_PASS),' |
        Set-Content -LiteralPath (Join-Path $result 'status.txt') -Encoding ascii
    Copy-Item -LiteralPath (Join-Path $firmware 'compiler.txt') -Destination $result
} elseif ($Action -eq 'cpu') {
    $transcript = Get-Content -LiteralPath $log
    if (-not ($transcript -contains 'DDR2_BURST_NEORV32_PASS') -or ($transcript -match 'Fatal:|ERROR:')) {
        throw "NEORV32 DDR2 burst smoke test failed. Check $log"
    }
    New-Item -ItemType Directory -Path $result | Out-Null
    'DDR2_BURST_NEORV32_PASS' | Set-Content -LiteralPath (Join-Path $result 'status.txt') -Encoding ascii
    Copy-Item -LiteralPath (Join-Path $firmware 'compiler.txt') -Destination $result
} else {
    $reports = @(Get-ChildItem -LiteralPath $scratch -Filter '*.rpt' -File)
    if ($reports.Count -ne 2) { throw "Missing area reports. Check $log" }
    New-Item -ItemType Directory -Path $result | Out-Null
    Copy-Item -LiteralPath $reports.FullName -Destination $result
}
Copy-Item -LiteralPath $log -Destination $result
$hashes | Set-Content -LiteralPath (Join-Path $result 'inputs.sha256') -Encoding ascii
Write-Output "Verified results in $result"
