# Dot Files

  - Repo to maintain all the dot files in the home directory.
  - Managed with [chezmoi](https://www.chezmoi.io); the source lives in `home/` (see `.chezmoiroot`).
  - Install: `./00_install.sh` (installs chezmoi, applies the dot files, installs NeoVim and tools).
  - Day to day: `chezmoi apply`, `chezmoi diff`, `chezmoi edit ~/.zshrc`.
  - if Mac, link the contents of vscode-mac/ to ~/Library/Application Support/Code/User 
  - If Windows, copy the contents to %APPDATA%\Code\User

## Interesting OhMyZsh themes
  - amuse
  - gnzh
  - fino
  - josh
  - agnoster
  - pygmalion
  - refined
  - smt

## Useful tools
  - bat
  - fzf
  - ripgrep
  - zoxide
  - dust
  - fd
  - htop
  - jq
  - tealdeer
  - xh