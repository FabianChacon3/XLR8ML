set -euo pipefail
work=$(mktemp -d)
mkdir -p "$work/sim" "$work/neorv32-setups/neorv32"
cp -a /input/rtl "$work/rtl"
cp -a /input/sim/CFU "$work/sim/CFU"
cp -a /input/neorv32-setups/neorv32/rtl "$work/neorv32-setups/neorv32/rtl"
cp "$work/rtl/multp/CFU/SIM/LATENCY_MULTP/neorv32_application_image.vhd" "$work/neorv32-setups/neorv32/rtl/core/"
cp "$work/rtl/mult/CFU/neorv32_cpu_cp_cfu.vhd" "$work/neorv32-setups/neorv32/rtl/core/"
cd "$work/sim/CFU"
ghdl --version > /result/tool-versions.txt
python3 -c 'from importlib.metadata import version; print("vunit_hdl", version("vunit_hdl"))' >> /result/tool-versions.txt
python3 run.py --compile > /result/compile.log 2>&1
printf 'Monte de GHDL listo; simulando CFU multp\n'
ghdl --elab-run --std=08 --work=neorv32 --workdir=vunit_out/ghdl/libraries/neorv32 -Pvunit_out/ghdl/libraries/vunit_lib -Pvunit_out/ghdl/libraries/neorv32 tb_complex_mults_cfu tb "-grunner_cfg=active python runner : true,enabled_test_cases : test,output path : /result/,tb path : $work/sim/CFU/,use_color : false" --ieee-asserts=disable --assert-level=error --stop-time=20ms 2>&1 | tee /result/cfu_multp.log
mv /result/log.csv /result/cfu_multp.csv
count=$(grep -c 'latency is .* cycles' /result/cfu_multp.csv)
test "$count" = 4
grep -q 'Test done' /result/cfu_multp.csv
grep -q 'simulation stopped .* with status 0' /result/cfu_multp.log
