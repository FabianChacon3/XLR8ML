"""Check end-address validation against individually enumerated write addresses."""
import json
from pathlib import Path

checks=0
for cout in (2,4,8,16):
    for position in range(4096):
        for steps in range(1,33):
            addresses=[(p*cout)//4 for p in range(steps)] if cout==2 else [
                (position+p)*cout//4 for p in range(steps)]
            endpoint=(steps+1)//2 if cout==2 else ((position+steps-1)<<(cout.bit_length()-3))+1
            assert endpoint==max(addresses)+1
            for base in (0,16384-endpoint,16385-endpoint):
                if base>=0:
                    assert (base+endpoint<=16384)==all(base+word<16384 for word in addresses)
                    checks+=1
out=Path(__file__).resolve().parent/"results/bounds-model.json"
out.write_text(json.dumps(dict(checks=checks,channels=[2,4,8,16],positions=4096,
    steps=32,result="PASS",comparison="Exclusive bound versus individually enumerated write addresses"),indent=2))
print("BOUNDS_MODEL_PASS",checks)
