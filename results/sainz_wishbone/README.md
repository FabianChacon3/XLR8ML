# Latencia Wishbone en el banco de Sainz

Corrida de simulación del SoC NEORV32 incluido en los artefactos del artículo de Sainz-Estebanez et al. El reloj simulado es de 100 MHz. Se conserva el firmware de latencia `WISHBONE-LAT` distribuido por los autores. [Repositorio](https://github.com/Unike267/Practices) · [Banco del CI](https://github.com/Unike267/Practices/blob/DEF/.github/workflows/Simulation.yml)

## Resultados

| Variante | Ciclos por lectura del banco | Estado |
|---|---|---|
| `multp_wfifos` | 16, 14, 14, 14 | Terminó con estado 0 a 6,335495 ms simulados |
| `mult_wfifos` | 16, 14, 14, 14 | Terminó con estado 0 a 6,335495 ms simulados |
| `multp` | 16, 14, 14, 14 | Terminó con estado 0 a 6,335495 ms simulados |

La primera lectura de las tres variantes coincide con el valor de 16 ciclos del artículo para Wishbone Complex. Las siguientes tres dieron 14 ciclos. El testbench registra `mcycle` menos un ciclo según el criterio de los autores. Los valores describen este banco simulado y su firmware. [Registro de GHDL](wishbone.log) · [VUnit con canalización](tb_complex_multp_wfifos_wishbone.csv) · [VUnit sin canalización](tb_complex_mult_wfifos_wishbone.csv) · [VUnit sin FIFO](tb_complex_multp_wishbone.csv)

## Entorno y repetición

- `Practices` tag `DEF` y commit `f1138700d5aa1dc5d8c87231b0ce9e6b886ba230`.
- Submódulo `neorv32-setups` `a9b61ded34987af30e4a7b9e15d4feb71151b004`.
- Submódulo NEORV32 `1da82dc370353871e0c30476d5ec94ada360b0e8`.
- Imagen GHDL/VUnit `ghdl/vunit@sha256:5a1fd5d5cade45826109e8a9585d8699b9450985dd77bf599e23ea9e888543cc`.

En PowerShell, definir `$repo` como ruta absoluta a un directorio temporal nuevo y ejecutar lo siguiente. La opción `core.autocrlf=false` mantiene LF en los scripts. En la corrida original se corrigió una copia que ya tenía CRLF con `git -C $repo -c core.autocrlf=false checkout-index --all --force` antes de ejecutar el banco. Aplicar ese comando únicamente a una copia temporal desechable, pues sobrescribe archivos versionados de esa copia.

```powershell
$image = 'ghdl/vunit@sha256:5a1fd5d5cade45826109e8a9585d8699b9450985dd77bf599e23ea9e888543cc'
git -c core.autocrlf=false -c 'url.https://github.com/.insteadOf=git@github.com:' clone --branch DEF --recurse-submodules https://github.com/Unike267/Practices.git $repo
docker pull $image
docker run --rm --network none --mount "type=bind,source=$repo,target=/work" --workdir /work --entrypoint bash $image ./sim/test/test_wishbone_Complex_Latency.sh
```

El comando `docker run` reproduce el comando inicial del CI, que mueve la imagen de latencia al submódulo y genera VCD. El primer intento compiló las bibliotecas de VUnit y arrancó la simulación. Se detuvo el contenedor temporal y se reejecutó GHDL con las bibliotecas compiladas para reducir el costo de escribir ondas. Para repetir el comando medido, abrir Bash en un contenedor con la misma imagen y montaje. Si se parte de una copia nueva, preparar primero la imagen y las bibliotecas como sigue.

```bash
cd /work
cp rtl/mult/EMEM/sim/LATENCY/neorv32_application_image.vhd \
  neorv32-setups/neorv32/rtl/core/
cd sim/EMEM/complex-lat
python3 run.py --compile
```

La reejecución medida fue la siguiente, desde `/work/sim/EMEM/complex-lat`. El banco imprime por UART a 19200 baudios antes de medir. El límite de 12 ms permite completar ese mensaje inicial y acota el ensayo.

```bash
set -e
for variant in multp_wfifos mult_wfifos multp; do
  testbench=tb_complex_${variant}_wishbone
  ghdl --elab-run --std=08 --work=neorv32 \
    --workdir=vunit_out/ghdl/libraries/neorv32 \
    -Pvunit_out/ghdl/libraries/vunit_lib -Pvunit_out/ghdl/libraries/neorv32 \
    "$testbench" tb \
    '-grunner_cfg=active python runner : true,enabled_test_cases : test,output path : /tmp/,tb path : /work/sim/EMEM/complex-lat/,use_color : false' \
    --ieee-asserts=disable --assert-level=error --stop-time=12ms
  cp /tmp/log.csv /work/${testbench}.csv
  rm /tmp/log.csv
done
```
