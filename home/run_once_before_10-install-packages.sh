#!/bin/bash
# Install neovim and zsh on Linux (macOS: see brewfile.sh).
set -euo pipefail

[[ "$(uname -s)" == "Linux" ]] || exit 0

if command -v apt-get > /dev/null; then
    sudo apt-get update
    sudo apt-get install -y neovim zsh
elif command -v dnf > /dev/null; then
    sudo dnf install -y neovim zsh
elif command -v zypper > /dev/null; then
    sudo zypper --non-interactive install neovim zsh
elif command -v pacman > /dev/null; then
    sudo pacman -S --needed --noconfirm neovim zsh
else
    echo "No supported package manager found; install neovim and zsh manually." >&2
fi
