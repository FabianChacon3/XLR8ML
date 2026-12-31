"""Plot four figures from current validated geometry data, without FPGA execution."""
import csv
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

HERE=Path(__file__).resolve().parent
COLORS={"A":"#536878","B":"#ad966e","C":"#247c80","D":"#d1683c"}
TARGETS=["cnn1_reg","cnn4_at","har_at"]
NAMES=["CNN1","CNN4","HAR"]
VARIANTS=list("ABCD")
FILES=["01_metodologia_pareto_xlr8ml.png","02_matriz_recursos_y_timing_nexys.png",
       "03_evolucion_latencia_y_potencia.png","04_tradeoff_familia_versiones.png"]

def style(ax):
    ax.spines[["top","right"]].set_visible(False)
    ax.grid(alpha=.18);ax.set_axisbelow(True)

def main():
    with (HERE/"design_matrix.csv").open(encoding="utf-8",newline="") as stream:rows=list(csv.DictReader(stream))
    data={(r["variant"],r["network"]):r for r in rows}
    assert len(data)==12
    plt.rcParams.update({"font.size":10,"font.family":"DejaVu Sans"})
    fig,axes=plt.subplots(1,3,figsize=(14,4.5),layout="constrained")
    for ax,target,name in zip(axes,TARGETS,NAMES):
        points=[(float(data[v,target]["lut"]),float(data[v,target]["inference_ms"]),v) for v in VARIANTS]
        frontier=sorted(p for p in points if not any(q[0]<=p[0] and q[1]<=p[1] and (q[0]<p[0] or q[1]<p[1]) for q in points))
        ax.plot([p[0] for p in frontier],[p[1] for p in frontier],":",color="#777777",label="Frontera del panel")
        offsets={"A":(-14,12),"B":(0,24),"C":(8,10),"D":(4,-18)}
        for x,y,v in points:
            ax.scatter(x,y,s=95,color=COLORS[v],marker="*" if v=="A" else "o",zorder=3)
            ax.annotate(v,(x,y),xytext=offsets[v],textcoords="offset points",weight="bold",color=COLORS[v])
        ax.margins(x=.15,y=.25);ax.set_title(name);ax.set_xlabel("LUT del SoC, posruteo");ax.set_ylabel("Inferencia XSim (ms)")
        style(ax)
    axes[0].legend(fontsize=8,loc="best")
    fig.suptitle("Geometría a 100 MHz · A canónica, B control negativo, C área, D latencia")
    fig.savefig(HERE/FILES[0],dpi=200);plt.close(fig)

    fig,axes=plt.subplots(2,3,figsize=(13,7),layout="constrained")
    for ax,(field,label) in zip(axes.flat,[("lut","LUT"),("ff","FF"),("bram","BRAM36 equivalentes"),
                                        ("dsp","DSP del SoC"),("wns_ns","WNS (ns)"),("whs_ns","WHS (ns)")]):
        vals=[float(data[v,"cnn4_at"][field]) for v in VARIANTS]
        bars=ax.bar(VARIANTS,vals,color=[COLORS[v] for v in VARIANTS])
        ax.bar_label(bars,labels=[f"{x:g}" for x in vals],padding=3,fontsize=9)
        ax.set_ylim(0,max(vals)*1.22);ax.set_title(label);style(ax)
    fig.suptitle("SoC completo, CNN1 + Z2_xcfu · todos cierran setup y hold a 100 MHz")
    fig.savefig(HERE/FILES[1],dpi=200);plt.close(fig)

    fig,axes=plt.subplots(1,2,figsize=(13.6,4.8),layout="constrained")
    x=np.arange(3);step=.205;width=.185
    for j,v in enumerate(VARIANTS):
        vals=[float(data[v,t]["cycles"])/float(data["A",t]["cycles"]) for t in TARGETS]
        bars=axes[0].bar(x+(j-1.5)*step,vals,width,label=v,color=COLORS[v])
        axes[0].bar_label(bars,labels=[f"{value:.3f}" for value in vals],fontsize=7,padding=2)
    axes[0].set_xticks(x,NAMES);axes[0].set_ylabel("Ciclos / A");axes[0].set_ylim(0,1.43)
    axes[0].axhline(1,color="#555555",ls="--",lw=.8);axes[0].legend(ncol=4)
    axes[0].set_title("Inferencia, sin preprocesamiento de CNN1");style(axes[0])
    g=HERE.parent/"afib_array_geometry"
    with (g/"results/campaigns/f680af4a/phase_comparison.csv").open() as stream:phase=list(csv.DictReader(stream))
    keys=["firmware_copy","firmware_setup","passive_busy"]
    names=["CPU copia pesos","CPU configuración","Motor Conv1D"]
    for j,(key,label) in enumerate(zip(keys,names)):
        vals=[float(next(r for r in phase if r["variant"]=="A" and r["target"]==t)[key])/1000
              for t in ("cnn4_at","har_at")]
        bars=axes[1].bar(np.arange(2)+(j-1)*.25,vals,.24,label=label)
        axes[1].bar_label(bars,fmt="%.1f",fontsize=8,padding=3)
    axes[1].set_xticks([0,1],["CNN4","HAR"]);axes[1].set_ylabel("Miles de ciclos")
    axes[1].set_ylim(0,125);axes[1].set_title("Ventanas medidas de A, sin apilar")
    axes[1].legend(fontsize=8);style(axes[1])
    fig.suptitle("Latencia y preparación de pesos · SAIF A/CNN1: 166 mW, 0,172 mJ (sin medida física en placa)")
    fig.savefig(HERE/FILES[2],dpi=200);plt.close(fig)

    fig,axes=plt.subplots(1,3,figsize=(14,4.8),layout="constrained")
    for ax,(field,label) in zip(axes,[("gops_per_dsp_soc","GOP/s Conv1D / DSP del SoC"),
                                    ("gops_per_klut_soc","GOP/s Conv1D / kLUT del SoC"),
                                    ("mac_util_inference_pct","MAC útiles / capacidad durante inferencia (%)")]):
        max_v=0.0
        for j,v in enumerate(VARIANTS):
            vals=[float(data[v,t][field]) for t in TARGETS]
            max_v=max(max_v,max(vals))
            ax.bar(x+(j-1.5)*step,vals,width,label=v,color=COLORS[v])
        ax.set_ylim(0,max_v*1.24)
        ax.set_xticks(x,NAMES);ax.set_ylabel(label);style(ax)
    axes[0].legend(loc="upper center",ncol=4,fontsize=8)
    fig.suptitle("2 operaciones por MAC · INT8 denso · 64 MAC a 100 MHz · ventana de inferencia completa")
    fig.savefig(HERE/FILES[3],dpi=200);plt.close(fig)
    print("GENERATED",len(FILES),"PNG")

if __name__=="__main__":main()
