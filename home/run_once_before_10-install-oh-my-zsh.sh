#!/bin/bash
# Install oh-my-zsh and zsh-autosuggestions if zsh is available.

command -v zsh &> /dev/null || exit 0

if [[ ! -d ~/.oh-my-zsh && -z "$ZSH" ]]; then
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

AUTOSUGG_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
if [[ ! -d "$AUTOSUGG_DIR" || -z "$(ls -A "$AUTOSUGG_DIR")" ]]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions "$AUTOSUGG_DIR"
fi
