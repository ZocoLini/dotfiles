#!/bin/bash

# Root of the dotfiles repo (where this script lives), so it works from any cwd
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

# setup basic utilities, bin, etc
bash "$REPO_DIR"/setup.sh || exit 1

# Symlink $1 to $2. If $2 is a real file/dir (not a symlink), back it up first.
link() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    echo "Backing up $dst -> $dst.bak"
    mv "$dst" "$dst.bak"
  fi
  ln -sfn "$src" "$dst"
}

# Git config
git config --global user.email "borjacastellano1@gmail.com"
git config --global user.name "Borja Castellano"

# copy the fonts
mkdir -p ~/.local/share/fonts

cp "$REPO_DIR"/fonts/otfs/*.otf ~/.local/share/fonts/
fc-cache -fv

# starship configuration file
link "$REPO_DIR"/starship/starship.toml ~/.config/starship.toml

# main zsh configuration file
link "$REPO_DIR"/zsh/.zshrc ~/.zshrc
link "$REPO_DIR"/zsh/.zalias ~/.zalias
link "$REPO_DIR"/zsh/.zlogin ~/.zlogin
link "$REPO_DIR"/zsh/.zprofile ~/.zprofile
link "$REPO_DIR"/zsh/.zshenv ~/.zshenv

# lazyvim config
link "$REPO_DIR"/nvim ~/.config/nvim

# kitty config
link "$REPO_DIR"/kitty ~/.config/kitty

# dunst config
link "$REPO_DIR"/dunst ~/.config/dunst

# waybar config
link "$REPO_DIR"/waybar ~/.config/waybar

# wofi configuration
link "$REPO_DIR"/wofi ~/.config/wofi

# btop configuration
link "$REPO_DIR"/btop ~/.config/btop

# hyprland config
link "$REPO_DIR"/hypr ~/.config/hypr
