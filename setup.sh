#!/bin/sh

if ! command -v pacman >/dev/null 2>&1; then
    echo "pacman not found. These dotfiles only support Arch-based systems."
    exit 1
fi

./setup_pacman.sh
