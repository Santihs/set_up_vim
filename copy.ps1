# Windows: copy this machine's config into the repo.
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$nvim = Join-Path $env:LOCALAPPDATA "nvim"
if (Test-Path $nvim) {
    if (Test-Path .\lazyvim-santihs) { Remove-Item .\lazyvim-santihs -Recurse -Force }
    Copy-Item $nvim .\lazyvim-santihs -Recurse
} else {
    Write-Host "$nvim does not exist, skipping"
}

$ideavimrc = Join-Path $HOME ".ideavimrc"
if (Test-Path $ideavimrc) { Copy-Item $ideavimrc .\.ideavimrc }
