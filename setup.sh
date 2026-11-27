#!/bin/sh

# Root of the dotfiles repo (where this script lives), so it works from any cwd
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

if ! command -v pacman >/dev/null 2>&1; then
    echo "pacman not found. These dotfiles only support Arch-based systems."
    exit 1
fi

"$REPO_DIR"/setup_pacman.sh "$@"
