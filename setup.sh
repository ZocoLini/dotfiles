#!/bin/sh

echo "Detecting package manager..."

if command -v apt >/dev/null 2>&1; then
    echo "Using apt"
    ./setup_apt.sh
elif command -v pacman >/dev/null 2>&1; then
    echo "Using pacman"
    ./setup_pacman.sh
else
    echo "No apt or pacman detected. Install one of those or surrender."
fi
