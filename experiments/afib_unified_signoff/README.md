# XLR8ML A — cierre unificado de despliegue y potencia

Vivado/Vitis 2024.2, `xc7a100tcsg324-1`, 100 MHz, array 32×2, Conv1D v2,
VDMEM multicanal, puerto B de DMEM, Z2 XCFU y reset `xpm_cdc_async_rst`.
Firmware CNN1 real, `SimUart=0`, UART 19200 8N1. Cierre sin placa física.

| Métrica | Resultado |
|---|---:|
| LUT / FF | 14754 / 11634 |
| BRAM36 equivalentes / DSP | 26.5 / 88 |
| WNS / WHS (ns) | 0.150 / 0.082 |
| TNS / THS (ns) | 0.000 / 0.000 |
| Errores de ruta / DRC / CFGBVS-1 | 0 / 0 / 0 |
| CDC | All paths are Safely Timed. |
| Potencia total / dinámica / estática (mW) | 166 / 80 / 85 |
| Nets SAIF anotadas | 19121/37117 (52%) |
| Confianza Vivado | High |
| Ventana SAIF (µs) | 1037.160 |
| Ciclos CNN1 (mcycle) | 103686 |
| Energía total / dinámica (mJ/inf) | 0.172119 / 0.082949 |
| GOP/s Conv1D / GOP/s/W | 1.6367 / 9.8598 |
| Inferencias/s/W | 5809.9 |

SHA-256 del bitstream: `03113d7f59526948f87e636f7611a612ac24805684227f6764c7fd9a72dbaf7d`

SHA-256 de `main.elf`: `1fd891d3545b080dae8a93e8528c0b6b0b7c5a4ede1e9d3a228355fb99655dd5`

## Reproducción

Ejecutar `powershell -ExecutionPolicy Bypass -File .\run.ps1` desde esta carpeta.
El script utiliza un directorio nuevo bajo `$env:TEMP` y escribe los entregables
en `results/`. Para repetir la potencia de ese mismo checkpoint, usar
`-Stage power -ResumeWork <directorio temporal indicado por el script>`.

`prepare.py` combina la implementación Z2 del z-score con el `main.c` de
`afib_real_e2e`, manteniendo el grafo CNN1 y las comprobaciones de referencia.
`prepare-scratchpad.py` conecta el puerto B de DMEM al top de reset sincronizado.
`observe.py` conserva las señales AXI para la observación del netlist funcional.

## Alcance y cálculo

La primera trama real (Normal_pac217) ejecutó CNN1 con logits `[37, -70, 12]`
y hash z-score correcto. La captura se limita a la inferencia CNN1 completa,
incluyendo Dense por CFU; el preprocesamiento Z2 ocurrió antes del inicio.
Tres escrituras a parámetros de cuantización de canales 14/15, que CNN1 no usa,
marcan inicio (0x43c), fin y ciclos (0x47c), y verificación posterior (0x438).
La ventana abre al completar el primer marcador y cierra al completar el segundo.
El conteo de transacciones de inferencia excluye ambos marcadores y es
19×12 Conv1D + 17×3 pooling + 9×5 residual + 9×10 preactivación = 414;
la simulación confirmó 19 arranques Conv1D, 35 VDMEM, 414 escrituras y
3831 lecturas AXI. El Dense no genera escrituras AXI.

Se usó el mismo diseño enrutado para bitstream, netlist funcional y `read_saif`.
La ventana incluye 0.300 µs de delimitación sobre los ciclos mcycle.
Energía por inferencia = potencia media SAIF × latencia mcycle/100 MHz;
la energía integrada de la ventana completa es 0.172169 mJ.
GOP/s Conv1D usa 848,528 MAC útiles (dos operaciones por MAC, excluyendo padding),
divididos por la latencia de CNN1 completa, incluida Dense y VDMEM.
GOP/s/W e inferencias/s/W usan potencia total en chip. La estimación es de
Vivado para el escenario ambiental y eléctrico indicado en el informe de potencia.
Las potencias se toman de los campos del informe, redondeados a 1 mW por Vivado.
CNN4 y HAR no se capturaron. La potencia y energía corresponden exclusivamente
a CNN1 en este bitstream. No hay medición física de tarjeta ni de reguladores.
Los avisos DRC y de metodología restantes están en los reportes originales.

## Registro de cierre

La implementación del 29 de diciembre generó el bitstream y el checkpoint.
La captura inicial detectó que `BRESP[0]` había sido eliminado por síntesis.
El monitor se corrigió para verificar `BRESP[1]`, el indicador de error del
puente AXI. La captura definitiva del 30 de diciembre reabrió ese mismo
checkpoint y utilizó el netlist posruteo original. `results/power.log` documenta
la lectura SAIF exitosa. El checkpoint y la actividad SAIF se conservan en
`%TEMP%\afib-unified-63988121`.
