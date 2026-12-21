# Réplica de latencia CFU de Sainz

Este ensayo reproduce en GHDL/VUnit el banco `CFU_Complex_Latency_Multp` del artículo de Sainz-Estebanez, Martinez-Corral y Basterretxea. `Complex` es el nombre del banco que integra el núcleo NEORV32 y el acelerador. El reloj simulado es de 100 MHz. [Artículo DCIS 2024](https://doi.org/10.1109/DCIS62603.2024.10769177) · [Resultados y definición del banco en el repositorio de los autores](https://github.com/Unike267/Practices/blob/f1138700d5aa1dc5d8c87231b0ce9e6b886ba230/README.md#results)

## Qué lógica se ejecutó

`multp` toma dos enteros de 16 bits con signo, empaquetados en un registro de 32 bits y devuelve el producto escalar de 32 bits. Esta variante carece de FIFO. El firmware invoca la CFU desde el cauce de instrucciones del NEORV32 con una instrucción R3 del espacio `custom-0`, `funct3=010` y `funct7=1111111`. Los operandos viajan por `rs1`. En las cuatro invocaciones el firmware pasa cero como segundo operando de registro. [Operación en RTL](https://github.com/Unike267/Practices/blob/f1138700d5aa1dc5d8c87231b0ce9e6b886ba230/rtl/multp/multp.vhd#L23-L42) · [Firmware del banco](https://github.com/Unike267/Practices/blob/f1138700d5aa1dc5d8c87231b0ce9e6b886ba230/sw/CFU/main.c#L92-L110)

## Resultado y ventana de medición

| Medición | 1 | 2 | 3 | 4 |
| --- | ---: | ---: | ---: | ---: |
| `multp` por CFU, ciclos | 8 | 8 | 8 | 8 |

Los cuatro valores coinciden con los **8 ciclos** publicados para `multp`. El firmware pone `mcycle` en cero, ejecuta una instrucción CFU y lee el contador. El banco resta un ciclo siguiendo el criterio de los autores. GHDL registró `Test done` y terminó con estado 0. La prueba conserva la ventana de latencia del artículo y el resultado corresponde a una invocación de producto escalar de enteros. [Datos VUnit](cfu_multp.csv) · [Log GHDL](cfu_multp.log) · [Código del testbench](https://github.com/Unike267/Practices/blob/f1138700d5aa1dc5d8c87231b0ce9e6b886ba230/sim/CFU/tb_complex_mults_cfu.vhd#L137-L149)

## Cómo repetirlo

Se usaron `Practices` en el tag `DEF` y commit `f1138700d5aa1dc5d8c87231b0ce9e6b886ba230`, el submódulo `neorv32-setups` en `a9b61ded34987af30e4a7b9e15d4feb71151b004` y NEORV32 en `1da82dc370353871e0c30476d5ec94ada360b0e8`. La imagen usa GHDL 5.0.0-dev con backend mcode y VUnit 5.0.0.dev4. [Versiones completas](tool-versions.txt)

Con Docker Desktop activo, abre PowerShell en la carpeta que contiene esta guía y el script. El clon en una ruta temporal y la descarga inicial de la imagen requieren red.

```powershell
$cfuGuide = (Get-Location).Path
$cfuRun = Join-Path ([System.IO.Path]::GetTempPath()) ('sainz-cfu-' + [guid]::NewGuid().ToString('N'))
$cfuSource = Join-Path $cfuRun 'Practices'
$cfuOutput = Join-Path $cfuRun 'result'
$cfuImage = 'ghdl/vunit@sha256:5a1fd5d5cade45826109e8a9585d8699b9450985dd77bf599e23ea9e888543cc'

New-Item -ItemType Directory -Path $cfuRun, $cfuOutput | Out-Null
git -c core.autocrlf=false -c 'url.https://github.com/.insteadOf=git@github.com:' clone --branch DEF --recurse-submodules https://github.com/Unike267/Practices.git $cfuSource
if ($LASTEXITCODE -ne 0) { throw 'Falló la descarga del código de referencia.' }
if ((git -C $cfuSource rev-parse HEAD) -cne 'f1138700d5aa1dc5d8c87231b0ce9e6b886ba230') { throw 'La revisión descargada difiere de la del ensayo.' }
docker pull $cfuImage
if ($LASTEXITCODE -ne 0) { throw 'Falló la descarga de GHDL/VUnit.' }
docker run --rm --pull=never --network none `
    --mount "type=bind,source=$cfuSource,target=/input,readonly" `
    --mount "type=bind,source=$cfuGuide,target=/guide,readonly" `
    --mount "type=bind,source=$cfuOutput,target=/result" `
    --entrypoint bash $cfuImage /guide/run-in-container.sh
if ($LASTEXITCODE -ne 0) { throw "Falló el ensayo. Consulta $cfuOutput." }
Get-Content -LiteralPath (Join-Path $cfuOutput 'cfu_multp.csv')
```

El script copia el RTL y el banco a un directorio temporal dentro del contenedor, monta la imagen de programa `CFU-CSR-MP-LAT` distribuida por los autores y ejecuta VUnit/GHDL con un límite de 20 ms simulados. Los archivos nuevos se guardan en `$cfuOutput`. La referencia esperada son cuatro filas con 8 ciclos y el marcador `Test done`. [Script de reproducción](run-in-container.sh) · [Trabajo correspondiente en el CI de los autores](https://github.com/Unike267/Practices/blob/f1138700d5aa1dc5d8c87231b0ce9e6b886ba230/.github/workflows/Simulation.yml#L197-L218)