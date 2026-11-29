# Tesela INT8 de Visual Wake Words

Se probó el primer operador puntual del MobileNetV1 de MLPerf Tiny con pesos aprendidos y un arreglo sistólico 4×4 configurado con `K=8`. El operador `CONV_2D` número 2, contado desde cero en el FlatBuffer, usa una activación `[1,48,48,8]`, pesos `[16,1,1,8]` y una salida `[1,48,48,16]`. Tomamos los canales de salida 0–3. Las cuatro activaciones de entrada son sintéticas e incluyen extremos INT8 y un píxel completamente en el punto cero. [Modelo INT8 de MLCommons](https://github.com/mlcommons/tiny/blob/bceb91c5ad2e2deb295547d81505721d3a87d578/benchmark/training/visual_wake_words/trained_models/vww_96_int8.tflite)

## Resultado comprobado

- **16 de 16 acumulados INT32 crudos exactos**, con **128 MAC en 15 ciclos** desde aceptación de `start` a `done`, equivalentes a 150 ns con el reloj simulado de 100 MHz.
- **16 de 16 acumulados compensados exactos** al añadir `bias[c] - z_a * sum_k(B[k,c])` en el banco de pruebas a la salida RTL. La referencia Python calcula directamente `bias[c] + sum_k((A[p,k] - z_a) * B[k,c])`. El punto cero de entrada del operador es `z_a = -128` y el de cada peso es cero.
- En la primera fila, una entrada formada por ocho valores `-128` representa cero real. Después de compensar, el resultado fue el sesgo aprendido `[-1832, 2518, -909, 3142]`, tal como predice la referencia.
- La medición cubre la tesela de cómputo con operandos disponibles en los puertos. La compensación corre en el banco de pruebas, antes de la requantización. La comparación de capa completa e inferencia se puede hacer una vez enlazado el camino de transporte. [Especificación de cuantización](https://developers.google.com/edge/litert/conversion/tensorflow/quantization/quantization_spec)

Los resultados incluyen [pesos, entradas, parámetros y sumas](results/tile.json), [comparación por elemento](results/metrics.csv) y [registro de Icarus](results/simulation.log).

## Repetir en IIC-OSIC-TOOLS

En PowerShell, desde este directorio:

```powershell
$uri = 'https://raw.githubusercontent.com/mlcommons/tiny/bceb91c5ad2e2deb295547d81505721d3a87d578/benchmark/training/visual_wake_words/trained_models/vww_96_int8.tflite'
$project = (Get-Location).Path
$model = Join-Path $project 'vww_96_int8.tflite'
$rtl = (Resolve-Path '../kalagi_os4x4/systolic4x4_os.sv').Path
$image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c'
Invoke-WebRequest -Uri $uri -OutFile $model
docker run --rm --pull=never --network none `
  --mount "type=bind,source=$project,target=/project" `
  --mount "type=bind,source=$rtl,target=/systolic4x4_os.sv,readonly" `
  --entrypoint bash $image -lc 'bash /project/run.sh /project/vww_96_int8.tflite /systolic4x4_os.sv'
```

En Linux con Python 3 e Icarus, `bash run.sh vww_96_int8.tflite` usa el RTL hermano por defecto. El extractor lee directamente el esquema FlatBuffer y comprueba identidad, operador, formas, tipos y puntos cero. El blob Git es `f3bd64d8328992e4da5c698dd59fdb64e3f1eb0c` y el SHA-256 del modelo es `597a384c8c2c8a1276f04702f25013b7838f2f814f1ca7c174d295b73e3d6b7b`.
