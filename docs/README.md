# Documentación técnica viva — XLR8ML

Esta carpeta contiene **únicamente los 4 documentos técnicos vivos** del repositorio. Los PDFs, el manual didáctico paso a paso, el catálogo/fichas bibliográficas, el plan de publicación y el archivo histórico viven fuera de Git en la carpeta hermana `../TG_Lectures/`.

| Orden | Documento | Para qué abrirlo |
| --- | --- | --- |
| 1 | [00_Glosario_Desde_Cero.md](00_Glosario_Desde_Cero.md) | **Explicado con plastilina:** FPGA, Vivado, RISC-V, extensiones de archivo, GCC, Vitis vs Docker, `SHA256` y diccionario de los 33 experimentos. |
| 2 | [01_Arquitectura_y_Decisiones.md](01_Arquitectura_y_Decisiones.md) | Diagrama del sistema, comparación `NEORV32` vs `PULPissimo`/`Ibex`, selección ISA y evolución del diseño. |
| 3 | [02_Resultados_y_Auditoria.md](02_Resultados_y_Auditoria.md) | Cifras finales verificadas (`CNN1`, `HAR`, `CNN4`, `VWW`, `DDR2`, `RISCOF`, `SDF`), auditoría de las 10 mejoras y nota **PENDIENTE** sobre `design_matrix`. |
| 4 | [03_Guia_Reproduccion_y_Placa.md](03_Guia_Reproduccion_y_Placa.md) | Instalación, tabla Vitis nativo vs Docker, comandos clave y *checklist* para la Nexys A7-100T física. |

- Para la tabla índice de experimentos y vista general del repositorio, vuelve al [README principal](../README.md).
- Para evaluación de `PULPissimo`, ve a [board/pulpissimo_nexys_eval/](../board/pulpissimo_nexys_eval/README.md).
- Para la matriz comparativa (pendiente de actualizar), ve a [experiments/design_matrix/](../experiments/design_matrix/README.md).
