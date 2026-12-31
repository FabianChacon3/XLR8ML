# Auditoría del experimento de geometría Conv1D

Para continuar el trabajo, consultar la [lista de tareas con procedimientos y criterios de cierre](PLAN_DE_TRABAJO.md).

29 de diciembre de 2026 · Rama `experiment/afib-array-geometry` · Base `baf55c493f498408f8ce5748a6d7b854f7c80963`

**Decisión recomendada.** Mantener la referencia actual y conservar B y C como variantes experimentales. La comparación de las tres redes es válida para Auto-Tile y las muestras ensayadas. El despacho manual tiene fallos reproducibles. Queda abierta la atribución de la latencia a la CPU, al transporte y al motor.

## Hallazgos que impiden dar por cerrada la validación

1. **Alta prioridad. Escritura fuera de destino en modo manual, heredada de A.** Con dos posiciones, cuatro canales de salida y destino `0x8000FFFC`, la orden manual acepta una transferencia que necesita dos direcciones de palabra. La segunda escritura vuelve a `0x80000000`. Allí el patrón `A5A5A5A5` cambió a `A5A50402` en A y a `08060402` en C. El control Auto-Tile devolvió `SLVERR` en ambas. El [cálculo manual](xlr8ml_axi_conv1d_target_v2.vhd#L1321) reserva una palabra por cada dos posiciones, aunque el [generador de direcciones](xlr8ml_axi_conv1d_target_v2.vhd#L810) avanza según los canales y la posición. [La referencia](../afib_multichannel_autotile/xlr8ml_axi_conv1d_target_v2.vhd#L1306) contiene el mismo cálculo. Probar la última dirección realmente escrita, incluyendo posición, grupo y salto para 2, 4, 8 y 16 canales. Toda orden inválida debe rechazarse antes de tocar DMEM.
2. **Alta prioridad. B acepta una orden manual que no completa.** Con destino válido y cuatro canales, B conservó las dos palabras iniciales y `done=0` tras 256 consultas. A y C terminaron. [B guarda la primera pareja](xlr8ml_axi_conv1d_target_v2.vhd#L803) y espera otra. El [despacho manual](xlr8ml_axi_conv1d_target_v2.vhd#L1326) solo admite grupo cero. Se debe definir el contrato manual multicanal, completar la orden o rechazarla explícitamente y comprobar que la siguiente orden funciona.
3. **Cobertura de alineación.** El [motor](conv1d_sliding_tile_v2.sv#L317) registra la posición y captura en el mismo flanco una alineación derivada de la posición anterior. El [banco que pasó](tb_geometry.sv#L58) usa inicios múltiplos de 16. El [README](README.md) documenta el fallo previo con un inicio arbitrario. Sigue pendiente reproducir y resolver ese caso o limitar y validar las posiciones admitidas.

Estas pruebas se hicieron en DMEM simulada. Las redes usan el registro de arranque de capa de [CNN1](../afib_real_e2e/firmware/main.c#L200), [CNN4](../afib_multichannel_autotile/firmware/cnn4_autotile_main.c#L104) y [HAR](../afib_multichannel_autotile/firmware/har_autotile_main.c#L101). Esa ruta [comprueba el tamaño de la capa completa](xlr8ml_axi_conv1d_target_v2.vhd#L1381).

### Evidencia nueva de XSim 2024.2

| Variante y registro | Fin manual con destino válido | Palabra en +0x3000 | Palabra en +0x3004 | Prueba en el extremo superior |
| --- | --- | --- | --- | --- |
| [A · 32×2 original](auditoria_manual/A.txt) | Sí | A5A50201 | A5A50402 | Alteró dos bytes al inicio |
| [B · 32×2 agrupado](auditoria_manual/B.txt) | Sin fin en 256 consultas | A5A5A5A5 | A5A5A5A5 | Omitida por el bloqueo |
| [C · 16×4](auditoria_manual/C.txt) | Sí | 04030201 | 08060402 | Alteró cuatro bytes al inicio |

Para repetir el diagnóstico, usar copias temporales de [edges.tcl](edges.tcl) y [tb_transport_edges.vhd](tb_transport_edges.vhd). Sustituir desde el comentario `-- Configure requant parameters` hasta el final por el [estímulo](auditoria_manual/estimulo.vhd.txt). Solo para A, retirar la línea `exit when trial=1 and CHANNELS/=4;` para ejecutar el segundo caso. Copiar junto al Tcl el motor y el periférico de `afib_multichannel_autotile` para A o de este directorio para B y C. Fijar `root` a la raíz del repositorio, el tiempo de simulación a `100us` y actualizar el orden de compilación de `sim_1` antes de lanzar. Ejecutar en un directorio nuevo por variante con `vivado.bat -mode batch -nojournal -log simulation.log -source edges.tcl -tclargs . 32 2` o terminar en `16 4` para C. La marca `AUDIT_COMPLETE` indica fin del diagnóstico. El veredicto depende de `AUDIT_DONE`, las respuestas AXI y los datos leídos.

## Cumplimiento de los seis pasos del plan

| Paso del [plan original](README.md#secuencia-de-implementación-y-pruebas) | Comprobado | Pendiente |
| --- | --- | --- |
| 1. Aislar y reproducir A | Rama y corridas separadas. Sin cambios en archivos históricos de Git. RTL limpio de A idéntico al original. Huellas coincidentes de CPU, CFU, envoltorios, puente y binario comparable por objetivo. | El experimento sigue sin seguimiento en Git. Registrar la revisión experimental y la huella del XDC, además del comando completo del lanzador. |
| 2. Medir A por capa | Contadores globales en las tres redes. Perfiles de motor por capa para CNN4 en A y C, con latencia idéntica a sus corridas limpias. | Desglosar por capa copia de pesos, configuración MMIO, consultas de estado, esperas, recuantización, escritura, bloqueos y solapamiento. Incluir B y las demás redes. Medir el coste de instrumentar el firmware. |
| 3. Agrupar escrituras en B | Coinciden las escrituras previstas, los resultados finales y los ciclos de A en Auto-Tile. B añade 112 LUT y 516 FF al SoC. | Resolver el bloqueo manual. Medir qué escrituras coinciden con el cálculo. B comparte RTL generalizado con C. Para atribuir el área solo al agrupador, comparar el mismo 32×2 con agrupación activada y desactivada. |
| 4. Implementar C | 16×4, 64 productos en paralelo, anillo de 512 palabras, cuatro pesos y cuatro recuantizadores. Auto-Tile probado. | Cerrar límites y alineación manual. Incluir reinicio con una salida pendiente. |
| 5. Validar y enrutar | 12 muestras por variante, cero diferencias en logits. Pruebas unitarias y de transporte. Tres implementaciones de SoC a 100 MHz. | Comparar INT32 e INT8 de cada capa real con referencia independiente. Revisar avisos y reproducir el cierre con las configuraciones de despliegue. Medir en placa y evaluar energía por inferencia. |
| 6. Documentar y decidir | Resumen, registros, informes de área y temporización. Estimación por capa abajo. | Añadir MAC útiles, esperas y errores al consolidado. Exigir matriz completa, longitud exacta de contadores y cobertura de trazas en los validadores. Dejar 8×8 y selector para una decisión posterior. |

## Contraste independiente de la evidencia archivada

Se cotejaron las 14 filas de [summary.csv](results/summary.csv) con nueve simulaciones limpias, dos con perfil y tres implementaciones. Se verificaron por registro el número de muestras, los resúmenes, los ciclos medios, los 11 contadores RTL y los tres de memoria. Para los perfiles se reconstruyeron los CSV desde las teselas. Se revisaron las huellas de los manifiestos y de los binarios comparables que excluyen el identificador GNU de compilación. Las dos carpetas incompletas `A/cnn4_at/dbbd6734` y `C/cnn4_at/f03b03ea` quedan fuera. Esta auditoría volvió a simular los casos manuales y usó los informes existentes para las redes y el enrutado.

| Red | Muestras distintas | Ciclos A y B | Ciclos C | Cambio de C frente a A | Escrituras Conv1D A → B y C |
| --- | ---: | ---: | ---: | ---: | ---: |
| CNN1, sin preprocesamiento | 3 | 103.686 | 129.936 | +25,32 % | 7.187 → 7.187 |
| CNN4 | 3 | 292.458 | 290.799 | −0,57 % | 17.483 → 11.307 |
| HAR | 6 | 72.168 | 69.459 | −3,75 % | 1.792 → 896 |

El [banco INT32](results/unit/9d93c8ba/simulation.log) verificó 1.440 teselas y 86.400 acumulados de C. Los bancos de [B](results/edges/B/9569dd34/simulation.log) y [C](results/edges/C/1363adeb/simulation.log) verificaron cada uno 56 capas Auto-Tile con una entrada y K=1, más 83 casos vectoriales. La paridad final de las 36 ejecuciones limpias cubre las mismas 12 entradas en tres variantes.

Los informes de [A](results/A/impl_unified/4c51f90a/timing-routed.rpt), [B](results/B/impl_unified/de5fc4b0/timing-routed.rpt) y [C](results/C/impl_unified/372f403e/timing-routed.rpt) presentan cero errores de enrutado y márgenes setup/hold de +0,183/+0,088, +0,074/+0,083 y +0,046/+0,092 ns respectivamente. C ahorra 1.146 LUT y 877 FF frente a A. Las tres usan 88 DSP y 26,5 BRAM. Hay una implementación por variante con firmware CNN1 y CFU Z2. La [selección de CFU](run.ps1#L48) de las simulaciones por defecto es distinta. Persisten advertencias [DRC](results/C/impl_unified/372f403e/drc-routed.rpt), entre ellas CFGBVS-1 y CHECK-3, y de [metodología](results/C/impl_unified/372f403e/methodology-routed.rpt). Revisarlas antes de pasar a placa.

## Qué se aprendió sobre el transporte y la geometría

**Menos escrituras dejaron igual la latencia de B.** En CNN4, el puerto B, incluidos los operadores vectoriales, pasó de 32.414 a 26.238 escrituras. Se mantuvieron 104.892 bytes escritos y 38.293 lecturas. La causa exacta del empate de ciclos sigue abierta. El solapamiento propuesto en el README es una hipótesis. Los contadores de servicio AXI acumulan ciclos y no separan órdenes y consultas. La agrupación ocurre en el periférico de XLR8ML con un puerto de memoria de 32 bits. El experimento conserva el núcleo NEORV32 y el ancho de AXI.

**Quedan 70.178 ciclos por desglosar en CNN4 A.** El [firmware](../afib_multichannel_autotile/firmware/cnn4_autotile_main.c#L82) registra 199.764 ciclos de convolución y el controlador acumula 129.586 ciclos activos. La diferencia equivale al 24,0 % de la inferencia. Hace falta medir qué parte corresponde a preparación y control. El sondeo puede coincidir con el cálculo. Sumar ventanas superpuestas sobreestimaría el coste.

**Estimación para alternar arreglos en CNN4.** En los perfiles de [A](results/A/cnn4_at/0a47cabc/layers.csv) y [C](results/C/cnn4_at/9bb1001c/layers.csv), las 29 capas repiten los mismos tiempos en las tres muestras. Sumando precarga, RUN y otros ciclos del motor, A gana en las capas 1 a 11 con 18.899 frente a 31.927 ciclos. C gana en las capas 12 a 29 con 67.122 frente a 85.076. Elegir el mínimo por capa da **86.021 ciclos de motor** frente a 99.049 de C y 103.975 de A. El ahorro ideal frente a C sería de 13.028 ciclos del motor, un 13,15 %, suponiendo cambio gratuito y tiempos de cada geometría intactos. El efecto en la inferencia completa requiere medir la interacción con recuantización, memoria y control.

**Orden recomendado.** Cerrar primero el contrato manual y la paridad por capa. Después medir el tiempo de CPU y los bloqueos del periférico. Con esa evidencia, valorar un selector y el coste de alimentar ocho pesos por ciclo para 8×8. Mantener la adopción en el proyecto principal como decisión separada.
