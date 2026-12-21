# PULPissimo v7.0.0 con 24 KiB de L2 en la Nexys

La variante parte de la compilación PULPissimo de referencia y reduce solo la capacidad de L2 y sus ventanas de dirección. Conserva el CV32E40P, la FPU, los periféricos, HWPE deshabilitado y los relojes de núcleo y SoC de 10 y 5 MHz. Los 24 KiB igualan la capacidad configurada del NEORV32 base. PULPissimo usa seis bancos de RAM escribible, mientras que NEORV32 separa IMEM de 16 KiB y DMEM de 8 KiB. [Configuración de referencia](../reproducir.md) · [Comparación NEORV32 vs PULPissimo](../../../docs/01_Arquitectura_y_Decisiones.md)

## Ventanas de memoria

| Región | Inicio | Fin exclusivo | Capacidad |
| --- | --- | --- | ---: |
| Privado 0 | `0x1C000000` | `0x1C001000` | 4 KiB |
| Privado 1 | `0x1C008000` | `0x1C009000` | 4 KiB |
| Intercalada | `0x1C010000` | `0x1C014000` | 16 KiB |

Cada banco tiene 1.024 palabras de 32 bits. La variante conserva las tres direcciones base. El primer demultiplexor distingue las dos ventanas privadas para que no se decodifiquen los huecos como L2. Se conservan los 17 bits de dirección de palabra de uDMA porque los desplazamientos a los bancos siguen usando las direcciones originales. [Parche](l2-24k.patch) · [Huellas de entradas](inputs.sha256)

## Comprobación de los bancos en XSim

El banco aísla `l2_ram_multi_bank` con las macros XPM que usa el destino FPGA. Escribe patrones distintos en la primera y en la última palabra de cada banco. Verifica el handshake y coteja las 12 lecturas. El log terminó con `L2_24K_PASS,6,12`. El lanzador usa `--ignore_assertions` para la aserción concurrente del modelo SRAM externo que XSim reporta como incompatible. El banco comprueba respuestas y datos mediante condiciones procedimentales. La prueba accede directamente a los puertos de memoria. La comprobación del mapa mediante firmware del SoC y la comparativa de transporte siguen en el protocolo del sec. 6.3. [Banco](l2_24k_tb.sv) · [Log de simulación](simulation.log)

El banco `AXI-Echo` con el SoC completo compiló y elaboró en XSim 2024.2. Su ejecución quedó en 0 ps durante la inicialización, antes de que el firmware emitiera resultados. [Código y diagnóstico](../../../experiments/soc_echo_common/results/pulpissimo-xsim/README.md)

## Resultados de Vivado

| Configuración y etapa | LUT | FF | Teselas BRAM | DSP |
| --- | ---: | ---: | ---: | ---: |
| Referencia, 576 KiB, síntesis | 56.016 | 41.164 | 144 | 12 |
| Variante, 24 KiB, síntesis | 56.100 | 41.164 | 6 | 12 |
| Variante, 24 KiB, colocación | 53.748 | 41.097 | 6 | 12 |
| Variante, 24 KiB, enrutado | 53.748 | 41.097 | 6 | 12 |

Las cifras de síntesis incluyen los dos IP de reloj enlazados. La variante eliminó 138 teselas BRAM y pasó el DRC previo a colocación con cero errores. El checkpoint colocado usa el 84,78 % de las LUT del dispositivo. [Síntesis de 24 KiB](utilizacion_sintesis.rpt) · [Log](sintesis.log) · [Utilización colocada](utilizacion_colocada.rpt) · [Síntesis de referencia](../utilizacion_sintesis.rpt)

En el checkpoint colocado, Vivado informó WNS de +1,984 ns en el dominio TCK y WHS de −2,628 ns en el núcleo. El WNS del núcleo fue +12,061 ns. Estas holguras son estimaciones previas al enrutado. [Temporización colocada](temporizacion_colocada.rpt) · [Tcl para extraer informes del checkpoint](report-placed.tcl) · [Huellas de archivos](artifacts.sha256)

El enrutado completo terminó con cero redes fallidas. El informe final dio **WNS +2,306 ns** en TCK y **WHS −0,276 ns** en el dominio del núcleo, con 154 destinos que incumplen hold. El peor camino va del registro de umbral al contador de un temporizador APB. `check_timing` también registró 9.334 destinos internos sin restricciones completas. La variante resolvió el límite de capacidad de BRAM y su cierre temporal sigue pendiente. [Utilización enrutada](utilizacion_enrutada.rpt) · [Temporización final](temporizacion_enrutada.rpt) · [Cobertura de restricciones](check_timing.rpt) · [DRC final](drc_enrutado.rpt) · [Log de implementación](implementacion.log)

## Repetir la variante

Prepara el checkout de referencia hasta sintetizar los dos IP de reloj. Usa el checkout preparado en `$pulpRepo` y las variables del destino configuradas en la sesión de PowerShell. El preparador copia los productos de síntesis de cada reloj y escribe los cambios RTL en un directorio nuevo. El Tcl generado incluye las rutas absolutas del checkout y del directorio de trabajo. Su huella corresponde a las rutas del ensayo archivado. [Instructivo de referencia](../reproducir.md)

```powershell
$pulpVariant = Join-Path ([IO.Path]::GetTempPath()) ('pulp-l2-24k-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
$pulpVariantScripts = Join-Path $pulpEvidence 'l2_24k'
python (Join-Path $pulpVariantScripts 'prepare_l2_24k.py') $pulpRepo $pulpVariant
if ($LASTEXITCODE -ne 0) { throw 'Falló la preparación de la variante.' }
& (Join-Path $pulpVariantScripts 'simulate-l2.ps1') -Reference $pulpRepo -Work $pulpVariant

Push-Location -LiteralPath (Join-Path $pulpVariant 'fpga/pulpissimo-nexys')
try {
    & $pulpVivado -mode batch -nojournal -log l2-24k-vivado.log -source tcl/run.tcl
    if ($LASTEXITCODE -ne 0) { throw 'Vivado terminó con error.' }
} finally { Pop-Location }
```

