#!/bin/bash

# Set up a Mac from this repo. Safe to rerun.
set -euo pipefail

usage() {
    echo "Usage: $0 [all|homebrew|symlinks|lsps|macos] [--dry-run]"
}

DRY_RUN=false
COMPONENT="all"

for arg in "$@"; do
    case "$arg" in
        --dry-run) DRY_RUN=true ;;
        all|homebrew|symlinks|lsps|macos) COMPONENT="$arg" ;;
        -h|--help) usage; exit 0 ;;
        *) echo "❌ Error: Unknown argument '$arg'"; usage; exit 1 ;;
    esac
done

if [ "$(uname -s)" != "Darwin" ]; then
    echo "❌ Error: This setup is designed for macOS"
    exit 1
fi

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
XDG_CONFIG_HOME="$HOME/.config" # .zshenv hardcodes this location
export DOTFILES XDG_CONFIG_HOME
cd "$DOTFILES"

FAILED=""

# A failing step is reported at the end and does not stop the others.
run_step() {
    local script="$1"
    echo "=== $script ==="
    if [ "$DRY_RUN" = true ] && [ "$script" != ".symlinks" ]; then
        echo "🔍 Would run: $script"
    elif [ "$DRY_RUN" = true ]; then
        "./$script" --dry-run || FAILED="$FAILED $script"
    else
        "./$script" || FAILED="$FAILED $script"
    fi
}

load_homebrew() {
    local brew
    for brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
        if [ -x "$brew" ]; then
            eval "$("$brew" shellenv)"
            return
        fi
    done
}

case "$COMPONENT" in
    homebrew) run_step .install ;;
    symlinks) run_step .symlinks ;;
    lsps) load_homebrew; run_step .install_lsps ;;
    macos) run_step .macos ;;
    all)
        run_step .install
        load_homebrew
        run_step .symlinks
        run_step .install_lsps
        run_step .macos
        ;;
esac

if [ -n "$FAILED" ]; then
    echo "⚠️  Finished with failures in:$FAILED"
    exit 1
fi
echo "✅ Done. Open a new terminal to load the new config."
