param(
    [string]$Branch = "production"
)

$ErrorActionPreference = "Stop"

$RootDir = Split-Path -Parent $PSScriptRoot
$RefDir = Join-Path $RootDir ".ref\vvstudios"
$RepoUrl = "https://github.com/laoz40/vvstudios.git"

$SparsePaths = @(
    "src/domain/booking",
    "src/domain/revisions",
    "src/sites/studio/features/editor",
    "src/sites/studio/features/handbook",
    "src/sites/studio/features/sessions"
)

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "git not found. Install Git before running this script."
    exit 1
}

if (Test-Path (Join-Path $RefDir ".git")) {
    Write-Host "Updating reference repo ($Branch)..."
    git -C $RefDir sparse-checkout set @SparsePaths
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    git -C $RefDir fetch --depth 1 origin $Branch
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    git -C $RefDir checkout -B $Branch FETCH_HEAD
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
} else {
    Write-Host "Cloning sparse reference repo ($Branch)..."
    $RefParent = Split-Path -Parent $RefDir
    if (-not (Test-Path $RefParent)) {
        New-Item -ItemType Directory -Path $RefParent -Force | Out-Null
    }
    git clone --depth 1 --filter=blob:none --sparse --branch $Branch $RepoUrl $RefDir
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    git -C $RefDir sparse-checkout set @SparsePaths
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

Write-Host "Reference ready at $RefDir (branch: $Branch)"
