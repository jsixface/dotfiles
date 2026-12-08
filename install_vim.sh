#!/bin/bash
# Install NeoVim (if missing) and sync its plugins. Config is applied by chezmoi.
set -euo pipefail

if ! command -v nvim > /dev/null; then
    echo "Installing NeoVim"
    if command -v brew > /dev/null; then
        brew install neovim
    elif command -v apt-get > /dev/null; then
        sudo apt-get install -y neovim
    elif command -v zypper > /dev/null; then
        sudo zypper --non-interactive install neovim
    elif command -v dnf > /dev/null; then
        sudo dnf install -y neovim
    elif command -v pacman > /dev/null; then
        sudo pacman -S --noconfirm neovim
    else
        echo "No supported package manager found; install NeoVim manually." >&2
        exit 1
    fi
fi

nvim --headless "+Lazy! sync" +qa
