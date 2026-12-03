param(
    [string]$Source = (Join-Path $PSScriptRoot '..\..\TG_Lectures'),
    [ValidateSet('HardLink', 'Copy')] [string]$Mode = 'HardLink',
    [switch]$Force
)

$ErrorActionPreference = 'Stop'
$project = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
$docs = Join-Path $project 'docs'
if (-not (Test-Path -LiteralPath $docs -PathType Container)) { throw 'Run this script from the XLR8ML repository; docs/ was not found.' }
if (-not (Test-Path -LiteralPath $Source -PathType Container)) { throw "PDF library not found at '$Source'. Pass -Source <path-to-TG_Lectures>." }

$library = (Resolve-Path -LiteralPath $Source).Path
$pdfs = @(Get-ChildItem -LiteralPath $library -Recurse -File -Filter *.pdf)
if ($pdfs.Count -eq 0) { throw "No PDFs found under '$library'." }

$linked = 0
$copied = 0
$skipped = 0
foreach ($pdf in $pdfs) {
    $relative = $pdf.FullName.Substring($library.Length).TrimStart('\')
    $destination = Join-Path $docs $relative
    $parent = Split-Path $destination -Parent
    if (-not (Test-Path -LiteralPath $parent -PathType Container)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    if (Test-Path -LiteralPath $destination) {
        if (-not $Force) { $skipped++; continue }
        Remove-Item -LiteralPath $destination -Force
    }
    if ($Mode -eq 'HardLink') {
        try {
            New-Item -ItemType HardLink -Path $destination -Target $pdf.FullName -Force | Out-Null
            $linked++
            continue
        } catch {
            # Hard links need the same volume; fall back to a copy.
        }
    }
    Copy-Item -LiteralPath $pdf.FullName -Destination $destination
    $copied++
}

Write-Output "PDFs found: $($pdfs.Count). Hard links: $linked. Copies: $copied. Skipped: $skipped."
Write-Output 'PDFs are ignored by Git. Use -Force to replace existing files.'
