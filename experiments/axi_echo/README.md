# Banco simulado de transporte AXI en NEORV32

Este ensayo mide escritura y lectura de bloques por la ruta NEORV32 → XBUS → puente AXI4 → memoria `AXI-Echo`. Usa el puente de la revisión de NEORV32 archivada en `vendor/`. El modelo responde a transacciones de palabra de 32 bits en una ventana de 1 KiB en `0xF0000000`. El ensayo usa accesos simples, sin ráfagas.

El firmware corre a 100 MHz simulados con RV32IM, 16 KiB de IMEM y 8 KiB de DMEM, sin cachés y con el registro intermedio de XBUS habilitado. El banco conserva el perfil base observado en el proyecto de Vivado para esos parámetros. La memoria AXI es un modelo del banco. La simulación prepara el protocolo y la captura de ciclos que se repetirán con la memoria del diseño físico.

## Método

- Barrido de **4, 16, 32, 64, 256 y 1.024 bytes** en cada sentido, con siete repeticiones por tamaño.
- Cada repetición prepara un patrón en RAM, mide las escrituras al periférico y luego las lecturas de vuelta con `mcycle`. Los ciclos brutos incluyen el bucle y el acceso a RAM local. Se registra por separado el costo de leer el contador en vacío.
- El firmware verifica cada palabra tras cerrar la ventana de tiempo y recién entonces imprime por UART. El banco cuenta por separado las transferencias completadas en AXI y valida que coincidan con las ejecutadas por el firmware.
- El script exige las 42 filas válidas, cero discrepancias y exactamente 2.443 escrituras y 2.443 lecturas AXI antes de emitir el CSV resumido.

## Resultado en GHDL

Se completaron las **42 corridas** con **cero discrepancias**. El puente y la RAM registraron **2.443 escrituras y 2.443 lecturas AXI**. Las siete repeticiones de cada tamaño dieron los mismos ciclos. La medición vacía registró 29 ciclos.

| Bytes por sentido | Escritura, ciclos brutos | Lectura, ciclos brutos |
| ---: | ---: | ---: |
| 4 | 55 | 55 |
| 16 | 130 | 133 |
| 32 | 230 | 237 |
| 64 | 430 | 445 |
| 256 | 1.630 | 1.693 |
| 1.024 | 6.430 | 6.685 |

Con `n` palabras de 32 bits, el barrido observado sigue `30 + 25n` ciclos de escritura y `29 + 26n` de lectura. Estas pendientes incluyen el firmware y el modelo de respuesta AXI del banco. Para la futura tesela INT8/INT32 con `K=4`, las cargas útiles de 32 bytes de entrada y 64 de salida son dos de los tamaños medidos.

El primer ensayo detectó accesos fallidos porque el reset del banco se libera antes de su primer flanco de reloj. El modelo inicializa por reset asíncrono el estado de protocolos y los contadores. El analizador del log rechaza excepciones del core además de discrepancias y conteos AXI incorrectos.


[Resumen por tamaño](results/axi-echo-CQSCLq/summary.csv) · [42 mediciones](results/axi-echo-CQSCLq/raw.csv) · [Log de simulación](results/axi-echo-CQSCLq/ghdl.log) · [Configuración y huellas](results/axi-echo-CQSCLq/environment.txt)

## Repetir

Desde PowerShell en la raíz de `XLR8ML_Impl`, con Docker Desktop activo y la imagen IIC-OSIC-TOOLS local:

```powershell
$project = (Get-Location).Path
$image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c'
docker run --rm --pull=never --network none `
  --mount "type=bind,source=$project,target=/project" `
  --env "XLR8ML_DOCKER_IMAGE=$image" --entrypoint bash $image `
  -lc 'bash /project/experiments/axi_echo/run.sh'
```

La alternativa en Linux con GHDL y el toolchain RISC-V de IIC-OSIC-TOOLS es `bash experiments/axi_echo/run.sh`. Cada corrida genera una carpeta nueva en `results/`. Se compila firmware con salida UART de simulación y se prepara el banco en una copia temporal del RTL archivado.

## Llevarlo a la Nexys

Habilitar el maestro AXI4 del IP en una copia de `neorv32_TG` y conectar la memoria `AXI-Echo`, por ejemplo con AXI BRAM Controller. Reutilizar el mapa de direcciones y compilar el firmware con UART físico (`SIM_UART=0`). Cuando la Nexys esté disponible en febrero, verificar el arranque y repetir los mismos bloques y patrones. La comparación de ciclos entre GHDL y placa debe indicar la latencia y configuración de la memoria usada en cada caso.
