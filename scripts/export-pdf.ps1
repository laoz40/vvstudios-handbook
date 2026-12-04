param(
    [string]$OutputPdf
)

$ErrorActionPreference = "Stop"

$RootDir = Split-Path -Parent $PSScriptRoot
$InputHtml = Join-Path $RootDir "index.html"
if (-not $OutputPdf) {
    $OutputPdf = Join-Path $RootDir "VV-Studios-Editor-Handbook.pdf"
}

function Find-Browser {
    foreach ($cmd in @("chrome", "chromium", "google-chrome", "msedge")) {
        $found = Get-Command $cmd -ErrorAction SilentlyContinue
        if ($found) {
            return $found.Source
        }
    }

    $candidates = @(
        "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
        "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
        "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe",
        "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
        "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
    )

    foreach ($path in $candidates) {
        if ($path -and (Test-Path $path)) {
            return $path
        }
    }

    return $null
}

$Browser = Find-Browser
if (-not $Browser) {
    Write-Error "Chrome, Chromium, or Edge not found. Install Chrome, or open index.html in a browser and Print -> Save as PDF."
    exit 1
}

$InputUri = ([System.Uri](Resolve-Path $InputHtml).Path).AbsoluteUri

& $Browser `
    "--headless=new" `
    "--disable-gpu" `
    "--no-sandbox" `
    "--print-to-pdf=$OutputPdf" `
    "--print-to-pdf-no-header" `
    "--generate-pdf-document-outline" `
    "--no-pdf-header-footer" `
    $InputUri

if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

Write-Host "Exported PDF: $OutputPdf"
