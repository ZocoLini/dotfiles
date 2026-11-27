#!/bin/bash
set -e

# Root of the dotfiles repo (where this script lives), so it works from any cwd
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

sudo pacman -Syu --noconfirm

sudo pacman -S --needed --noconfirm \
  hyprland hyprpaper xdg-desktop-portal-wlr waybar \
  kitty zsh dolphin hyprlauncher \
  btop starship dunst \
  grim slurp wl-clipboard \
  wireplumber playerctl brightnessctl \
  base-devel cmake git \
  curl wget less \
  firefox \
  lightdm lightdm-gtk-greeter \
  pipewire-pulse alsa-utils

sudo systemctl enable lightdm.service

# Install Docker
sudo pacman -S --needed --noconfirm \
  docker docker-buildx docker-compose

sudo systemctl enable docker.service
sudo systemctl start docker.service
sudo usermod -aG docker $USER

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
  make distclean || true
  make CMAKE_EXTRA_FLAGS="-DCMAKE_INSTALL_PREFIX=$HOME/neovim"
  make install

  rm -rf "$TMP_DIR"
)
