# Install the Warp theme (orange cursor) on Windows.
$dir = Join-Path $env:APPDATA 'warp\Warp\data\themes'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'cyber_wave_cursor.yaml') $dir -Force
Write-Host "Installed to $dir. Restart Warp, then pick 'cyber_wave_cursor' in Settings > Appearance > Themes."
