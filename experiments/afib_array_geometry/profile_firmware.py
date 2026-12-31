"""Instrument temporary firmware copies and defer reporting until inference ends."""
import sys
from pathlib import Path

source,destination=map(Path,sys.argv[1:3])
text=source.read_text(encoding="utf-8")
decl="""
typedef struct { uint32_t copy, setup, launch, wait, polls; } fp_row_t;
static fp_row_t fp_rows[128];
static uint32_t fp_n;
"""
point=text.index("static int conv1d_")
text=text[:point]+decl+text[point:]
point=text.index("{",text.index("static int conv1d_"))+1
text=text[:point]+"""
    uint32_t fp_0=cycle(), fp_1, fp_2, fp_3, fp_4;
"""+text[point:]
shape=text.index("    regs[REG_SHAPE]",point)
text=text[:shape]+"    fp_1=cycle();\n"+text[shape:]
start="    regs[REG_LAYER_START] = 0x0fU;"
assert text.count(start)==1
text=text.replace(start,"    fp_2=cycle();\n"+start+"\n    fp_3=cycle();")
ret=text.index("    return (",text.index(start))
text=text[:ret]+"""    fp_4=cycle();
    if(fp_n<128) fp_rows[fp_n++]=(fp_row_t){fp_1-fp_0,fp_2-fp_1,fp_3-fp_2,fp_4-fp_3,polls};
"""+text[ret:]
summary=next(line for line in text.splitlines() if '_SUMMARY,' in line and 'printf(' in line)
text=text.replace(summary,"""    uint32_t fp_a=cycle(), fp_b=cycle();
    neorv32_uart0_printf("FPROFILE_OVERHEAD,%u\\n",fp_b-fp_a);
    for(uint32_t f=0;f<fp_n;++f)
      neorv32_uart0_printf("FPROFILE,%u,%u,%u,%u,%u,%u\\n",f,
        fp_rows[f].copy,fp_rows[f].setup,fp_rows[f].launch,fp_rows[f].wait,fp_rows[f].polls);
"""+summary)
destination.write_text(text,encoding="utf-8")
