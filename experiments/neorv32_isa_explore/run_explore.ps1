[CmdletBinding()]
param(
    [string[]]$Configs = @('N0_rv32i','N1_rv32im_slow','N2_rv32im_fast1','N3_rv32im_fast2','N4_rv32imc','N5_bitmanip','N6_prod_xcfu','N7_zfinx'),
    [switch]$SkipImpl,
    [switch]$SkipSim,
    [string]$Vivado = 'C:/Xilinx/Vivado/2024.2/bin/vivado.bat',
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2'
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$resultsRoot = Join-Path $PSScriptRoot 'results'
New-Item -ItemType Directory -Force -Path $resultsRoot | Out-Null

# 1. Generate external Python golden oracle from afib_real_e2e model header
& python -B (Join-Path $PSScriptRoot 'oracle.py')
if ($LASTEXITCODE -ne 0) { throw 'Oracle generation failed.' }

$matrix = @{
    'N0_rv32i'       = @{ march='rv32i_zicsr_zifencei';                 lib='rv32i/ilp32';   gen='ISA_C=false,ISA_M=false,ISA_Zba=false,ISA_Zbb=false,ISA_Zicond=false,ISA_Zfinx=false,ISA_Xcfu=false,FAST_MUL=false,FAST_MUL_REGS=1,FAST_SHIFT=false'; cflags='';                   rt='90ms'; cfu=$false }
    'N1_rv32im_slow' = @{ march='rv32im_zicsr_zifencei';                lib='rv32im/ilp32';  gen='ISA_C=false,ISA_M=true,ISA_Zba=false,ISA_Zbb=false,ISA_Zicond=false,ISA_Zfinx=false,ISA_Xcfu=false,FAST_MUL=false,FAST_MUL_REGS=1,FAST_SHIFT=false';  cflags='';                   rt='50ms'; cfu=$false }
    'N2_rv32im_fast1'= @{ march='rv32im_zicsr_zifencei';                lib='rv32im/ilp32';  gen='ISA_C=false,ISA_M=true,ISA_Zba=false,ISA_Zbb=false,ISA_Zicond=false,ISA_Zfinx=false,ISA_Xcfu=false,FAST_MUL=true,FAST_MUL_REGS=1,FAST_SHIFT=true';    cflags='';                   rt='12ms'; cfu=$false }
    'N2_softfloat'   = @{ march='rv32im_zicsr_zifencei';                lib='rv32im/ilp32';  gen='ISA_C=false,ISA_M=true,ISA_Zba=false,ISA_Zbb=false,ISA_Zicond=false,ISA_Zfinx=false,ISA_Xcfu=false,FAST_MUL=true,FAST_MUL_REGS=1,FAST_SHIFT=true';    cflags='-DRUN_FP32_PROBE=1'; rt='60ms'; cfu=$false }
    'N3_rv32im_fast2'= @{ march='rv32im_zicsr_zifencei';                lib='rv32im/ilp32';  gen='ISA_C=false,ISA_M=true,ISA_Zba=false,ISA_Zbb=false,ISA_Zicond=false,ISA_Zfinx=false,ISA_Xcfu=false,FAST_MUL=true,FAST_MUL_REGS=2,FAST_SHIFT=true';    cflags='';                   rt='12ms'; cfu=$false }
    'N4_rv32imc'     = @{ march='rv32imc_zicsr_zifencei';               lib='rv32imc/ilp32'; gen='ISA_C=true,ISA_M=true,ISA_Zba=false,ISA_Zbb=false,ISA_Zicond=false,ISA_Zfinx=false,ISA_Xcfu=false,FAST_MUL=true,FAST_MUL_REGS=1,FAST_SHIFT=true';     cflags='';                   rt='12ms'; cfu=$false }
    'N5_bitmanip'    = @{ march='rv32im_zba_zbb_zicond_zicsr_zifencei'; lib='rv32im/ilp32';  gen='ISA_C=false,ISA_M=true,ISA_Zba=true,ISA_Zbb=true,ISA_Zicond=true,ISA_Zfinx=false,ISA_Xcfu=false,FAST_MUL=true,FAST_MUL_REGS=1,FAST_SHIFT=true';      cflags='';                   rt='12ms'; cfu=$false }
    'N6_prod_xcfu'   = @{ march='rv32im_zicsr_zifencei';                lib='rv32im/ilp32';  gen='ISA_C=false,ISA_M=true,ISA_Zba=false,ISA_Zbb=false,ISA_Zicond=false,ISA_Zfinx=false,ISA_Xcfu=true,FAST_MUL=true,FAST_MUL_REGS=1,FAST_SHIFT=true';     cflags='-DUSE_CFU_DOT4=1';   rt='12ms'; cfu=$true  }
    'N7_zfinx'       = @{ march='rv32im_zfinx_zicsr_zifencei';          lib='rv32im/ilp32';  gen='ISA_C=false,ISA_M=true,ISA_Zba=false,ISA_Zbb=false,ISA_Zicond=false,ISA_Zfinx=true,ISA_Xcfu=false,FAST_MUL=true,FAST_MUL_REGS=1,FAST_SHIFT=true';     cflags='-DRUN_FP32_PROBE=1'; rt='16ms'; cfu=$false }
}

$gccRoot = Join-Path $VitisRoot 'gnu/riscv/nt/riscv64-unknown-elf'
$sizeExe = Join-Path $gccRoot 'bin/riscv64-unknown-elf-size.exe'
$objdump = Join-Path $gccRoot 'bin/riscv64-unknown-elf-objdump.exe'
$fwInc = (Join-Path $PSScriptRoot 'firmware') -replace '\\', '/'
$archive = Join-Path $repo 'vendor/neorv32-6232d44c.tar.gz'
$mingw = Join-Path $VitisRoot 'tps/mingw/10.0.0/win64.o/nt/bin'
$gitRoot = Split-Path -Parent (Split-Path -Parent (Get-Command git.exe).Source)
$gitBin = Join-Path $gitRoot 'usr/bin'
$bash = (Join-Path $gitBin 'bash.exe').Replace('\', '/')

foreach ($cfg in $Configs) {
    if (-not $matrix.ContainsKey($cfg)) { throw "Unknown config: $cfg" }
    $c = $matrix[$cfg]
    $outDir = Join-Path $resultsRoot $cfg
    New-Item -ItemType Directory -Force -Path $outDir | Out-Null

    $id = [guid]::NewGuid().ToString('N').Substring(0, 8)
    $work = Join-Path ([IO.Path]::GetTempPath()) "xlr8ml-n32exp-$cfg-$id"
    New-Item -ItemType Directory -Path $work | Out-Null
    Write-Output "=== [$cfg] march=$($c.march) work=$work ==="

    & tar.exe -xzf $archive -C $work
    if ($LASTEXITCODE -ne 0) { throw "Failed to extract NEORV32 tarball for $cfg" }

    if ($c.cfu) {
        Copy-Item -LiteralPath (Join-Path $repo 'experiments/vww_axi/rtl/neorv32_cpu_alu_cfu.vhd') `
            -Destination (Join-Path $work 'neorv32/rtl/core/neorv32_cpu_alu_cfu.vhd') -Force
    }

    # Build firmware with explicit MARCH and matching multilib path
    $fw = Join-Path $work 'firmware'
    New-Item -ItemType Directory -Path $fw | Out-Null
    Copy-Item -LiteralPath (Join-Path $repo 'experiments/axi_gemm/firmware/Makefile') -Destination $fw
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'firmware/explore_main.c') -Destination (Join-Path $fw 'main.c')
    @'

build/crt0.S.o: ../neorv32/sw/common/crt0.S | build
	$(CC) -c $(NEO_ASFLAGS) -I $(NEORV32_INC_PATH) $< -o $@
'@ | Add-Content -LiteralPath (Join-Path $fw 'Makefile') -Encoding ascii

    $libPath = (Join-Path $gccRoot "riscv32-xilinx-elf/usr/lib/$($c.lib)") -replace '\\', '/'
    $priorPath = $env:PATH
    $env:PATH = "$(Join-Path $gccRoot 'bin');$mingw;$gitBin;$priorPath"
    try {
        $makeArgs = @(
            '-C', $fw, 'PLATFORM=windows', "SHELL=$bash",
            "MARCH=$($c.march)", 'MABI=ilp32', 'EFFORT=-O3',
            'ROM_KIB=64', 'RAM_KIB=64', 'SIM_UART=1',
            "USER_LIBS=-L$libPath",
            "CFLAGS=-I$fwInc $($c.cflags)",
            'image'
        )
        & (Join-Path $mingw 'mingw32-make.exe') @makeArgs
        if ($LASTEXITCODE -ne 0) { throw "Firmware build failed for $cfg" }
        & $sizeExe (Join-Path $fw 'main.elf') | Set-Content -LiteralPath (Join-Path $outDir 'firmware-size.txt') -Encoding ascii
        & (Join-Path $gccRoot 'bin/riscv64-unknown-elf-gcc.exe') --version | Select-Object -First 1 |
            Set-Content -LiteralPath (Join-Path $outDir 'compiler.txt') -Encoding ascii
        # Save compact opcode evidence (compressed / bitmanip / zicond / cfu / zfinx)
        $dis = & $objdump -d (Join-Path $fw 'main.elf')
        $counts = @(
            "march=$($c.march)"
            "lib=$($c.lib)"
            "ext_c_16bit=$((($dis | Select-String -Pattern '^\s+[0-9a-f]+:\s+[0-9a-f]{4}\s+').Count))"
            "ext_zba=$((($dis | Select-String -Pattern '\s(sh1add|sh2add|sh3add)\s').Count))"
            "ext_zbb=$((($dis | Select-String -Pattern '\s(min|minu|max|maxu|sext\.b|sext\.h|zext\.h|clz|ctz|cpop|rol|ror|rori|orc\.b|rev8|andn|orn|xnor)\s').Count))"
            "ext_zicond=$((($dis | Select-String -Pattern '\sczero\.(eqz|nez)\s').Count))"
            "ext_xcfu=$((($dis | Select-String -Pattern '\s\.insn|\scustom-0|0x0000000b|\s[0-9a-f]{5}00b\s').Count))"
            "ext_zfinx=$((($dis | Select-String -Pattern '\s(fadd\.s|fsub\.s|fmul\.s|fcvt\.s\.w|fcvt\.w\.s)\s').Count))"
        )
        $counts | Set-Content -LiteralPath (Join-Path $outDir 'isa_counts.txt') -Encoding ascii
    } finally {
        $env:PATH = $priorPath
    }

    # Write generics to a file to bypass Windows cmd.exe/vivado.bat quoting of ',' and '='
    $c.gen -replace ',', "`n" | Set-Content -LiteralPath (Join-Path $work 'generics.txt') -Encoding ascii

    Push-Location -LiteralPath $work
    try {
        if (-not $SkipSim) {
            $simLog = Join-Path $work 'sim.log'
            & $Vivado -mode batch -nojournal -log $simLog -source (Join-Path $PSScriptRoot 'build_explore.tcl') `
                -tclargs sim $c.rt
            if (Test-Path -LiteralPath $simLog) { Copy-Item -LiteralPath $simLog -Destination (Join-Path $outDir 'simulation.log') -Force }
            if ($LASTEXITCODE -ne 0) { throw "XSim failed for $cfg" }
        }
        if (-not $SkipImpl) {
            $implLog = Join-Path $work 'impl.log'
            & $Vivado -mode batch -nojournal -log $implLog -source (Join-Path $PSScriptRoot 'build_explore.tcl') `
                -tclargs impl 1ms
            if (Test-Path -LiteralPath $implLog) { Copy-Item -LiteralPath $implLog -Destination (Join-Path $outDir 'implementation.log') -Force }
            if ($LASTEXITCODE -ne 0) { throw "Vivado P&R failed for $cfg" }
            Get-ChildItem -LiteralPath $work -File -Filter '*.rpt' | Copy-Item -Destination $outDir -Force
        }
    } finally {
        Pop-Location
        Remove-Item -Recurse -Force -ErrorAction SilentlyContinue $work
    }
    Write-Output "=== [$cfg] DONE ==="
}
