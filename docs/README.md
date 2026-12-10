# Documentación del proyecto XLR8ML

Esta carpeta es la referencia documental de XLR8ML. Reúne las guías, la bibliografía comentada y los reportes técnicos. El [README del repositorio](../README.md) presenta la implementación y sus resultados; aquí se explica el contexto y cómo comprobar las fuentes.

## Por dónde empezar

| Orden | Documento | Para qué abrirlo |
| --- | --- | --- |
| 1 | [Empezar aquí](00_Proyecto_y_Guias/00_Empezar_aqui.md) | Pregunta de la tesis, nomenclatura, evolución y ruta de estudio. |
| 2 | [Arquitectura y auditoría técnica](00_Proyecto_y_Guias/04_Top_level_y_auditoria.md) | Diagrama del sistema, variantes y límites de la evidencia disponible. |
| 3 | [Catálogo de lecturas](00_Proyecto_y_Guias/01_Catalogo_de_lecturas.md) | Encontrar un paper, su PDF y su ficha. |
| 4 | [Fichas técnicas](00_Proyecto_y_Guias/02_Fichas_tecnicas.md) | Verificar cifras, páginas, plataformas y reproducibilidad de los artículos. |
| 5 | [Comparación NEORV32–PULPissimo](00_Proyecto_y_Guias/03_Comparacion_NEORV32_PULPissimo.md) | Decisión de plataforma y ensayo común del sec. 6.3 del Plan TG. |
| 6 | [Plan de publicación 2027](Publicacion_XLR8ML_2027.md) | Consultar el plan fechado y sus fuentes; confirmar plazos en la convocatoria antes de enviar. |

Para las mediciones posteriores de transporte de `ECG-AFib`, sigue el [experimento AFib +Vec](../experiments/afib_vec_transport/README.md) y su [barrido mínimo CNN1](../experiments/afib_vec_transport/README_MINIMAL_SWEEP.md). Los README de cada banco describen sus propias condiciones; una cifra histórica no sustituye una comparación con el mismo firmware, reloj y caso.

## Mapa documental

| Ruta | Contenido |
| --- | --- |
| [`00_Proyecto_y_Guias/`](00_Proyecto_y_Guias/) | Guías de proyecto, Dockerfile y material de consulta. |
| [`01_Anclas_de_Replicacion_FPGA_RISCV/`](01_Anclas_de_Replicacion_FPGA_RISCV/README.md) | Índice de las anclas de implementación y comparación en FPGA. |
| [`02_Fundamentos_Dataflow_y_Roofline/`](02_Fundamentos_Dataflow_y_Roofline/README.md) | Índice de reutilización, flujos de datos y límites de cómputo/memoria. |
| [`03_RISCV_Integracion_y_Runtimes/`](03_RISCV_Integracion_y_Runtimes/README.md) | Índice de integración, instrucciones y runtimes RISC-V. |
| [`04_Optimizaciones_TinyML_y_Modelos/`](04_Optimizaciones_TinyML_y_Modelos/README.md) | Índice de cuantización, optimizaciones y cargas de validación. |
| [`05_Referencia_ASIC_y_FPGA_Gama_Alta/`](05_Referencia_ASIC_y_FPGA_Gama_Alta/README.md) | Índice de arquitecturas de otras escalas. |
| [`00_Proyecto_y_Guias/Material_de_consulta/`](00_Proyecto_y_Guias/Material_de_consulta/) | Metadatos en `Papers.csv`, reportes de PULPissimo y evidencia archivada de AXI-Echo con DMA. |
| [`99_Archivo_Fuera_de_Alcance/`](99_Archivo_Fuera_de_Alcance/README.md) | Material complementario, [notas de estudio y fichas por grupo](99_Archivo_Fuera_de_Alcance/05_Historial_documental/README.md). |
| [Biblioteca de PDFs](BIBLIOTECA_PDFS.md) | Inventario enlazado de los 74 PDFs locales, 68 distintos por SHA-256. |

Los prefijos `00`, `01`…`05` y `99` indican guía, grupos temáticos y archivo; no representan el orden de ejecución de los experimentos. Las carpetas temáticas de `docs/` contienen índices. Los PDFs permanecen en la biblioteca hermana.

## Abrir la biblioteca local

Conserva ambas carpetas bajo el mismo directorio padre:

```text
carpeta_de_trabajo/
├── XLR8ML_Impl/       # este repositorio; también puede llamarse XLR8ML
│   ├── README.md
│   └── docs/
└── TG_Lectures/       # biblioteca con su estructura original
    ├── 00_Proyecto_y_Guias/
    ├── 01_Anclas_de_Replicacion_FPGA_RISCV/
    └── ...
```

Los enlaces a papers usan rutas relativas a `../TG_Lectures/`, calculadas desde cada documento. No requieren copiar PDFs a `docs/` ni ejecutar `attach-pdf-library.ps1`. Los espacios y paréntesis de los destinos se codifican como `%20`, `%28` y `%29`; los nombres físicos se conservan.

Abre los Markdown con un visor local que permita acceder a archivos fuera del repositorio. **GitHub no puede abrir tu biblioteca local**; para consultar un artículo en línea, usa los DOI o repositorios públicos de las fichas y los [metadatos bibliográficos](00_Proyecto_y_Guias/Material_de_consulta/Busqueda_y_contexto/Papers.csv). Algunas aplicaciones restringen los enlaces fuera de la carpeta abierta.

`TG_Lectures` contiene los PDFs. Las guías, fichas, metadatos bibliográficos y reportes se consultan en `XLR8ML_Impl/docs/`. Los PDFs permanecen fuera de Git; el catálogo y las fichas permiten localizar sus fuentes públicas.

## Reproducibilidad y mantenimiento

- Los bancos y sus datos están en [`experiments/`](../experiments/), [`results/`](../results/) y [`board/`](../board/neorv32_bringup/README.md).
- La reproducción de PULPissimo v7.0.0 está en [reproducir.md](00_Proyecto_y_Guias/Material_de_consulta/PULPissimo_v7.0.0_Nexys/reproducir.md) y [la variante de 24 KiB](00_Proyecto_y_Guias/Material_de_consulta/PULPissimo_v7.0.0_Nexys/l2_24k/README.md).
- La evidencia archivada de DMA está en [`XLR8ML_DMA/`](00_Proyecto_y_Guias/Material_de_consulta/XLR8ML_DMA/).
