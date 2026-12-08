#!/bin/bash
# Helper for the Brewfile at the repo root.
#   ./brewfile.sh install   install everything listed in the Brewfile
#   ./brewfile.sh cleanup   show (and with --force, remove) installs not in the Brewfile
#   ./brewfile.sh dump      overwrite the Brewfile with what is currently installed
set -euo pipefail

BREWFILE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/Brewfile"

command -v brew > /dev/null || { echo "Homebrew is required: https://brew.sh" >&2; exit 1; }

case "${1:-}" in
    install)
        brew bundle install --file="$BREWFILE"
        ;;
    cleanup)
        if [[ "${2:-}" == "--force" ]]; then
            brew bundle cleanup --force --file="$BREWFILE"
        else
            brew bundle cleanup --file="$BREWFILE"
            echo "Dry run only. Re-run with --force to uninstall the items above."
        fi
        ;;
    dump)
        brew bundle dump --force --file="$BREWFILE"
        ;;
    *)
        echo "Usage: $0 {install|cleanup [--force]|dump}" >&2
        exit 1
        ;;
esac
