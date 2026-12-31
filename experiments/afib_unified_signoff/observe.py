"""Preserve AXI handshake and payload nets in the staged top for XSim."""
from pathlib import Path
import sys

top = Path(sys.argv[1])
source = top.read_text()
anchor = '  function echo_selected('
signals = ('m_awaddr', 'm_awvalid', 'm_awready', 'm_wdata', 'm_wvalid',
           'm_wready', 'm_bvalid', 'm_bready', 'm_bresp', 'm_rvalid', 'm_rready')
assert source.count(anchor) == 1
attributes = '  attribute keep : string;\n'
for signal in signals:
    assert f'signal {signal} :' in source, signal
    attributes += f'  attribute keep of {signal} : signal is "true";\n'
top.write_text(source.replace(anchor, attributes + '\n' + anchor), encoding='ascii')
