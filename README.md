# Dot Files

  - Repo to maintain all the dot files in the home directory.
  - Managed with [chezmoi](https://www.chezmoi.io); the source lives in `home/` (see `.chezmoiroot`).
  - Install from a clone: `./00_install.sh`
  - Install on a fresh machine without a clone: `sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply jsixface/dotfiles`
  - `chezmoi apply` also installs system packages (neovim and zsh on Linux, `home/run_once_before_10-install-packages.sh`),
    CLI tools into `~/.local/bin` (`home/.chezmoidata/tools.yaml`, latest GitHub releases),
    oh-my-zsh and its plugins (`home/.chezmoiexternal.toml.tmpl`), and syncs NeoVim plugins.
    Externals refresh weekly; set `GITHUB_TOKEN` to avoid GitHub API rate limits.
  - Day to day: `chezmoi diff`, `chezmoi apply`, `chezmoi update`, `chezmoi edit ~/.zshrc`.
  - macOS packages: edit `Brewfile`, then use `./brewfile.sh install|cleanup|dump`.
  - Docs and notes are in `docs/`.
  - VS Code settings are applied on macOS and Linux (from `home/.chezmoitemplates/`); on Windows copy them to %APPDATA%\Code\User.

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