# Documentación del proyecto XLR8ML

Esta carpeta reúne la documentación de proyecto que antes vivía fuera del repositorio, en `TG_Lectures`. La instantánea se tomó en diciembre de 2026 y conserva guías, fichas, reportes de reproducibilidad e historial. El objetivo es que el repositorio sea autocontenido para revisión y para que otra persona pueda retomar el trabajo sin depender de una carpeta local.

El punto de entrada técnico sigue siendo el [README raíz](../README.md). Allí están los resultados medidos, los experimentos y las instrucciones de compilación. Esta carpeta aporta el contexto, la bibliografía comentada y la evidencia de los reportes que no son código.

## Qué contiene

| Ruta | Contenido |
| --- | --- |
| [`00_Proyecto_y_Guias/`](00_Proyecto_y_Guias/) | Guía de inicio, catálogo de lecturas, fichas técnicas, comparación NEORV32–PULPissimo y Dockerfile del entorno. |
| [`00_Proyecto_y_Guias/Material_de_consulta/`](00_Proyecto_y_Guias/Material_de_consulta/) | `Papers.csv` con metadatos y DOI, reportes de reproducibilidad de `PULPissimo-Ref` (`v7.0.0`) en la Nexys y del `AXI-Echo` con DMA de XLR8ML. |
| [`Publicacion_XLR8ML_2027.md`](Publicacion_XLR8ML_2027.md) | Sedes, requisitos, fechas y evidencia mínima para publicar. |
| [`99_Archivo_Fuera_de_Alcance/`](99_Archivo_Fuera_de_Alcance/) | Material complementario y, sobre todo, el historial documental: fichas por paper, notas de análisis, bitácora, auditoría y registros de reorganización. |
| [`BIBLIOTECA_PDFS.md`](BIBLIOTECA_PDFS.md) | Inventario de los 73 PDFs de la biblioteca original que **no** se versionan. |

## Política sobre los PDFs

Los PDFs no se incluyen en Git por dos razones: pesan cerca de **190 MB** (73 archivos, 67 únicos por SHA-256) y varios son artículos con derechos de autor. Los enlaces del catálogo y de las fichas apuntan a rutas relativas dentro de `docs/`, de modo que funcionan si se adjunta una copia local de la biblioteca.

Si tienes acceso a la carpeta `TG_Lectures`, adjunta los PDFs sin agregarlos a Git:

```powershell
# Desde la raíz del repositorio. Crea enlaces duros (o copias si no es posible).
.\tools\attach-pdf-library.ps1 -Source ..\TG_Lectures
```

El script deja los archivos en la misma estructura relativa que esperan los documentos. `.gitignore` excluye `docs/**/*.pdf`, así que `git status` no los mostrará. Para saber qué falta o qué se puede solicitar, consulta [`BIBLIOTECA_PDFS.md`](BIBLIOTECA_PDFS.md). Los metadatos bibliográficos y los DOI están en [`Papers.csv`](00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Papers.csv).

## Reproducibilidad y datos

- Los **datos y resultados de los ensayos** están en el repo, no en esta carpeta: [`experiments/`](../experiments/), [`results/`](../results/) y [`board/`](../board/).
- El procedimiento para recrear PULPissimo v7.0.0 con 24 KiB de L2 está en [`00_Proyecto_y_Guias/Material_de_consulta/PULPissimo_v7.0.0_Nexys/reproducir.md`](00_Proyecto_y_Guias/Material_de_consulta/PULPissimo_v7.0.0_Nexys/reproducir.md). Los reportes de síntesis, colocación, enrutado, temporización y utilización están en la misma carpeta y en [`l2_24k/`](00_Proyecto_y_Guias/Material_de_consulta/PULPissimo_v7.0.0_Nexys/l2_24k/).
- La evidencia del `AXI-Echo` con DMA archivada está en [`00_Proyecto_y_Guias/Material_de_consulta/XLR8ML_DMA/`](00_Proyecto_y_Guias/Material_de_consulta/XLR8ML_DMA/).
- La comparación que cierra el sec. 6.3 del Plan TG está en [`00_Proyecto_y_Guias/03_Comparacion_NEORV32_PULPissimo.md`](00_Proyecto_y_Guias/03_Comparacion_NEORV32_PULPissimo.md).
- El diagrama de nivel superior, la auditoría de las variantes y los siguientes ensayos están en la guía de arquitectura. [XLR8ML por dentro](00_Proyecto_y_Guias/04_Top_level_y_auditoria.md)

## Qué quedó fuera

- Todos los archivos `.pdf` de `TG_Lectures`.
- La copia del clon upstream `Neorv32/` de `TG_Lectures`; el repositorio ya usa la copia versionada en [`vendor/`](../vendor/).
- Archivos temporales vacíos de Vivado en la raíz de `TG_Lectures` (`xelab.log`, `xvlog.log`, etc.).
