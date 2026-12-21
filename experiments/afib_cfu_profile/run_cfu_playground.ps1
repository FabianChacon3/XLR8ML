param(
    [string]$Target = "digilent_arty",
    [string]$Image = "cfu-playground:latest",
    [switch]$Verilator,
    [int]$TimeoutSec = 240
)

$ErrorActionPreference = "Stop"
$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
$Proj = Join-Path $Here "proj_afib_cnn1"
$LogDir = Join-Path $Here "results\vexrisc-tflm"
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null

# Verificar Docker en modo Linux
docker info --format "{{.OSType}} | {{.ServerVersion}}" | Out-Host
if ($LASTEXITCODE -ne 0) {
    throw "Docker Desktop no esta activo en modo Linux."
}

if ($Verilator) {
    $logName = "verilator_afib_cnn1.log"
    $makeCmd = "timeout $TimeoutSec make PLATFORM=sim RUN_MENU_ITEMS='3 1' run"
} else {
    $logName = "renode_afib_cnn1.log"
    $makeCmd = "make TARGET=$Target RUN_MENU_ITEMS='3 1' run-renode"
}

$cmd = "cp -r /mnt/proj_afib_cnn1 /CFU-Playground/proj/proj_afib_cnn1 && cd /CFU-Playground/proj/proj_afib_cnn1 && $makeCmd"
docker run --rm -v "${Proj}:/mnt/proj_afib_cnn1:ro" -v "${LogDir}:/mnt/logs" $Image bash -c "$cmd 2>&1 | tee /mnt/logs/$logName; exit `${PIPESTATUS[0]}"
$ec = $LASTEXITCODE
if ($ec -ne 0) {
    Write-Warning "CFU Playground finalizo con codigo $ec (revisa $LogDir\$logName)."
}
exit $ec
