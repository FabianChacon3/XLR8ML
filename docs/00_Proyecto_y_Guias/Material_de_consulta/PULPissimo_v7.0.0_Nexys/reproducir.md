# Reproducir PULPissimo v7.0.0 en la Nexys A7-100T

Este procedimiento recrea la configuración de referencia de PULPissimo con 576 KiB de L2, CV32E40P, FPU activa, HWPE deshabilitado y relojes de núcleo y SoC de 10 y 5 MHz. Docker prepara las fuentes y Vivado 2024.2 en Windows genera los IP de reloj y el top para `xc7a100tcsg324-1`. Se necesita la definición de placa `digilentinc.com:nexys-a7-100t:part0:1.0` en Vivado. [Resultado de cabida del ensayo](../../03_Comparacion_NEORV32_PULPissimo.md#preparación-del-destino-pulpissimo) · [Fuentes oficiales](https://github.com/pulp-platform/pulpissimo/tree/v7.0.0/fpga/pulpissimo-nexys)

## Preparar el checkout y los scripts FPGA

Abre PowerShell en esta carpeta de evidencia. El checkout se prepara en una carpeta temporal nueva. El ensayo usó Bender 0.22.0, sus dependencias fijadas y la imagen de Docker IIC-OSIC-TOOLS ya disponible en el proyecto. [Pins históricos](Bender.local) · [Revisiones resueltas](Bender.lock) · [Bender 0.22.0](https://github.com/pulp-platform/bender/releases/tag/v0.22.0)

```powershell
$pulpEvidence = (Get-Location).Path
$pulpScratch = Join-Path ([IO.Path]::GetTempPath()) ('pulpissimo-nexys-v7-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Path $pulpScratch | Out-Null
$pulpRepo = Join-Path $pulpScratch 'pulpissimo'
git clone --depth 1 --branch v7.0.0 https://github.com/pulp-platform/pulpissimo.git $pulpRepo
if ($LASTEXITCODE -ne 0) { throw 'Falló el checkout de PULPissimo.' }
$pulpRev = git -C $pulpRepo rev-parse HEAD
if ($pulpRev -ne '6b30c654927e704e70ff2bce4ce2d9e10e3895bd') { throw 'Revisión de PULPissimo inesperada.' }
Copy-Item -LiteralPath (Join-Path $pulpEvidence 'Bender.lock'),(Join-Path $pulpEvidence 'Bender.local') -Destination $pulpRepo

$pulpAsset = 'bender-0.22.0-x86_64-linux-gnu-ubuntu20.04.tar.gz'
$pulpAssetPath = Join-Path $pulpScratch $pulpAsset
$pulpAssetUrl = "https://github.com/pulp-platform/bender/releases/download/v0.22.0/$pulpAsset"
Invoke-WebRequest -UseBasicParsing -Uri $pulpAssetUrl -OutFile $pulpAssetPath
$pulpAssetSha = (Get-FileHash -Algorithm SHA256 -LiteralPath $pulpAssetPath).Hash
if ($pulpAssetSha -ne '0F5B2C5E9F822EA8A6FA98DB2526DA92ECA98C1A52FDB316E168B0FC65E30AB1') { throw 'Huella de Bender inesperada.' }

$pulpImage = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c'
docker run --rm --pull=never --mount "type=bind,source=$pulpScratch,target=/pkg" `
  --env GIT_TERMINAL_PROMPT=0 --env GIT_CONFIG_COUNT=2 `
  --env GIT_CONFIG_KEY_0=safe.directory --env GIT_CONFIG_VALUE_0=/pkg/pulpissimo `
  --env GIT_CONFIG_KEY_1=url.https://github.com/.insteadOf --env GIT_CONFIG_VALUE_1=git@github.com: `
  --workdir /pkg/pulpissimo --entrypoint /bin/bash $pulpImage `
  -lc 'set -e; tar -xzf /pkg/bender-0.22.0-x86_64-linux-gnu-ubuntu20.04.tar.gz bender; chmod +x bender; mkdir -p fpga/pulpissimo/tcl/generated; ./bender script vivado -t fpga -t xilinx > fpga/pulpissimo/tcl/generated/compile.tcl'
if ($LASTEXITCODE -ne 0) { throw 'Falló la generación de Tcl FPGA.' }

$pulpLockSha = (Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $pulpRepo 'Bender.lock')).Hash
if ($pulpLockSha -ne '8BBACA4E5E57E95AEB98FF1502B2DD88E050E7EF5A3B4BCCFE211E73EA66159A') { throw 'Cambió el lock.' }
```

La primera resolución requiere red para recuperar los repositorios públicos. El ensayo generó el Tcl en una segunda invocación de Bender cuando el checkout de `cluster_interconnect` ya estaba en su revisión fijada. Git había intentado bajar el submódulo MATLAB `export_fig` dentro de `tb/`. Si ocurre ese fallo, vuelve a ejecutar el comando de Docker sobre la misma carpeta. Los fuentes FPGA del Tcl se generaron sin ese submódulo. [Diagnóstico y huellas de la generación](diagnostico.txt)

## Aplicar las adaptaciones del ensayo

El parche Windows usa las rutas de Bender para excluir los módulos reemplazados, limita el paralelismo, conserva los reportes y termina el flujo en implementación. El parche en `pulp_soc` convierte explícitamente la máscara de latencia AXI al tipo del campo, con el mismo valor. El SystemVerilog añadido proviene de `tech_cells_generic` en `63da15065d2270788634562bb2240514a70f76cc`. Conserva el encabezado Solderpad Hardware License 0.51 y excluye las dos definiciones de reloj que ya aporta el diseño. [Parche Windows](pulpissimo-v7-windows.patch) · [Parche AXI](pulp-soc-v3-enum.patch) · [Celdas Xilinx](pulp_clock_legacy_xilinx.sv)

```powershell
$pulpTopPatch = Join-Path $pulpEvidence 'pulpissimo-v7-windows.patch'
git -C $pulpRepo apply --check $pulpTopPatch
if ($LASTEXITCODE -ne 0) { throw 'No aplica el parche de Windows.' }
git -C $pulpRepo apply $pulpTopPatch
if ($LASTEXITCODE -ne 0) { throw 'Falló el parche de Windows.' }

$pulpSoc = @(Get-ChildItem -LiteralPath (Join-Path $pulpRepo '.bender/git/checkouts') -Directory -Filter 'pulp_soc-*')
if ($pulpSoc.Count -ne 1) { throw 'Se esperaba un checkout de pulp_soc.' }
$pulpSocPath = $pulpSoc[0].FullName.Replace('\','/')
$pulpSocGit = @('-c', "safe.directory=$pulpSocPath", '-C', $pulpSocPath)
$pulpSocRev = git @pulpSocGit rev-parse HEAD
if ($pulpSocRev -ne '600e595a054f9e12eafa39aa981031feae1b2992') { throw 'Revisión de pulp_soc inesperada.' }
$pulpEnumPatch = Join-Path $pulpEvidence 'pulp-soc-v3-enum.patch'
git @pulpSocGit apply --check $pulpEnumPatch
if ($LASTEXITCODE -ne 0) { throw 'No aplica el parche del enum.' }
git @pulpSocGit apply $pulpEnumPatch
if ($LASTEXITCODE -ne 0) { throw 'Falló el parche del enum.' }
$pulpBoard = Join-Path $pulpRepo 'fpga/pulpissimo-nexys'
Copy-Item -LiteralPath (Join-Path $pulpEvidence 'pulp_clock_legacy_xilinx.sv') -Destination (Join-Path $pulpBoard 'rtl')

$pulpCompile = Join-Path $pulpRepo 'fpga/pulpissimo/tcl/generated/compile.tcl'
$pulpTcl = [IO.File]::ReadAllText($pulpCompile)
$pulpDockerRoot = 'set ROOT "/pkg/pulpissimo"'
if (-not $pulpTcl.Contains($pulpDockerRoot)) { throw 'Raíz de Bender inesperada.' }
$pulpWindowsRoot = 'set ROOT [file normalize [file join [file dirname [info script]] .. .. .. ..]]'
[IO.File]::WriteAllText($pulpCompile, $pulpTcl.Replace($pulpDockerRoot, $pulpWindowsRoot), [Text.UTF8Encoding]::new($false))
```

## Regenerar los XCI y comprobar la cabida

Los dos XCI se generan con los scripts de reloj del target. Usa el ejecutable de Vivado 2024.2 instalado en Windows. El período de entrada es 10 ns y los parámetros de la placa se pasan a los tres scripts del ensayo. [Parámetros y huellas de los XCI](diagnostico.txt)

```powershell
$pulpVivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat'
$env:BOARD = 'nexys'
$env:XILINX_PART = 'xc7a100tcsg324-1'
$env:XILINX_BOARD = 'digilentinc.com:nexys-a7-100t:part0:1.0'
$env:rev = 'nexysA7-100T'
$env:FC_CLK_PERIOD_NS = '100'
$env:PER_CLK_PERIOD_NS = '200'
$env:SLOW_CLK_PERIOD_NS = '30517'
$env:BENDER = '1'
foreach ($pulpClock in @('xilinx_clk_mngr', 'xilinx_slow_clk_mngr')) {
    Push-Location -LiteralPath (Join-Path $pulpBoard "ips/$pulpClock")
    try {
        & $pulpVivado -mode batch -nojournal -log "$pulpClock.log" -source tcl/run.tcl
        if ($LASTEXITCODE -ne 0) { throw "Falló el IP de reloj $pulpClock." }
        if (-not (Test-Path -LiteralPath "$pulpClock.srcs/sources_1/ip/$pulpClock/$pulpClock.xci")) {
            throw "Falta el XCI de $pulpClock."
        }
    } finally {
        Pop-Location
    }
}

Push-Location -LiteralPath $pulpBoard
try {
    & $pulpVivado -mode batch -nojournal -log pulpissimo-win-historic.log -source tcl/run.tcl
    $pulpStatus = $LASTEXITCODE
} finally {
    Pop-Location
}
"Vivado terminó con código $pulpStatus"
```

La corrida de referencia completa síntesis y genera `reports/pulpissimo-nexys.utilization_synth.rpt`. La implementación termina en la comprobación `UTLZ-1` antes de colocar. El diseño requiere 144 teselas BRAM36 y el dispositivo ofrece 135. Comprueba esa causa en `pulpissimo-nexys.runs/impl_1/runme.log` y revisa el resto de recursos en el informe de síntesis. [Utilización archivada](utilizacion_sintesis.rpt) · [Log de implementación](implementacion.log)
