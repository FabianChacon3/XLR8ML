# Plan cerrado del experimento de geometría Conv1D

Punto de partida del 29 de diciembre de 2026 · [Auditoría](AUDITORIA.md) · [Resultados de referencia](results/summary.csv)

Camino A cerrado el 29 de diciembre de 2026 usando evidencia existente. T01–T09 están cerradas. Solo T10 queda pendiente por falta de tarjeta física. [EJECUCION.md](EJECUCION.md) contiene los identificadores, pruebas y salvedades. [Comparación final A/B/C/D](results/consolidated/comparison.csv).

Las instrucciones siguientes conservan el contrato de trabajo original. La evidencia de cierre prevalece sobre sus tiempos verbales prospectivos. D permanece experimental y A conserva la referencia canónica. El cierre no ejecuta nuevos ensayos FPGA.

Trabajar en `experiment/afib-array-geometry`, dentro de `experiments/afib_array_geometry/`. Mantener A (32×2 original) intacta como control, incluso cuando reproduzca un defecto heredado. Aplicar correcciones a las copias experimentales B (32×2 agrupado) y C (16×4). Conservar NEORV32, CFU, puente, AXI de 32 bits y fuentes históricas. Guardar cada corrida en una carpeta nueva y separar los resultados anteriores de los posteriores a cada cambio.

## Correcciones y verificación

- [x] **T01 · Convertir los dos fallos manuales en pruebas automáticas.**

  Usar el [estímulo reproducido](auditoria_manual/estimulo.vhd.txt), los procedimientos de [tb_transport_edges.vhd](tb_transport_edges.vhd) y [edges.tcl](edges.tcl) para crear un banco manual independiente. Ejecutar cada caso desde reinicio, con tiempo máximo y comprobaciones de respuesta AXI, fin, datos y bytes vecinos. Probar dos posiciones, cuatro canales, K=1 y destinos `0x80003000` y `0x8000FFFC`. Vigilar también `0x80000000`. El límite de 256 consultas corresponde solo a este caso pequeño.

  **Cierre** — El banco detecta en el RTL previo el bloqueo de B y la escritura fuera del destino en A y C. Comprueba también el rechazo de Auto-Tile. Conservar registros separados por variante. Un fallo de aserción, tiempo agotado o ausencia de marca final debe dar error aunque Vivado salga con código cero.

- [x] **T02 · Resolver límites de DMEM y finalización manual.** Depende de T01.

  En [el periférico](xlr8ml_axi_conv1d_target_v2.vhd#L1321), validar la última dirección que usará el [generador de escrituras](xlr8ml_axi_conv1d_target_v2.vhd#L810) antes de activar la orden. Calcular con ancho suficiente para detectar desbordamientos antes de recortar la dirección. Considerar base, posición, grupo, salto entre posiciones y empaquetamiento de dos canales. Para B se propone conservar la semántica manual de A, escribir la pareja con su máscara parcial y reservar la espera de la segunda pareja para Auto-Tile. Revisar conjuntamente datos, máscara, búfer y señal de fin.

  **Cierre** — Para 2, 4, 8 y 16 canales, probar el último destino válido y el primero inválido, longitudes pares e impares y grupos admitidos y rechazados. Las órdenes inválidas devuelven `SLVERR` sin modificar memoria. Las válidas terminan después de la última escritura y conservan los bytes vecinos. En el caso válido de T01, B debe producir `A5A50201` y `A5A50402`, C debe producir `04030201` y `08060402`. Tras cada caso debe funcionar una segunda orden válida.

- [x] **T03 · Corregir alineación y verificar reinicio.** Puede prepararse junto con T02.

  Ampliar [tb_geometry.sv](tb_geometry.sv) con inicios consecutivos de distinta alineación, incluidos 0, 1, 15, 16, 31, 32 y 62 cuando sean válidos. Probar pasos 1 y 2, K de 1 y 16 y vuelta del anillo. Revisar en [el motor](conv1d_sliding_tile_v2.sv#L317) que la posición de la orden entrante determine la alineación inicial. En el banco del periférico reiniciar durante precarga, cálculo, espera de pareja y escritura. Lanzar después una capa conocida.

  **Cierre** — Todos los inicios admitidos coinciden con la referencia INT32. Cualquier restricción de posición queda documentada y se comprueba antes del arranque. Tras el reinicio no hay escrituras pendientes ni datos residuales en la capa nueva. Conservar las pruebas originales del motor y transporte.

- [x] **T04 · Comprobar resultados capa por capa.** Cerrada con A/B/C y la validación de D.

  Generar por software una referencia independiente con los mismos tensores, pesos, sesgos, relleno, redondeo y saturación. Capturar en simulación los acumulados antes de recuantizar y las salidas INT8 al terminar cada capa. Comparar por muestra, capa, posición y canal, excluyendo vías inactivas. Registrar el primer desacuerdo con valor esperado y observado.

  **Cierre** — A, B y C pasan Auto-Tile con 3 muestras de CNN1, 3 de CNN4 y 6 de HAR por variante. Comprobar 19, 29 y 3 capas de convolución por muestra respectivamente, cero diferencias INT32, INT8 y logits y ninguna muestra omitida. Mantener separado el preprocesamiento de CNN1.

## Rendimiento y reproducibilidad

- [x] **T05 · Explicar el tiempo de CPU, AXI y DMEM.** Cerrada con ventanas y perturbación documentadas.

  En [prepare.py](prepare.py) ampliar los monitores pasivos a las nueve combinaciones de red y variante. Registrar por capa los ciclos de inicio y fin de las fases del motor, recuantización, escritura y espera por salida pendiente. Contar por separado órdenes AXI, consultas de estado, lecturas, escrituras y bytes habilitados del puerto B. En copias temporales del firmware medir con el contador de ciclos la copia de pesos, programación de registros, lanzamiento y sondeo. Medir aparte el coste de las lecturas de contador y guardar las mediciones antes de imprimirlas.

  **Cierre** — Entregar un CSV por capa y una comparación entre ejecución limpia, monitor pasivo y firmware instrumentado. El monitor pasivo conserva ciclos y resultados. Informar los intervalos simultáneos sin sumarlos dos veces. Conciliar los 199.764 ciclos de Conv1D y 129.586 de Auto-Tile en CNN4 A, indicando qué parte de los 70.178 ciclos restantes sigue sin explicación. Comparar A y B para cuantificar las escrituras simultáneas con cálculo y los bloqueos.

- [x] **T06 · Hacer reproducible la comparación.** Cerrada con manifiestos, fuentes ZIP, matriz y diez pruebas del validador.

  En [run.ps1](run.ps1) y [prepare.py](prepare.py) guardar comando completo, revisión, estado de cambios, parámetros, versiones y huellas de fuentes, firmware, CFU y [restricciones](../afib_timing_closure/nexys_timed.xdc). En [analyze.py](analyze.py) y [verify.py](verify.py) seleccionar una campaña por identificadores de corrida. Exigir las nueve simulaciones limpias, nueve perfiles pasivos y tres implementaciones de la campaña nueva. Archivar por separado los perfiles de firmware. Validar cantidad exacta de campos, muestras, capas y teselas según el formato del registro. Añadir MAC útiles, esperas y errores al resumen.

  **Cierre** — Probar con copias incompletas de registros y comprobar que se rechazan contadores truncados, muestras o perfiles ausentes y corridas duplicadas. Conservar la campaña histórica de 14 filas. Preparar para control de versiones las fuentes, pruebas, documentación y evidencias seleccionadas, excluyendo cachés y proyectos temporales. Comprobar con Git que las versiones históricas siguen intactas.

- [x] **T07 · Repetir implementación y aislar el coste del agrupamiento.** Cerrada con A/B/B sin agrupamiento/C y D.

  Ejecutar [build.tcl](build.tcl) mediante el lanzador con las mismas restricciones, chip, firmware, CFU y opciones para A, B y C. Para aislar el coste de B, añadir una corrida de control con el mismo RTL experimental 32×2 y `GROUP_WRITES=false`. Verificar que el genérico llegue al periférico y comprobar primero sus resultados en simulación. Identificar expresamente la configuración de despliegue, pues `impl_unified` utiliza CNN1 y CFU Z2.

  **Cierre** — Comparar LUT, FF, DSP, BRAM, WNS y WHS. Exigir paridad, cero errores de enrutado y márgenes de setup y hold no negativos a 100 MHz para recomendar una variante. Revisar y documentar advertencias de metodología y DRC, incluidas CFGBVS-1 y CHECK-3. Separar las cifras del SoC completo del coste atribuible al agrupamiento.

## Decisiones posteriores

- [x] **T08 · Valorar el selector 32×2 / 16×4 por capa.** Cerrada con D, tres redes y P&R positivo.

  Estimar primero con intervalos de capa completos el beneficio de cambiar de geometría entre las capas 11 y 12 de CNN4. Descontar reconfiguración, vaciado y accesos adicionales. El ahorro ideal de 13.028 ciclos frente a C corresponde solo al motor. Si el balance es favorable, ensayar un prototipo aislado y compararlo con la mejor variante fija de cada red.

  **Cierre** — Registrar la decisión de continuar o descartar con ciclos de inferencia, coste del cambio y recursos. Si se construye el selector, repetir paridad y temporización antes de recomendarlo.

- [x] **T09 · Evaluar la viabilidad del arreglo 8×8.** Cerrada por descarte de implementación en esta ronda.

  La [decisión final](DECISION_GEOMETRIA.md) utiliza la estimación existente y los resultados A/C/D. No hay RTL ni medición de un arreglo 8×8 en este experimento.

  Modelar por capa las teselas, vías ociosas y ciclos necesarios para entregar ocho pesos INT8 por ciclo. Comparar bancos locales y precarga, incluyendo el coste de recuantizar ocho salidas con cuatro unidades y escribirlas por un puerto de 32 bits. Mantener 64 multiplicadores y el mismo presupuesto de memoria en la comparación inicial.

  **Cierre** — Documentar el ancho de banda requerido y disponible, los ciclos previstos y el coste adicional. Decidir si se justifica construirlo. Si se implementa, repetir T04, T05 y T07.

- [ ] **T10 · Medir en Nexys A7 y evaluar energía.** Requiere T07 y acceso a placa. Puede hacerse con las variantes fijas.

  Validar primero la imagen de despliegue y la salida de las muestras por UART. Medir ciclos de inferencia sin impresión dentro del intervalo. Repetir el mismo lote a igual frecuencia y configuración. Con instrumentación adecuada, medir potencia en reposo y durante el lote, registrar duración y punto de medida y dividir la energía integrada por el número de inferencias. Indicar si se descuenta el reposo.

  **Cierre** — Registrar configuración, número de repeticiones, resultados, latencia y dispersión. Presentar energía por inferencia con su método o dejarla pendiente si falta instrumentación. Separar medidas físicas, simulaciones y estimaciones.

## Referencia de reproducción FPGA para otra campaña

Estos lanzadores quedan archivados como referencia. El Camino A no los ejecuta. La consolidación y las figuras se reproducen con los comandos de lectura de evidencia indicados en el [README](README.md#reproducir-las-figuras-y-la-consolidación).

Ejecutar desde la raíz del repositorio en PowerShell únicamente al autorizar otra campaña. El banco manual de T01, las referencias de T04 y los perfiles de T05 están implementados y sus registros se conservan en el cierre.

```powershell
git status --short
$exp = 'experiments/afib_array_geometry'
& "$exp/run-unit.ps1"
& "$exp/run-edges.ps1" -Variant B
& "$exp/run-edges.ps1" -Variant C
& "$exp/run.ps1" -Variant A -Target cnn4_at -Runtime 20ms
& "$exp/run.ps1" -Variant C -Target cnn4_at -Runtime 20ms -Profile
& "$exp/run.ps1" -Variant C -Target impl_unified
git status --short
```

Para completar la matriz, combinar A, B y C con `cnn1_reg`, `cnn4_at` y `har_at` en simulación. Usar `impl_unified` para el enrutado. Consultar la [guía de reproducción](README.md#reproducir-las-figuras-y-la-consolidación) para las herramientas de consolidación.
