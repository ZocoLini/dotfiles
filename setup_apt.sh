#!/bin/bash
set -e

sudo apt update

sudo apt install -y \
  hyprland hyprpaper xdg-desktop-portal-wlr waybar \
  kitty zsh dolphin wofi \
  btop starship dunst \
  grim slurp wl-clipboard \
  build-essential git \
  curl wget

# Install Rust
(
  if ! command -v rustc >/dev/null 2>&1; then
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  fi
)

# Compile Neovim from source in $HOME
(
  if [ -d "$HOME/neovim" ]; then
    exit 0
  fi

  TMP_DIR="/tmp/neovim"
  git clone --depth 1 https://github.com/neovim/neovim.git "$TMP_DIR"

  cd "$TMP_DIR" || exit 1
  rm -rf build/ # clear CMake cache
  make CMAKE_EXTRA_FLAGS="-DCMAKE_INSTALL_PREFIX=$HOME/neovim"
  make install

  rm -rf "$TMP_DIR"
)
