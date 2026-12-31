"""Validate signoff evidence and derive CNN1 metrics from this run only."""
import csv
import hashlib
import re
import sys
from pathlib import Path

results = Path(sys.argv[1])


def read(name):
    return (results / name).read_text(encoding='utf-8', errors='replace')


def match(pattern, content):
    found = re.search(pattern, content, re.MULTILINE)
    if not found:
        raise ValueError(f'Missing evidence for {pattern}')
    return found


def cell(label, report):
    return match(r'^\|\s*' + re.escape(label) + r'\s*\|\s*([^|]+?)\s*\|', report)[1]


def require(condition, message):
    if not condition:
        raise ValueError(message)


timing = read('timing-routed.rpt')
timing_row = match(r'WNS\(ns\)[^\n]*\n[^\n]*\n\s*([\d.\-]+)\s+([\d.\-]+)\s+(\d+)\s+\d+\s+([\d.\-]+)\s+([\d.\-]+)\s+(\d+)', timing)
wns, tns, setup_fail, whs, ths, hold_fail = map(float, timing_row.groups())
require(wns >= 0 and whs >= 0 and tns == ths == setup_fail == hold_fail == 0, 'Timing signoff failed')
require('All user specified timing constraints are met.' in timing, 'Timing constraints unmet')
require('All paths are Safely Timed.' in read('cdc-routed.rpt'), 'CDC signoff failed')
drc = read('drc-routed.rpt')
require(not re.search(r'\|\s*Error\s*\|', drc) and 'CFGBVS-1' not in drc, 'DRC signoff failed')
route = read('route-status.rpt')
require(int(match(r'nets with routing errors\.*\s*:\s*(\d+)', route)[1]) == 0, 'Routing errors')
require(match(r'of routable nets\.*\s*:\s*(\d+)', route)[1] == match(r'of fully routed nets\.*\s*:\s*(\d+)', route)[1], 'Incomplete routing')

util = read('utilization-routed.rpt')
power = read('power-unified-cnn1.rpt')
window = read('xsim-window.log')


def marker(key):
    return int(match(r'^XLR8ML_SAIF_' + key + r'=(\d+)\s*$', window)[1])


def timestamp_ps(key):
    value, unit = match(r'^XLR8ML_SAIF_' + key + r'=([\d.]+)\s*(ps|ns|us|ms|s)\s*$', window).groups()
    return float(value) * {'ps': 1, 'ns': 1e3, 'us': 1e6, 'ms': 1e9, 's': 1e12}[unit]


require(marker('HIT_END') == 1 and marker('WRITES') == 414, 'Incomplete CNN1 SAIF window')
require(marker('CONV_STARTS') == 19 and marker('VEC_STARTS') == 35, 'Unexpected CNN1 operation count')
require('XLR8ML_REFERENCE_CHECK=1' in window, 'Missing bit-exact reference check')
cycles = marker('CNN1_CYCLES')
window_us = (timestamp_ps('END') - timestamp_ps('START')) / 1e6
latency_s = cycles / 100e6
require(0 <= window_us - latency_s * 1e6 < 10, 'SAIF window does not bound the firmware inference')
confidence = cell('Confidence Level', power)
require(confidence == 'High', 'Power confidence must be High')
annotation = match(r'(\d+(?:\.\d+)?)%\s*\((\d+)/(\d+)\)', cell('Design Nets Matched', power))
total = float(cell('Total On-Chip Power (W)', power))
dynamic = float(cell('Dynamic (W)', power))
static = float(cell('Device Static (W)', power))
require(abs(total - dynamic - static) <= 0.0011, 'Unexpected power component sum')

# Useful convolution MACs exclude implicit zero padding, consistent with
# the geometry comparison. 19 layers; K=16, left padding=7, Cout=2.
layers = [(2049, 1, 1), (2049, 2, 1), (2049, 2, 2)] + [(1025, 2, 1)] * 2 + [(513, 2, 1)] * 14
macs = sum(sum(sum(0 <= p * stride + k - 7 < length for k in range(16))
               for p in range((length + stride - 1) // stride)) * cin * 2
           for length, cin, stride in layers)
gops = 2 * macs / latency_s / 1e9
row = dict(lut=int(cell('Slice LUTs', util)), ff=int(cell('Slice Registers', util)),
           bram=float(cell('Block RAM Tile', util)), dsp=int(cell('DSPs', util)),
           wns_ns=wns, whs_ns=whs, total_power_mw=total * 1000,
           dynamic_power_mw=dynamic * 1000, static_power_mw=static * 1000,
           saif_window_us=window_us, nets_annotated_pct=float(annotation[1]),
           confidence_level=confidence, cnn1_cycles=cycles,
           energy_total_mj=total * latency_s * 1000,
           energy_dynamic_mj=dynamic * latency_s * 1000,
           gops_conv=gops, gops_per_w=gops / total, inf_per_s_per_w=1 / latency_s / total)

hashes = read('xlr8ml-unified-a-nexys.sha256').splitlines()
bit_hash, elf_hash = (line.split()[0] for line in hashes)
require(hashlib.sha256((results / 'xlr8ml-unified-a-nexys.bit').read_bytes()).hexdigest() == bit_hash, 'Bitstream hash mismatch')
with (results / 'power_summary.csv').open('w', newline='', encoding='ascii') as output:
    writer = csv.DictWriter(output, fieldnames=row.keys())
    writer.writeheader()
    writer.writerow({key: f'{value:.9g}' if isinstance(value, float) else value for key, value in row.items()})

readme = f'''# XLR8ML A — cierre unificado de despliegue y potencia

Vivado/Vitis 2024.2, `xc7a100tcsg324-1`, 100 MHz, array 32×2, Conv1D v2,
VDMEM multicanal, puerto B de DMEM, Z2 XCFU y reset `xpm_cdc_async_rst`.
Firmware CNN1 real, `SimUart=0`, UART 19200 8N1. Cierre sin placa física.

| Métrica | Resultado |
|---|---:|
| LUT / FF | {row['lut']} / {row['ff']} |
| BRAM36 equivalentes / DSP | {row['bram']} / {row['dsp']} |
| WNS / WHS (ns) | {wns:.3f} / {whs:.3f} |
| TNS / THS (ns) | {tns:.3f} / {ths:.3f} |
| Errores de ruta / DRC / CFGBVS-1 | 0 / 0 / 0 |
| CDC | All paths are Safely Timed. |
| Potencia total / dinámica / estática (mW) | {total*1000:.0f} / {dynamic*1000:.0f} / {static*1000:.0f} |
| Nets SAIF anotadas | {annotation[2]}/{annotation[3]} ({annotation[1]}%) |
| Confianza Vivado | {confidence} |
| Ventana SAIF (µs) | {window_us:.3f} |
| Ciclos CNN1 (mcycle) | {cycles} |
| Energía total / dinámica (mJ/inf) | {row['energy_total_mj']:.6f} / {row['energy_dynamic_mj']:.6f} |
| GOP/s Conv1D / GOP/s/W | {gops:.4f} / {row['gops_per_w']:.4f} |
| Inferencias/s/W | {row['inf_per_s_per_w']:.1f} |

SHA-256 del bitstream: `{bit_hash}`

SHA-256 de `main.elf`: `{elf_hash}`

## Reproducción

Ejecutar `powershell -ExecutionPolicy Bypass -File .\\run.ps1` desde esta carpeta.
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
{marker('READS')} lecturas AXI. El Dense no genera escrituras AXI.

Se usó el mismo diseño enrutado para bitstream, netlist funcional y `read_saif`.
La ventana incluye {window_us - latency_s*1e6:.3f} µs de delimitación sobre los ciclos mcycle.
Energía por inferencia = potencia media SAIF × latencia mcycle/100 MHz;
la energía integrada de la ventana completa es {total*window_us/1000:.6f} mJ.
GOP/s Conv1D usa {macs:,} MAC útiles (dos operaciones por MAC, excluyendo padding),
divididos por la latencia de CNN1 completa, incluida Dense y VDMEM.
GOP/s/W e inferencias/s/W usan potencia total en chip. La estimación es de
Vivado para el escenario ambiental y eléctrico indicado en el informe de potencia.
Las potencias se toman de los campos del informe, redondeados a 1 mW por Vivado.
CNN4 y HAR no se capturaron. La potencia y energía corresponden exclusivamente
a CNN1 en este bitstream. No hay medición física de tarjeta ni de reguladores.
Los avisos DRC y de metodología restantes están en los reportes originales.
'''
(results.parent / 'README.md').write_text(readme, encoding='utf-8')
print(row)
