"""Count useful MACs and tiles for fixed geometries, without predicting latency."""
import csv
import re
from pathlib import Path

HERE=Path(__file__).resolve().parent
source=(HERE.parent/"afib_multichannel_autotile/firmware/cnn4_real_model.h").read_text()
meta=source.split("kCnn4ConvMeta[CNN4_N_CONVS] = {")[1].split("};")[0]
channels=[tuple(map(int,m)) for m in re.findall(r"\{\s*\d+U,\s*\d+U,\s*\d+U,\s*(\d+)U,\s*(\d+)U\s*\}",meta)]
assert len(channels)==29
shapes={"cnn4_at":[(2049,1,1,2,16),(2049,1,2,2,16),(2049,2,2,2,16)],
        "cnn1_reg":[(2049,1,1,2,16),(2049,1,2,2,16),(2049,2,2,2,16)],
        "har_at":[(128,1,8,16,7),(64,1,16,16,5),(32,1,16,16,5)]}
length=1025
for block in range(13):
    for cin,cout in channels[3+block*2:5+block*2]:
        shapes["cnn4_at"].append((length,1,cin,cout,16))
    length=(length+(2 if block%4==0 else 1)-1)//(2 if block%4==0 else 1)
length=1025
for block in range(8):
    shapes["cnn1_reg"].extend([(length,1,2,2,16)]*2)
    length=(length+1)//2 if block==0 else length
out=HERE/"results"/"geometry_estimate.csv"
with out.open("w",newline="") as stream:
    writer=csv.writer(stream)
    writer.writerow("network,layer,len_in,stride,cin,cout,kernel,mac_useful,lanes,channels,tiles,allocated_macs,utilization".split(","))
    for network,layers in shapes.items():
        for i,(length,stride,cin,cout,kernel) in enumerate(layers):
            length_out=(length+stride-1)//stride
            useful=sum(1 for t in range(length_out) for k in range(kernel)
                       if 0<=t*stride-(kernel-1)//2+k<length)*cin*cout
            for lanes,channels_out in ((32,2),(16,4),(8,8)):
                tiles=((length_out+lanes-1)//lanes)*((cout+channels_out-1)//channels_out)
                allocated=tiles*64*kernel*cin
                writer.writerow([network,i+1,length,stride,cin,cout,kernel,useful,lanes,channels_out,tiles,allocated,useful/allocated])
print(out)
