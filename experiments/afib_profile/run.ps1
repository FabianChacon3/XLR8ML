param(
    [ValidateRange(0,2)] [int]$Group = 0,
    [string]$ProjectRoot = (Join-Path $PSScriptRoot '../..'),
    [string]$Image = 'sha256:b87b3f1af9ba72d9486466ea777cf4248e96e20d9dba76d67259bc185db3859c',
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [switch]$HostCheck
)

$ErrorActionPreference = 'Stop'
$project = (Resolve-Path -LiteralPath $ProjectRoot).Path
$vendor = Join-Path $project 'vendor'
$runner = Join-Path $project 'experiments/axi_gemm'
$stage = Join-Path ([IO.Path]::GetTempPath()) ('afib-profile-g' + $Group + '-' + [guid]::NewGuid().ToString('N').Substring(0,8))
$fwOut = Join-Path $stage 'firmware'
New-Item -ItemType Directory -Path $fwOut | Out-Null

if ($HostCheck) {
    $dockerCmd = @"
set -euo pipefail
work=`$(mktemp -d)
trap 'rm -rf -- "`$work"' EXIT
cp /experiment/firmware/main.c "`$work/main.c"
for g in 0 1 2; do
    gcc -O3 -Wall -Wextra -Werror -DAFIB_HOST_CHECK -DAFIB_GROUP=`$g "`$work/main.c" -o "`$work/check_`$g"
    "`$work/check_`$g" > "/out/host_g`$g.log"
done
"@
    & docker run --rm --pull=never --network none `
        --mount "type=bind,source=$PSScriptRoot,target=/experiment,readonly" `
        --mount "type=bind,source=$fwOut,target=/out" `
        --entrypoint /bin/bash $Image -lc $dockerCmd
    if ($LASTEXITCODE -ne 0) { throw 'Host check failed.' }
    & python (Join-Path $PSScriptRoot 'reference.py') "$fwOut\host_g0.log" "$fwOut\host_g1.log" "$fwOut\host_g2.log"
    if ($LASTEXITCODE -ne 0) { throw 'Python oracle parity check failed.' }
    Remove-Item -Recurse -Force $stage
    exit 0
}

& docker run --rm --pull=never --network none `
    --mount "type=bind,source=$PSScriptRoot,target=/experiment,readonly" `
    --mount "type=bind,source=$runner,target=/runner,readonly" `
    --mount "type=bind,source=$vendor,target=/vendor,readonly" `
    --mount "type=bind,source=$fwOut,target=/out" `
    --env "AFIB_GROUP=$Group" `
    --entrypoint /bin/bash $Image -lc 'bash /experiment/build.sh'
if ($LASTEXITCODE -ne 0) { throw 'Firmware build failed.' }

$simDir = Join-Path $stage 'sim'
New-Item -ItemType Directory -Path $simDir | Out-Null
& tar.exe -xzf (Join-Path $vendor 'neorv32-6232d44c.tar.gz') -C $simDir
if ($LASTEXITCODE -ne 0) { throw 'NEORV32 extraction failed.' }
$neo = Join-Path $simDir 'neorv32'
Copy-Item -LiteralPath (Join-Path $fwOut 'neorv32_imem_image.vhd') -Destination (Join-Path $neo 'rtl/core')
& python (Join-Path $PSScriptRoot 'prepare_tb.py') (Join-Path $neo 'sim/neorv32_tb.vhd')
if ($LASTEXITCODE -ne 0) { throw 'Testbench prep failed.' }

$tcl = Join-Path $simDir 'run_cpu_xsim.tcl'
@"
set neo [file normalize {$neo}]
set work_dir [file join [pwd] xsim_afib_[pid]]
create_project afib_cpu `$work_dir -part xc7a100tcsg324-1
set_property target_language VHDL [current_project]
set vhdl_sources [concat \
    [glob -nocomplain -directory [file join `$neo rtl core] *.vhd] \
    [glob -nocomplain -directory [file join `$neo rtl system_integration] xbus2axi4_bridge.vhd] \
    [glob -nocomplain -directory [file join `$neo sim] *.vhd]]
set sim [get_filesets sim_1]
add_files -norecurse -fileset `$sim `$vhdl_sources
set_property file_type {VHDL 2008} [get_files -of_objects `$sim -filter {FILE_TYPE == VHDL}]
set_property library neorv32 [get_files -of_objects `$sim]
set_property top neorv32_tb `$sim
set_property top_lib neorv32 `$sim
set batch [file normalize [file join [pwd] run.tcl]]
set f [open `$batch w]
puts `$f {run 250ms}
close `$f
set_property xsim.simulate.custom_tcl `$batch `$sim
update_compile_order -fileset sim_1
launch_simulation -simset sim_1 -mode behavioral
close_sim
close_project
"@ | Set-Content -Encoding ASCII -LiteralPath $tcl

Push-Location -LiteralPath $simDir
try {
    & $Vivado -mode batch -nojournal -log simulation.log -source $tcl
    if ($LASTEXITCODE -ne 0) { throw 'XSim failed.' }
} finally {
    Pop-Location
}
Write-Output "AFib profile group $Group results in $stage"
