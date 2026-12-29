#!/usr/bin/env bash
# Linux: copy this machine's config into the repo. Never needs sudo.
set -euo pipefail
cd "$(dirname "$0")"

copy_dir() {
    if [ -d "$1" ]; then
        rm -rf "$2"
        cp -r "$1" "$2"
    else
        echo "$1 does not exist, skipping"
    fi
}

copy_file() {
    if [ -f "$1" ]; then
        cp "$1" "$2"
    else
        echo "$1 does not exist, skipping"
    fi
}

copy_dir ~/.config/nvim ./lazyvim-santihs
copy_dir ~/.config/lvim ./lvimv2.0/lvim
copy_file ~/.ideavimrc ./.ideavimrc
copy_file ~/.zshrc ./.zshrc
