import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
from pathlib import Path

out = Path(__file__).resolve().parent / 'results' / 'ddr2_integrated_summary.png'
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.5, 4.4), dpi=140)

# Panel 1: Orientative Sum vs Real Integrated Routed Utilization
labels = ['LUT\n(de 63.400)', 'FF\n(de 126.800)', 'BRAM36\n(de 135)', 'DSP\n(de 240)']
old_pct = [12356/63400*100, 12215/126800*100, 24.5/135*100, 72/240*100]
new_pct = [20034/63400*100, 17356/126800*100, 28.5/135*100, 84/240*100]
x = np.arange(len(labels))
w = 0.35
b1 = ax1.bar(x - w/2, old_pct, w, label='Suma orientativa previa\n(AFib v1 + subsistema)', color='#94a3b8')
b2 = ax1.bar(x + w/2, new_pct, w, label='SoC integrado posruteo\n(AFib v2 + MIG + DMA + CDC)', color='#1d4ed8')
for bar, val in zip(b1, old_pct):
    ax1.text(bar.get_x() + bar.get_width()/2, val + 0.8, f'{val:.1f}%', ha='center', fontsize=8, color='#475569')
for bar, val in zip(b2, new_pct):
    ax1.text(bar.get_x() + bar.get_width()/2, val + 0.8, f'{val:.1f}%', ha='center', fontsize=8, fontweight='bold', color='#1e3a8a')
ax1.set_xticks(x)
ax1.set_xticklabels(labels)
ax1.set_ylabel('Utilizacion Nexys A7-100T (%)')
ax1.set_ylim(0, 44)
ax1.set_title('Area integrada posruteo\nWNS=+0,177 ns | WHS=+0,032 ns | 0 CDC crit. inter-reloj')
ax1.grid(axis='y', linestyle='--', alpha=0.4)
ax1.legend(fontsize=8, loc='upper left')

# Panel 2: Dual-Clock Multi-Layer Streaming (3 layers x 4 KiB weights, 100 MHz <-> 81.25 MHz)
modes = ['Secuencial\n(DMA -> Conv)', 'Doble bufer\n(Ping-Pong CDC)']
totals = [35115, 30362]
colors = ['#64748b', '#059669']
bars = ax2.bar(modes, totals, width=0.52, color=colors)
for bar, v in zip(bars, totals):
    ax2.text(bar.get_x() + bar.get_width()/2, v + 700, f'{v:,} cyc'.replace(',', '.'), ha='center', fontsize=9, fontweight='bold')
ax2.annotate('-4.753 cyc (-13,54%)\n2.272 cyc solapamiento HW',
             xy=(1, 30362), xytext=(0.5, 37800),
             ha='center', fontsize=8.5, fontweight='bold', color='#065f46',
             arrowprops=dict(arrowstyle='->', color='#059669', lw=1.4))
ax2.set_ylabel('Ciclos CPU @ 100 MHz (3 capas)')
ax2.set_ylim(0, 43500)
ax2.set_title('Streaming multicapa dual-clock\nDDR2 MIG (81,25 MHz) <-> Conv1D (100 MHz)')
ax2.grid(axis='y', linestyle='--', alpha=0.4)

fig.tight_layout()
out.parent.mkdir(parents=True, exist_ok=True)
fig.savefig(out)
print('WROTE', out)
