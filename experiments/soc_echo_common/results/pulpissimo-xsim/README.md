# Diagnóstico de `AXI-Echo` en PULPissimo en XSim 2024.2

El banco integra una ROM de firmware y el destino `AXI-Echo` en la variante `PULPissimo-Ref` v7.0.0 de 24 KiB. El preparador genera copias temporales para la sintaxis que acepta XSim, conserva las fuentes de referencia, añade el módulo de monitor de frecuencia y conecta TRST mediante una señal. Se elaboró el diseño completo y XSim inició la ejecución del snapshot.

Con los relojes IP originales, XSim se quedó en la inicialización a 0 ps. El diagnóstico intenta ejecutar 2 µs y leer el reloj, reset, habilitación de fetch y dirección de arranque. La llamada quedó detenida en la inicialización. La traza de procesos muestra actividad a 0 ps. Una segunda variante sustituyó los IP por modelos de reloj de simulación para acotar el caso y también se quedó en la inicialización. El aviso de la selección PMP se emitió a 0 ns en ambas variantes. La causa del bloqueo sigue sin aislarse.

| Archivo | Observación |
| --- | --- |
| [Elaboración con los guiones del lanzador](elaborate.log) · [Simulación con ROM presente](simulate.log) · [Límite de ejecución](host-watchdog.txt) | El snapshot generado de nuevo también quedó en la inicialización durante 100 segundos de tiempo real. |
| [Elaboración](xelab.log) | XSim creó el snapshot `pulp_tb_standard` del top completo. |
| [Guion de diagnóstico](diag-clock.tcl) · [Relojes IP originales](diag-standard.log) | El primer `run 2us` quedó dentro de la inicialización. |
| [Traza de procesos](trace-0ps-tail.log) | Extracto de la ejecución con traza y límite de tamaño. Las últimas marcas de eventos son de 0 ps. |
| [Modelo de reloj](clock_models.sv) · [Registro alternativo](diag-model.log) | Al sustituir los IP por el modelo de reloj, la ejecución siguió detenida en la inicialización. |

El ensayo previo de los seis bancos L2 en XSim sí terminó al conducir directamente sus puertos. La siguiente comprobación del sistema completo es obtener el primer fetch del CV32E40P y después una transacción AXI. La validación de `AXI-Echo` exige las 15 corridas y los contadores de tráfico. [Banco L2 aislado](../../../../docs/00_Proyecto_y_Guias/Material_de_consulta/PULPissimo_v7.0.0_Nexys/l2_24k/README.md)
