[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$WorkDir,
    [Parameter(Mandatory)][string]$Source,
    [string]$VitisRoot = 'C:/Xilinx/Vitis/2024.2',
    [ValidateSet(0,1)][int]$SimUart = 1,
    [string[]]$BuildOptions
)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../../..')).Path
$archive = Join-Path $repo 'vendor/neorv32-6232d44c.tar.gz'
& tar.exe -xzf $archive -C $WorkDir
if ($LASTEXITCODE -ne 0) { throw 'Could not extract the pinned NEORV32 tree.' }

$firmware = Join-Path $WorkDir 'firmware'
New-Item -ItemType Directory -Path $firmware | Out-Null
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'Makefile') -Destination $firmware
Copy-Item -LiteralPath $Source -Destination (Join-Path $firmware 'main.c')
# Explicit rule for MinGW make on a case-insensitive filesystem.
@'

build/crt0.S.o: ../neorv32/sw/common/crt0.S | build
	$(CC) -c $(NEO_ASFLAGS) -I $(NEORV32_INC_PATH) $< -o $@
'@ | Add-Content -LiteralPath (Join-Path $firmware 'Makefile') -Encoding ascii

$gcc = Join-Path $VitisRoot 'gnu/riscv/nt/riscv64-unknown-elf'
$mingw = Join-Path $VitisRoot 'tps/mingw/10.0.0/win64.o/nt/bin'
$gitRoot = Split-Path -Parent (Split-Path -Parent (Get-Command git.exe).Source)
$gitBin = Join-Path $gitRoot 'usr/bin'
$bash = (Join-Path $gitBin 'bash.exe').Replace('\', '/')
$lib = (Join-Path $gcc 'riscv32-xilinx-elf/usr/lib/rv32im/ilp32').Replace('\', '/')
$priorPath = $env:PATH
$env:PATH = "$(Join-Path $gcc 'bin');$mingw;$gitBin;$priorPath"
try {
    & (Join-Path $mingw 'mingw32-make.exe') -C $firmware PLATFORM=windows "SHELL=$bash" `
        "USER_LIBS=-L$lib" "SIM_UART=$SimUart" EFFORT=-O3 RAM_KIB=64 @BuildOptions image
    if ($LASTEXITCODE -ne 0) { throw 'Vitis GCC firmware build failed.' }
    & (Join-Path $gcc 'bin/riscv64-unknown-elf-gcc.exe') --version |
        Set-Content -LiteralPath (Join-Path $firmware 'compiler.txt') -Encoding ascii
} finally {
    $env:PATH = $priorPath
}
