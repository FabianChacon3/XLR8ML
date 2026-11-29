# Costo de residencia de pesos B en la Nexys A7-100T

Comparé la implementación en Vivado 2024.2 de un banco B con la de cuatro bancos B de 32 bytes. Ambas corridas usan el mismo SoC y arreglo 4×4, K=8, mapeo en DSP, parte `xc7a100tcsg324-1`, restricciones de 100 MHz e imagen VWW de 16 bloques compilada con Docker/GCC `-O3` para UART físico. En la segunda corrida solo cambia el target AXI. El parche habilita los cuatro bancos con el mapa y selector que se comprobaron en XSim. [Parche](resident-b.patch) · [Imagen IMEM](neorv32_imem_image.vhd) · [Huellas de entradas](inputs.sha256) · [Compilador](compiler.txt)

| Métrica post-route | Un banco | Cuatro bancos | Diferencia |
| --- | ---: | ---: | ---: |
| LUT | 4.199 | 8.312 | +4.113 |
| Registros de slice | 3.170 | 3.986 | +816 |
| Teselas BRAM | 7 | 7 | 0 |
| DSP | 16 | 16 | 0 |
| WNS (ns) | 0,909 | 0,754 | -0,155 |
| WHS (ns) | 0,020 | 0,025 | +0,005 |

Las dos variantes cerraron temporización a **100 MHz**. La medición de un banco reprodujo las cifras de la implementación de referencia. La jerarquía del target GEMM con el arreglo pasó de 1.930 a 6.315 LUT y de 1.733 a 2.556 FF. La capacidad lógica adicional de los bancos es 96 bytes. Estas cifras corresponden a implementación del SoC integrado. La misma imagen de un banco se conserva en ambos casos para aislar el costo físico de la lógica. Los tiempos de ejecución de la variante residente corresponden al [barrido separado en XSim](../resident-b-O3/sweep.csv). [CSV](comparison.csv) · [Área de un banco](stock/utilization-routed.rpt) · [Temporización de un banco](stock/timing-routed.rpt) · [Área de cuatro bancos](resident/utilization-routed.rpt) · [Temporización de cuatro bancos](resident/timing-routed.rpt)

## Repetir la comparación

1. Prepara dos copias del IP y el directorio de fuentes de integración de la Nexys. Coloca la imagen `neorv32_imem_image.vhd` adjunta en `packaged_ip/src/neorv32` de ambas copias.
2. En la copia de cuatro bancos, aplica `resident-b.patch` al archivo `xlr8ml_axi_gemm_target.vhd`. Coteja los hashes de las entradas.
3. Desde dos carpetas de salida separadas, ejecuta la copia adjunta de `build-integrated.tcl` con Vivado 2024.2. Pasa las rutas absolutas a las fuentes de placa, al proyecto XLR8ML y al IP copiado como los tres primeros argumentos de Tcl. Los tres siguientes argumentos son `8 0 dsp`. [Tcl usado](build-integrated.tcl) · [Flujo de integración de placa](../../../../board/neorv32_bringup/README.md)

La comparación guarda reportes de implementación. La validación de la Nexys sigue el procedimiento de placa.
