#!/usr/bin/env bash
# Install the Warp theme (orange cursor) on Debian/Linux.
set -euo pipefail
dir="${XDG_DATA_HOME:-$HOME/.local/share}/warp-terminal/themes"
mkdir -p "$dir"
cp "$(dirname "$0")/cyber_wave_cursor.yaml" "$dir/"
echo "Installed to $dir. Restart Warp, then pick 'cyber_wave_cursor' in Settings > Appearance > Themes."
