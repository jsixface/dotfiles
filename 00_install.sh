#!/bin/bash
# Bootstrap: install chezmoi, apply the dot files, then install vim and tools.
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
export PATH="$BIN_DIR:$HOME/bin:$PATH"

# 1. chezmoi (one liner download)
if ! command -v chezmoi > /dev/null; then
    sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "$BIN_DIR"
fi

# 2. dot files (source is this repo; .chezmoiroot points to ./home)
chezmoi init --apply --source "$DOTFILES_DIR"

# 3. vim and tools
"$DOTFILES_DIR/install_vim.sh"
"$DOTFILES_DIR/get_tools.sh"
