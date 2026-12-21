[CmdletBinding()]
param(
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$id = [guid]::NewGuid().ToString('N').Substring(0, 8)
$work = Join-Path ([IO.Path]::GetTempPath()) "sdf-sim-$id"
New-Item -ItemType Directory -Path $work | Out-Null
$outDir = Join-Path $PSScriptRoot 'results'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

# Compute exact golden hashes in Python first!
$vh_py = & python -c "
def fnv(ws):
  h=2166136261
  for v in ws:
    for b in range(4): h=((h^((v>>(8*b))&255))*16777619)&0xFFFFFFFF
  return h
wa, wb = 55, 83
out=[]
for i in range(8):
  a=(0x01020304 + i*0x05050505)&0xFFFFFFFF
  b=(0x10f020e0 ^ (i*0x01020304))&0xFFFFFFFF
  w=0
  for k in range(4):
    av=(a>>(8*k))&255; av=av-256 if av>=128 else av
    bv=(b>>(8*k))&255; bv=bv-256 if bv>=128 else bv
    p=wa*av+wb*bv
    inc = 1 if (p<0 and (p&64) and (p&63)) else (1 if (p>=0 and (p&64)) else 0)
    q=(p>>7)+inc
    q=max(-128,min(127,q))
    w |= (q&255)<<(8*k)
  out.append(w)
print(f'{fnv(out):x}')
"
Write-Output "Expected vec hash: 0x$vh_py"

$options = @('ROM_KIB=64', 'AFIB_LANES=32', 'AFIB_OUT_CH=2', 'AFIB_VEC_ACCEL=2')
& (Join-Path $repo 'experiments/axi_gemm/firmware/build-vitis.ps1') -WorkDir $work `
    -Source (Join-Path $PSScriptRoot 'firmware/sdf_val_main.c') -VitisRoot $VitisRoot `
    -SimUart 0 -BuildOptions $options

$rtl = Join-Path $work 'neorv32/rtl'
Copy-Item -LiteralPath (Join-Path $repo 'experiments/vww_axi/rtl/neorv32_cpu_alu_cfu.vhd') `
    -Destination (Join-Path $rtl 'core/neorv32_cpu_alu_cfu.vhd') -Force

$top = Join-Path $work 'xlr8ml_nexys_top.vhd'
& python -E -B (Join-Path $repo 'experiments/afib_vec_transport/prepare-scratchpad.py') `
    $rtl (Join-Path $PSScriptRoot 'xlr8ml_nexys_top_rstsync.vhd') $top
if ($LASTEXITCODE -ne 0) { throw 'Could not stage scratchpad SoC.' }

$log = Join-Path $work 'vivado.log'
Push-Location -LiteralPath $work
try {
    & $Vivado -mode batch -nojournal -log $log -source (Join-Path $PSScriptRoot 'build.tcl')
    $rc = $LASTEXITCODE
} finally { Pop-Location }

foreach ($f in @('vivado.log','timing-routed.rpt','utilization-routed.rpt','cdc-routed.rpt','timesim_func.log','timesim_max.log','timesim_min.log')) {
    $p = Join-Path $work $f
    if (Test-Path $p) { Copy-Item -LiteralPath $p -Destination (Join-Path $outDir $f) -Force }
}
if ($rc -ne 0) { throw "Vivado SDF sim failed ($rc). Check $outDir/vivado.log" }
Write-Output "SUCCESS: SDF timing sim -> $outDir (expected vh=0x$vh_py)"
