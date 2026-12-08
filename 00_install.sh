#!/bin/bash
# Bootstrap: install chezmoi, then let it apply everything (dot files, packages,
# CLI tools, oh-my-zsh, NeoVim plugins).
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
export PATH="$BIN_DIR:$HOME/bin:$PATH"

# chezmoi (one liner download)
if ! command -v chezmoi > /dev/null; then
    sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "$BIN_DIR"
fi

# This repo is the source; .chezmoiroot points to ./home
chezmoi init --apply --source "$DOTFILES_DIR"
