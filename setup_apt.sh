#!/bin/bash
set -e

sudo apt update

sudo apt install -y build-essential kitty zsh git curl wget

# Compile Neovim from source in $HOME
TMP_DIR="$HOME/.tmp_neovim"
git clone https://github.com/neovim/neovim.git "$TMP_DIR"

(
  cd "$TMP_DIR" || exit 1
  rm -rf build/  # clear CMake cache
  make CMAKE_EXTRA_FLAGS="-DCMAKE_INSTALL_PREFIX=$HOME/neovim"
  make install
)

rm -rf "$TMP_DIR"
